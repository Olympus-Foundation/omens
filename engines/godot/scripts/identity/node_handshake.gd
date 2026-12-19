class_name NodeHandshake
extends RefCounted


# The node handshake (ADR-015): source, listing, manifest, proof.
#
# The network, the clock and the jitter are injected, so the whole run can be
# tested without a node:
#   fetch : func(url: String) -> {ok, status, body, cause}   (may await; NodeHttp.fetch)
#   sleep : func(seconds: float) -> void                      (may await)
#   jitter: func() -> float, seconds in [0, 5]                (RngService stream in production)
#
# run() returns {color, verdict, reason, endpoint, fingerprint, code_digest,
# serial, source, steps: [{step, color, reason}], envelope, auth_path,
# default_cluster}. default_cluster is the cluster the node's listing names,
# set once the node is listed (signed or preview); it is a name to show and a
# default to offer, never a trust decision.
# auth_path is the sign-in route the node's own manifest names (verb "auth"),
# set only when the node has proved itself. envelope is the
# exact bytes of the copy trusted (never logged). It logs one business event
# per step and one for the verdict (omens.identity.node.*), never a key, a
# signature or a challenge.


const WELL_KNOWN_MANIFEST := "/.well-known/cosmos-logos.json"
const WELL_KNOWN_ENVELOPE := "/.well-known/cosmos-logos.signed.json"
const PROOF_VERB := "x-node-proof"
const AUTH_VERB := "auth"

var _fetch: Callable
var _sleep: Callable
var _jitter: Callable


func _init(fetch: Callable, sleep: Callable, jitter: Callable) -> void:
	_fetch = fetch
	_sleep = sleep
	_jitter = jitter


# base_input: what the person chose or typed. root_pem: the root public key in
# this build. schema: the cosmos-logos schema (client mode). held: copies this
# device already holds, each {bytes: PackedByteArray, source: "cached"|"shipped"}.
# serial_floor: the highest serial this device has verified.
func run(base_input: String, root_pem: String, schema: Dictionary, held: Array, serial_floor: int) -> Dictionary:
	var out := {"color": "amber", "verdict": "", "reason": "", "endpoint": "", "fingerprint": "",
		"code_digest": "", "serial": 0, "source": "", "trust": "", "unsigned_source": "", "steps": [], "envelope": PackedByteArray(), "auth_path": "", "default_cluster": ""}
	var base := NodeTrust.base_url_from_input(base_input)
	out.endpoint = base

	# 1 · Source: the verified copy with the highest serial.
	var copies: Array = held.duplicate()
	if base != "":
		var fresh: Dictionary = await _fetch.call(base + WELL_KNOWN_ENVELOPE)
		if fresh.ok and fresh.status == 200:
			copies.append({"bytes": fresh.body, "source": "node"})
	var best: Dictionary = {}
	var rejected := PackedStringArray()
	for copy: Dictionary in copies:
		var opened := NodeTrust.open_envelope(copy.bytes, root_pem)
		if not opened.ok:
			rejected.append("%s:%s" % [copy.source, opened.reason])
			continue
		var manifest: Dictionary = opened.manifest
		if not CosmosLogosSchema.is_valid(manifest, schema) or manifest.get("identity", {}).get("role", "") != "authority":
			rejected.append("%s:manifest-invalid" % copy.source)
			continue
		var serial := _integral(manifest.get("metadata", {}).get("serial"))
		if serial < 1 or serial < serial_floor:
			rejected.append("%s:serial-below-floor" % copy.source)
			continue
		if best.is_empty() or serial > best.serial:
			best = {"manifest": manifest, "serial": serial, "source": copy.source, "bytes": copy.bytes}
	if best.is_empty():
		if not _may_continue_unsigned():
			return _end(out, 1, "red", "manifest-untrusted", {"rejected": rejected})
		_step(out, 1, "amber", "no-signed-source", {"rejected": rejected})
	else:
		out.serial = best.serial
		out.source = best.source
		out.envelope = best.bytes
		_step(out, 1, "green", "source-verified", {"serial": best.serial, "source": best.source, "rejected": rejected})

	# 2 · Listing. The signed manifest speaks first, and alone where it speaks.
	var signed_manifest: Dictionary = best.get("manifest", {})
	var node := _find_node(signed_manifest.get("nodes", []), base)
	var code: Dictionary = signed_manifest.get("code", {})
	var trust := "signed"
	if node.is_empty():
		node = _find_unsigned_node(base)
		if node.is_empty():
			return _end(out, 2, "red", "not-published")
		trust = "unsigned"
	# R-124: where the node's entry carries its own code_digest, that alone
	# governs for this node; otherwise the manifest's digest or previous. Only
	# a root-signed listing vouches for code: an unsigned one names none.
	if trust == "signed" and str(node.get("code_digest", "")) != "":
		code = {"digest": str(node.code_digest), "previous": ""}
	out.trust = trust
	out.default_cluster = str(node.get("default_cluster", ""))
	var listing_detail := {"node": node.get("key", ""), "trust": trust, "default_cluster": out.default_cluster}
	if trust != "signed":
		listing_detail["unsigned_source"] = _unsigned_source_label()
		out.unsigned_source = listing_detail.unsigned_source
	_step(out, 2, "green", "listed", listing_detail)

	# 3 · The node's own manifest, held to the signed one.
	var answer: Dictionary = await _fetch.call(base + WELL_KNOWN_MANIFEST)
	if not answer.ok:
		return _end(out, 3, "red", "unreachable", {"cause": answer.cause})
	var node_manifest: Variant = NodeTrust.parse_json(answer.body.get_string_from_utf8())
	if answer.status != 200 or not node_manifest is Dictionary:
		return _end(out, 3, "red", "no-manifest", {"status": answer.status})
	if not CosmosLogosSchema.is_valid(node_manifest, schema):
		return _end(out, 3, "red", "invalid", {"why": "schema"})
	if node_manifest.get("network", {}).get("endpoint", "") != base:
		return _end(out, 3, "red", "invalid", {"why": "endpoint"})
	var crypto_block: Dictionary = node_manifest.get("cryptography", {})
	var public_key := str(crypto_block.get("public_key", ""))
	if public_key.begins_with("MISSING"):
		if public_key.contains("signer inactive"):
			return _end(out, 3, "red", "signer-inactive")
		return _end(out, 3, "amber", "unverifiable-no-key")
	var fingerprint := str(crypto_block.get("fingerprint", ""))
	if NodeTrust.fingerprint_from_pem(public_key) != fingerprint:
		return _end(out, 3, "red", "invalid", {"why": "fingerprint"})
	out.fingerprint = fingerprint
	var listed_keys: Array = node.get("keys", [])
	var key: Dictionary = {}
	for candidate in listed_keys:
		if candidate is Dictionary and candidate.get("fingerprint", "") == fingerprint:
			key = candidate
	if key.is_empty():
		return _end(out, 3, "red", "key-mismatch")
	if key.get("status", "") == "revoked":
		return _end(out, 3, "red", "key-revoked")
	var stated := str(node_manifest.get("code", {}).get("digest", ""))
	out.code_digest = stated
	if trust == "signed":
		if stated == "" or not (stated == str(code.get("digest", "")) or stated == str(code.get("previous", ""))):
			return _end(out, 3, "red", "code-mismatch")
		_step(out, 3, "green", "manifest-matches", {"fingerprint": fingerprint, "code_digest": stated})
	else:
		# No signed release source names this node's code, so its digest is
		# observed, never held to anything (ADR-015 §6): amber, and the key
		# and the proof still decide.
		_step(out, 3, "amber", "code-unverifiable", {"fingerprint": fingerprint, "code_digest": stated})

	# 4 · Proof of possession, with one more ask after a throttle (R-122).
	var proof_path := ""
	var auth_path := ""
	for capability in node_manifest.get("capabilities", []):
		if capability is Dictionary and capability.get("verb", "") == PROOF_VERB:
			proof_path = str(capability.get("path", ""))
		if capability is Dictionary and capability.get("verb", "") == AUTH_VERB:
			auth_path = str(capability.get("path", ""))
	if proof_path == "":
		return _end(out, 4, "amber", "unverifiable-no-proof")
	var codename := str(node_manifest.get("identity", {}).get("codename", ""))
	var asks := 0
	while true:
		var challenge := NodeTrust.new_challenge()
		asks += 1
		var proof_answer: Dictionary = await _fetch.call(base + proof_path + "?challenge=" + challenge)
		if not proof_answer.ok:
			return _end(out, 4, "red", "unreachable", {"cause": proof_answer.cause})
		var decided := NodeProof.evaluate(proof_answer.status, proof_answer.body, challenge, base, codename, listed_keys)
		var plan := NodeProof.next_ask(decided, asks, float(_jitter.call()))
		if plan.ask_again:
			_step(out, 4, "amber", decided.reason, {"ask": asks, "wait_seconds": plan.wait_seconds})
			await _sleep.call(plan.wait_seconds)
			continue
		if not decided.passed:
			return _end(out, 4, decided.color, decided.reason, {"ask": asks, "cause": decided.cause})
		break
	_step(out, 4, "green", "proof-verified", {"ask": asks})
	out.auth_path = auth_path
	return _end(out, 0, "green", _green_verdict(trust))


