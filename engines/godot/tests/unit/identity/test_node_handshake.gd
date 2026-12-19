extends GdUnitTestSuite


# NodeHandshake end to end against a fake network (ADR-015). Every key is made
# in this run and held in memory (AC-1.7). The schema is passed empty here:
# the validator has its own tests against grid's fixtures.


const BASE := "https://node.example"
const DIGEST := "SHA256:CCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCC="
const OLD_DIGEST := "SHA256:BBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBB="
const ENTRY_DIGEST := "SHA256:EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE="

var _crypto := Crypto.new()
var _root: CryptoKey
var _node_key: CryptoKey
var _node_cert_pem: String
var _fingerprint: String

# Per test: url → response, the proof answers in order, and the waits taken.
var _routes: Dictionary
var _proof_answers: Array
var _waits: Array


func before() -> void:
	_root = _crypto.generate_rsa(4096)
	_node_key = _crypto.generate_rsa(2048)
	_node_cert_pem = _crypto.generate_self_signed_certificate(
		_node_key, "CN=test-node,O=Omens Test,C=US", "20260101000000", "20360101000000").save_to_string()
	_fingerprint = NodeTrust.fingerprint_from_pem(_node_cert_pem)


func before_test() -> void:
	_routes = {}
	_proof_answers = []
	_waits = []


# ─── The fake network ────────────────────────────────────────────────────────


func _fetch(url: String) -> Dictionary:
	if url.begins_with(BASE + "/proof?challenge="):
		var challenge := url.get_slice("challenge=", 1)
		var kind: String = _proof_answers.pop_front() if not _proof_answers.is_empty() else "ok"
		match kind:
			"throttle": return _ok(429, '{"error":"budget","retry_after":7}')
			"inactive": return _ok(403, '{"error":"signer-inactive"}')
		return _ok(200, JSON.stringify(_proof_body(challenge)))
	if _routes.has(url):
		return _routes[url]
	return {"ok": false, "status": 0, "body": PackedByteArray(), "cause": "dns"}


func _sleep(seconds: float) -> void:
	_waits.append(seconds)


func _jitter() -> float:
	return 1.0


func _handshake() -> NodeHandshake:
	return NodeHandshake.new(_fetch, _sleep, _jitter)


func _ok(status: int, text: String) -> Dictionary:
	return {"ok": true, "status": status, "body": text.to_utf8_buffer(), "cause": ""}


# ─── Documents ───────────────────────────────────────────────────────────────


func _canonical(serial: int, overrides: Dictionary = {}) -> Dictionary:
	var key_status: String = overrides.get("key_status", "active")
	var manifest := {
		"cosmos_logos_version": "1.2.0",
		"identity": {"codename": "olympus-foundation", "role": "authority", "repo": "https://example.invalid/grid"},
		"metadata": {"serial": serial, "updated": "2026-12-08T00:00:00Z"},
		"code": {"digest": DIGEST, "previous": OLD_DIGEST},
		"nodes": [{
			"key": "test", "endpoint": overrides.get("endpoint", BASE), "enforcement": "observe",
			"keys": [{"fingerprint": _fingerprint, "status": key_status,
				"certificate": _node_cert_pem, "public_key_spki": _node_key.save_to_string(true)}],
		}],
	}
	if overrides.has("node_code_digest"):
		manifest.nodes[0]["code_digest"] = overrides.node_code_digest
	if overrides.has("default_cluster"):
		manifest.nodes[0]["default_cluster"] = overrides.default_cluster
	return manifest


func _envelope(manifest: Dictionary) -> PackedByteArray:
	var payload := JSON.stringify(manifest).to_utf8_buffer()
	var signature := _crypto.sign(HashingContext.HASH_SHA256, NodeTrust.sha256(payload), _root)
	return JSON.stringify({"payload": Marshalls.raw_to_base64(payload), "signature": Marshalls.raw_to_base64(signature),
		"root_fingerprint": NodeTrust.fingerprint_from_pem(_root.save_to_string(true))}).to_utf8_buffer()


func _node_manifest(overrides: Dictionary = {}) -> String:
	return JSON.stringify({
		"identity": {"codename": "olympus-grid", "role": "node"},
		"network": {"endpoint": BASE},
		"cryptography": {"algorithm": "RSA-SHA256", "public_key": overrides.get("public_key", _node_cert_pem),
			"fingerprint": overrides.get("fingerprint", _fingerprint)},
		"code": {"digest": overrides.get("digest", DIGEST)},
		"capabilities": [{"verb": "auth", "path": "/services/apexrest/v1/app/auth"}, {"verb": "x-node-proof", "path": "/proof"}],
	})


func _proof_body(challenge: String) -> Dictionary:
	var signed := NodeTrust.proof_frame("olympus-grid", BASE, _fingerprint, challenge, 1700000000)
	var signature := _crypto.sign(HashingContext.HASH_SHA256, NodeTrust.sha256(signed.to_utf8_buffer()), _node_key)
	return {"agent_codename": "olympus-grid", "endpoint": BASE, "fingerprint": _fingerprint,
		"proof_hash": NodeTrust.proof_hash(challenge), "timestamp": 1700000000, "signed": signed,
		"response_signature": Marshalls.raw_to_base64(signature)}


func _serve(canonical: Dictionary, node_manifest_text: String = "") -> void:
	_routes[BASE + NodeHandshake.WELL_KNOWN_ENVELOPE] = _ok(200, _envelope(canonical).get_string_from_utf8())
	_routes[BASE + NodeHandshake.WELL_KNOWN_MANIFEST] = _ok(200, node_manifest_text if node_manifest_text != "" else _node_manifest())


