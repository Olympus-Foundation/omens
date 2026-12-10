extends GdUnitTestSuite


# NodeProof: step 4 of the handshake (ADR-015) and the throttle rule (R-122).
# Keys are made in this run and held only in memory (AC-1.7).


const BASE := "https://node.example"
const CODENAME := "olympus-grid"

var _crypto := Crypto.new()
var _node_key: CryptoKey
var _other_key: CryptoKey
var _fingerprint: String
var _listed: Array


func before() -> void:
	_node_key = _crypto.generate_rsa(2048)
	_other_key = _crypto.generate_rsa(2048)
	var cert := _crypto.generate_self_signed_certificate(
		_node_key, "CN=test-node,O=Omens Test,C=US", "20260101000000", "20360101000000")
	_fingerprint = NodeTrust.fingerprint_from_pem(cert.save_to_string())
	_listed = [{"fingerprint": _fingerprint, "status": "active", "public_key_spki": _node_key.save_to_string(true)}]


# A proof response as a node would send it, with parts overridable per test.
func _response(challenge: String, overrides: Dictionary = {}, signer: CryptoKey = null) -> PackedByteArray:
	var timestamp := 1700000000
	var fingerprint: String = overrides.get("fingerprint", _fingerprint)
	var endpoint: String = overrides.get("endpoint", BASE)
	var signed := NodeTrust.proof_frame(CODENAME, endpoint, fingerprint, challenge, timestamp)
	var key := signer if signer != null else _node_key
	var signature := _crypto.sign(HashingContext.HASH_SHA256, NodeTrust.sha256(signed.to_utf8_buffer()), key)
	var body := {
		"agent_codename": CODENAME,
		"endpoint": endpoint,
		"fingerprint": fingerprint,
		"proof_hash": NodeTrust.proof_hash(challenge),
		"timestamp": timestamp,
		"signed": signed,
		"response_signature": Marshalls.raw_to_base64(signature),
	}
	body.merge(overrides.get("body", {}), true)
	return JSON.stringify(body).to_utf8_buffer()


func _eval(status: int, body: PackedByteArray, challenge: String, listed: Array = _listed) -> Dictionary:
	return NodeProof.evaluate(status, body, challenge, BASE, CODENAME, listed)


# ─── 200 ─────────────────────────────────────────────────────────────────────


func test_genuine_proof_passes_green() -> void:
	var ch := NodeTrust.new_challenge()
	var r := _eval(200, _response(ch), ch)
	assert_bool(r.passed).is_true()
	assert_str(r.color).is_equal("green")
	assert_int(r.timestamp).is_equal(1700000000)


func test_proof_for_another_challenge_fails() -> void:
	var r := _eval(200, _response(NodeTrust.new_challenge()), NodeTrust.new_challenge())
	assert_str(r.reason).is_equal("proof-failed")
	assert_str(r.color).is_equal("red")


func test_proof_bound_to_another_endpoint_fails() -> void:
	var ch := NodeTrust.new_challenge()
	assert_str(_eval(200, _response(ch, {"endpoint": "https://look-alike.example"}), ch).reason).is_equal("proof-failed")


func test_proof_signed_by_an_unlisted_key_fails() -> void:
	var ch := NodeTrust.new_challenge()
	assert_str(_eval(200, _response(ch, {}, _other_key), ch).reason).is_equal("proof-failed")


func test_fingerprint_the_manifest_does_not_list_is_key_mismatch() -> void:
	var ch := NodeTrust.new_challenge()
	var fake := "SHA256:" + "A".repeat(43) + "="
	assert_str(_eval(200, _response(ch, {"fingerprint": fake}), ch).reason).is_equal("key-mismatch")


func test_revoked_key_is_refused() -> void:
	var ch := NodeTrust.new_challenge()
	var revoked := [{"fingerprint": _fingerprint, "status": "revoked", "public_key_spki": _node_key.save_to_string(true)}]
	assert_str(_eval(200, _response(ch), ch, revoked).reason).is_equal("key-revoked")


func test_malformed_200_body_fails() -> void:
	var ch := NodeTrust.new_challenge()
	assert_str(_eval(200, "not json".to_utf8_buffer(), ch).reason).is_equal("proof-failed")
	assert_str(_eval(200, _response(ch, {"body": {"timestamp": 1.5}}), ch).reason).is_equal("proof-failed")