# ─── Extension hooks ─────────────────────────────────────────────────────────
#
# A release build uses these as written: only the signed manifest lists nodes.
# A developer build may extend this class from res://dev_only/, which release
# exports leave out (ADR-015 §6).


# Whether the run goes on when no signed copy verifies.
func _may_continue_unsigned() -> bool:
	return false


# A node the signed manifest does not list, from a source other than the
# signed manifest. Never consulted where the signed manifest lists the endpoint.
func _find_unsigned_node(_base: String) -> Dictionary:
	return {}


# Names the unsigned source a listing came from, for the log.
func _unsigned_source_label() -> String:
	return ""


func _green_verdict(trust: String) -> String:
	return "verified" if trust == "signed" else "verified-unsigned"


# ─── Internals ───────────────────────────────────────────────────────────────


static func _find_node(nodes: Array, base: String) -> Dictionary:
	if base == "":
		return {}
	for candidate in nodes:
		if candidate is Dictionary and candidate.get("endpoint", "") == base:
			return candidate
	return {}



func _step(out: Dictionary, step: int, color: String, reason: String, detail: Dictionary = {}) -> void:
	out.steps.append({"step": step, "color": color, "reason": reason})
	var props := {"endpoint": out.endpoint, "step": step, "color": color, "reason": reason}
	props.merge(detail)
	if color == "red":
		Log.warn(&"omens.identity.node.step", props)
	else:
		Log.info(&"omens.identity.node.step", props)


func _end(out: Dictionary, step: int, color: String, reason: String, detail: Dictionary = {}) -> Dictionary:
	if step > 0:
		_step(out, step, color, reason, detail)
	out.color = color
	out.reason = reason
	out.verdict = reason
	Log.info(&"omens.identity.node.verdict", {
		"endpoint": out.endpoint, "color": color, "verdict": reason,
		"serial": out.serial, "source": out.source,
		"fingerprint": out.fingerprint, "code_digest": out.code_digest,
	})
	return out


static func _integral(value: Variant) -> int:
	if value is int:
		return value
	if value is float and is_finite(value) and value == floorf(value):
		return int(value)
	return -1