func _run(held: Array = [], floor := 0) -> Dictionary:
	return await _handshake().run(BASE, _root.save_to_string(true), {}, held, floor)


# ─── Runs ────────────────────────────────────────────────────────────────────


func test_genuine_node_is_verified_from_its_own_envelope() -> void:
	_serve(_canonical(3))
	var r: Dictionary = await _run()
	assert_str(r.verdict).is_equal("verified")
	assert_str(r.color).is_equal("green")
	assert_str(r.source).is_equal("node")
	assert_int(r.serial).is_equal(3)
	assert_str(r.code_digest).is_equal(DIGEST)
	assert_int(r.steps.size()).is_equal(4)
	assert_str(r.auth_path).is_equal("/services/apexrest/v1/app/auth")


func test_the_listing_names_its_default_cluster() -> void:
	_serve(_canonical(3, {"default_cluster": "https://cluster.example"}))
	var r: Dictionary = await _run()
	assert_str(r.verdict).is_equal("verified")
	assert_str(r.default_cluster).is_equal("https://cluster.example")


func test_a_listing_without_a_default_cluster_names_none() -> void:
	_serve(_canonical(3))
	var r: Dictionary = await _run()
	assert_str(r.default_cluster).is_equal("")


func test_the_highest_verified_serial_wins() -> void:
	_serve(_canonical(3))
	var r: Dictionary = await _run([{"bytes": _envelope(_canonical(5)), "source": "shipped"}])
	assert_int(r.serial).is_equal(5)
	assert_str(r.source).is_equal("shipped")


func test_a_rolled_back_envelope_is_refused() -> void:
	_serve(_canonical(3))
	var r: Dictionary = await _run([], 4)
	assert_str(r.verdict).is_equal("manifest-untrusted")


func test_no_verified_copy_is_manifest_untrusted() -> void:
	_routes[BASE + NodeHandshake.WELL_KNOWN_ENVELOPE] = _ok(200, '{"payload":"QQ==","signature":"QQ==","root_fingerprint":"x"}')
	var r: Dictionary = await _run()
	assert_str(r.verdict).is_equal("manifest-untrusted")
	assert_str(r.color).is_equal("red")


func test_an_endpoint_the_manifest_does_not_list_is_not_published() -> void:
	_serve(_canonical(3, {"endpoint": "https://other.example"}))
	var r: Dictionary = await _run()
	assert_str(r.verdict).is_equal("not-published")
	assert_int(r.steps.size()).is_equal(2)


func test_a_node_on_unsigned_code_is_code_mismatch() -> void:
	_serve(_canonical(3), _node_manifest({"digest": "SHA256:" + "D".repeat(43) + "="}))
	assert_str((await _run()).verdict).is_equal("code-mismatch")


func test_a_node_on_the_previous_release_still_passes() -> void:
	_serve(_canonical(3), _node_manifest({"digest": OLD_DIGEST}))
	assert_str((await _run()).verdict).is_equal("verified")


func test_a_revoked_key_is_refused() -> void:
	_serve(_canonical(3, {"key_status": "revoked"}))
	assert_str((await _run()).verdict).is_equal("key-revoked")


func test_a_node_with_its_signer_off_is_signer_inactive() -> void:
	_serve(_canonical(3), _node_manifest({"public_key": "MISSING — signer inactive", "fingerprint": "MISSING — signer inactive"}))
	var r: Dictionary = await _run()
	assert_str(r.verdict).is_equal("signer-inactive")
	assert_str(r.auth_path).is_empty()


func test_a_node_that_cannot_be_reached_says_why() -> void:
	_routes[BASE + NodeHandshake.WELL_KNOWN_ENVELOPE] = _ok(404, "")
	var r: Dictionary = await _run([{"bytes": _envelope(_canonical(3)), "source": "shipped"}])
	assert_str(r.verdict).is_equal("unreachable")
	assert_str(r.source).is_equal("shipped")


func test_a_throttle_then_a_proof_is_verified_after_the_wait() -> void:
	_serve(_canonical(3))
	_proof_answers = ["throttle", "ok"]
	var r: Dictionary = await _run()
	assert_str(r.verdict).is_equal("verified")
	assert_array(_waits).is_equal([8.0])


func test_two_throttles_end_amber() -> void:
	_serve(_canonical(3))
	_proof_answers = ["throttle", "throttle"]
	var r: Dictionary = await _run()
	assert_str(r.verdict).is_equal("unverifiable-throttled")
	assert_str(r.color).is_equal("amber")
	assert_array(_waits).is_equal([8.0])


func test_a_url_that_is_not_https_is_not_published() -> void:
	var r: Dictionary = await _handshake().run("http://node.example", _root.save_to_string(true), {}, [{"bytes": _envelope(_canonical(3)), "source": "shipped"}], 0)
	assert_str(r.verdict).is_equal("not-published")


# ─── R-124: a node entry's own code_digest alone governs ─────────────────────


func test_an_entry_digest_governs_when_the_node_states_it() -> void:
	_serve(_canonical(3, {"node_code_digest": ENTRY_DIGEST}), _node_manifest({"digest": ENTRY_DIGEST}))
	assert_str((await _run()).verdict).is_equal("verified")


func test_with_an_entry_digest_the_top_level_digest_no_longer_passes() -> void:
	_serve(_canonical(3, {"node_code_digest": ENTRY_DIGEST}), _node_manifest({"digest": DIGEST}))
	assert_str((await _run()).verdict).is_equal("code-mismatch")


func test_with_an_entry_digest_previous_no_longer_passes() -> void:
	_serve(_canonical(3, {"node_code_digest": ENTRY_DIGEST}), _node_manifest({"digest": OLD_DIGEST}))
	assert_str((await _run()).verdict).is_equal("code-mismatch")