# ─── Other statuses ──────────────────────────────────────────────────────────


func test_signer_inactive_is_red() -> void:
	var r := _eval(403, '{"error":"signer-inactive"}'.to_utf8_buffer(), NodeTrust.new_challenge())
	assert_str(r.reason).is_equal("signer-inactive")
	assert_str(r.color).is_equal("red")


func test_a_node_that_will_not_prove_has_failed_the_proof() -> void:
	# R-123: a listed node answering 503 is red proof-failed, its own word kept as the cause.
	var r := _eval(503, '{"error":"signer-unavailable"}'.to_utf8_buffer(), NodeTrust.new_challenge())
	assert_str(r.reason).is_equal("proof-failed")
	assert_str(r.color).is_equal("red")
	assert_str(r.cause).is_equal("signer-unavailable")


# ─── 429 (R-122) ─────────────────────────────────────────────────────────────


func test_throttled_is_amber_not_proof_failed() -> void:
	var r := _eval(429, '{"error":"budget spent","retry_after":12}'.to_utf8_buffer(), NodeTrust.new_challenge())
	assert_bool(r.passed).is_false()
	assert_str(r.color).is_equal("amber")
	assert_str(r.reason).is_equal("unverifiable-throttled")
	assert_float(r.retry_after).is_equal(12.0)


func test_retry_after_missing_or_hostile_is_bounded() -> void:
	var ch := NodeTrust.new_challenge()
	assert_float(_eval(429, '{"error":"x"}'.to_utf8_buffer(), ch).retry_after).is_equal(NodeProof.RETRY_AFTER_DEFAULT_SECONDS)
	assert_float(_eval(429, '{"retry_after":-3}'.to_utf8_buffer(), ch).retry_after).is_equal(NodeProof.RETRY_AFTER_DEFAULT_SECONDS)
	assert_float(_eval(429, '{"retry_after":0}'.to_utf8_buffer(), ch).retry_after).is_equal(NodeProof.RETRY_AFTER_DEFAULT_SECONDS)
	assert_float(_eval(429, '{"retry_after":2.5}'.to_utf8_buffer(), ch).retry_after).is_equal(NodeProof.RETRY_AFTER_DEFAULT_SECONDS)
	assert_float(_eval(429, '{"retry_after":"9"}'.to_utf8_buffer(), ch).retry_after).is_equal(NodeProof.RETRY_AFTER_DEFAULT_SECONDS)
	assert_float(_eval(429, '{"retry_after":1}'.to_utf8_buffer(), ch).retry_after).is_equal(1.0)
	assert_float(_eval(429, '{"retry_after":60}'.to_utf8_buffer(), ch).retry_after).is_equal(60.0)
	assert_float(_eval(429, '{"retry_after":86400}'.to_utf8_buffer(), ch).retry_after).is_equal(NodeProof.RETRY_AFTER_CEILING_SECONDS)


func test_one_more_ask_after_a_throttle_then_stop() -> void:
	var throttled := _eval(429, '{"retry_after":12}'.to_utf8_buffer(), NodeTrust.new_challenge())
	var first := NodeProof.next_ask(throttled, 1, 3.0)
	assert_bool(first.ask_again).is_true()
	assert_float(first.wait_seconds).is_equal(15.0)
	assert_bool(NodeProof.next_ask(throttled, 2, 3.0).ask_again).is_false()


func test_jitter_is_clamped_to_five_seconds() -> void:
	var throttled := _eval(429, '{"retry_after":12}'.to_utf8_buffer(), NodeTrust.new_challenge())
	assert_float(NodeProof.next_ask(throttled, 1, 99.0).wait_seconds).is_equal(17.0)
	assert_float(NodeProof.next_ask(throttled, 1, -4.0).wait_seconds).is_equal(12.0)


func test_only_a_throttle_earns_a_second_ask() -> void:
	var ch := NodeTrust.new_challenge()
	assert_bool(NodeProof.next_ask(_eval(200, _response(ch), ch), 1, 0.0).ask_again).is_false()
	assert_bool(NodeProof.next_ask(_eval(403, '{"error":"signer-inactive"}'.to_utf8_buffer(), ch), 1, 0.0).ask_again).is_false()
