class_name NodeProof
extends RefCounted


# Step 4 of the node handshake: proof of possession (ADR-015), decided from a
# response the caller fetched. No network, no state, no logging here; the
# handshake runner fetches, logs its business events, and asks this file what
# the answer means.
#
# A result is {passed: bool, color: "green"|"amber"|"red", reason: String,
# retry_after: float, timestamp: int}. `passed` means step 4 is green; the
# handshake's overall verdict is the runner's.
#
# Throttling (R-122): a 429 is not a failed proof. It ends the step amber
# `unverifiable-throttled`. The runner may ask once more, with a new challenge,
# after retry_after plus up to five seconds of jitter: two asks at most in one
# run (see next_ask()).


const MAX_ASKS: int = 2
const MAX_JITTER_SECONDS: float = 5.0
# R-122: retry_after is a whole number from 1 to 60. Anything else waits the
# default; above the ceiling waits the ceiling. A node chooses the number, and
# a hostile one must not be able to park a client.
const RETRY_AFTER_CEILING_SECONDS: float = 60.0
const RETRY_AFTER_DEFAULT_SECONDS: float = 5.0


# status: HTTP status of the proof response. body: its exact bytes.
# challenge: the 64-hex challenge this client sent. base_url: the canonical
# endpoint it called. codename: the codename the node manifest gave.
# listed_keys: the signed manifest's keys for this node, each
# {fingerprint, status, public_key_spki}.
static func evaluate(status: int, body: PackedByteArray, challenge: String, base_url: String, codename: String, listed_keys: Array) -> Dictionary:
	var parsed: Variant = NodeTrust.parse_json(body.get_string_from_utf8())
	var data: Dictionary = parsed if parsed is Dictionary else {}
	match status:
		200:
			return _evaluate_signed(data, challenge, base_url, codename, listed_keys)
		429:
			return _result(false, "amber", "unverifiable-throttled", {"retry_after": _retry_after(data)})
		403:
			if str(data.get("error", "")) == "signer-inactive":
				return _result(false, "red", "signer-inactive")
			return _result(false, "red", "proof-failed")
	# Any other refusal, 503 included (R-123): the signed manifest lists a key for
	# this node, so a node that will not prove has failed the proof. The node's
	# own word stays as the cause.
	return _result(false, "red", "proof-failed", {"cause": str(data.get("error", "status-%d" % status))})


# After an answer, whether to ask again and how long to wait first. asks_made
# counts asks already sent in this run. jitter is drawn by the caller and
# clamped here to [0, 5] seconds. Only a throttled answer earns a second ask.
static func next_ask(result: Dictionary, asks_made: int, jitter: float) -> Dictionary:
	if result.get("reason", "") != "unverifiable-throttled" or asks_made >= MAX_ASKS:
		return {"ask_again": false, "wait_seconds": 0.0}
	var wait := float(result.get("retry_after", RETRY_AFTER_DEFAULT_SECONDS)) + clampf(jitter, 0.0, MAX_JITTER_SECONDS)
	return {"ask_again": true, "wait_seconds": wait}


# ─── Internals ───────────────────────────────────────────────────────────────


static func _evaluate_signed(data: Dictionary, challenge: String, base_url: String, codename: String, listed_keys: Array) -> Dictionary:
	for field in ["fingerprint", "proof_hash", "signed", "response_signature"]:
		if not data.get(field) is String:
			return _result(false, "red", "proof-failed")
	var ts: Variant = data.get("timestamp")
	if not ((ts is float or ts is int) and is_finite(float(ts)) and float(ts) == floorf(float(ts))):
		return _result(false, "red", "proof-failed")
	var timestamp := int(ts)

	if data.proof_hash != NodeTrust.proof_hash(challenge):
		return _result(false, "red", "proof-failed", {"timestamp": timestamp})

	var key: Dictionary = {}
	for candidate in listed_keys:
		if candidate is Dictionary and candidate.get("fingerprint", "") == data.fingerprint:
			key = candidate
			break
	if key.is_empty():
		return _result(false, "red", "key-mismatch", {"timestamp": timestamp})
	if key.get("status", "") == "revoked":
		return _result(false, "red", "key-revoked", {"timestamp": timestamp})

	var expected := NodeTrust.proof_frame(codename, base_url, data.fingerprint, challenge, timestamp)
	if data.signed != expected:
		return _result(false, "red", "proof-failed", {"timestamp": timestamp})

	# Verified under the key the signed manifest publishes, never one the node served.
	var signature := Marshalls.base64_to_raw(data.response_signature)
	if not NodeTrust.verify_rsa_sha256(expected.to_utf8_buffer(), signature, str(key.get("public_key_spki", ""))):
		return _result(false, "red", "proof-failed", {"timestamp": timestamp})

	return _result(true, "green", "proof-verified", {"timestamp": timestamp})


static func _retry_after(data: Dictionary) -> float:
	var value: Variant = data.get("retry_after")
	if not (value is float or value is int) or not is_finite(float(value)):
		return RETRY_AFTER_DEFAULT_SECONDS
	var seconds := float(value)
	if seconds != floorf(seconds) or seconds < 1.0:
		return RETRY_AFTER_DEFAULT_SECONDS
	return minf(seconds, RETRY_AFTER_CEILING_SECONDS)


static func _result(passed: bool, color: String, reason: String, extra: Dictionary = {}) -> Dictionary:
	var out := {"passed": passed, "color": color, "reason": reason, "cause": "", "retry_after": 0.0, "timestamp": 0}
	out.merge(extra, true)
	return out
