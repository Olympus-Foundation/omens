extends GdUnitTestSuite


# NodeTrust (ADR-015). Every key here is made in this run and lives only in
# memory (AC-1.7): a throw-away test root, a second root, and a node key with
# its self-signed certificate. Nothing is read from disk or from the network.


var _crypto := Crypto.new()
var _root: CryptoKey
var _other_root: CryptoKey
var _node_key: CryptoKey
var _node_cert: X509Certificate


func before() -> void:
	_root = _crypto.generate_rsa(4096)
	_other_root = _crypto.generate_rsa(4096)
	_node_key = _crypto.generate_rsa(2048)
	_node_cert = _crypto.generate_self_signed_certificate(
		_node_key, "CN=test-node,O=Omens Test,C=US", "20260101000000", "20360101000000")


# ─── Helpers ─────────────────────────────────────────────────────────────────


func _public_pem(key: CryptoKey) -> String:
	return key.save_to_string(true)


func _sign(message: PackedByteArray, key: CryptoKey) -> PackedByteArray:
	return _crypto.sign(HashingContext.HASH_SHA256, NodeTrust.sha256(message), key)


func _envelope(payload: PackedByteArray, signer: CryptoKey, root_pem: String) -> PackedByteArray:
	return JSON.stringify({
		"payload": Marshalls.raw_to_base64(payload),
		"signature": Marshalls.raw_to_base64(_sign(payload, signer)),
		"root_fingerprint": NodeTrust.fingerprint_from_pem(root_pem),
	}).to_utf8_buffer()


func _manifest_bytes(serial: int) -> PackedByteArray:
	# CRLF on purpose: the signature covers exact bytes, whatever they are.
	return ('{"metadata":{"serial":%d},"nodes":[]}\r\n' % serial).to_utf8_buffer()


# ─── Envelope ────────────────────────────────────────────────────────────────


func test_envelope_opens_under_its_root() -> void:
	var root_pem := _public_pem(_root)
	var payload := _manifest_bytes(7)
	var result: Dictionary = NodeTrust.open_envelope(_envelope(payload, _root, root_pem), root_pem)
	assert_bool(result.ok).is_true()
	assert_int(int(result.manifest.metadata.serial)).is_equal(7)
	assert_array(Array(result.payload_bytes)).is_equal(Array(payload))


func test_envelope_with_changed_payload_is_refused() -> void:
	var root_pem := _public_pem(_root)
	var env: Dictionary = NodeTrust.parse_json(_envelope(_manifest_bytes(7), _root, root_pem).get_string_from_utf8())
	env.payload = Marshalls.raw_to_base64(_manifest_bytes(8))
	var result: Dictionary = NodeTrust.open_envelope(JSON.stringify(env).to_utf8_buffer(), root_pem)
	assert_str(result.reason).is_equal("signature-invalid")


func test_envelope_signed_by_another_key_is_refused() -> void:
	var root_pem := _public_pem(_root)
	var result: Dictionary = NodeTrust.open_envelope(_envelope(_manifest_bytes(7), _other_root, root_pem), root_pem)
	assert_str(result.reason).is_equal("signature-invalid")


func test_envelope_for_another_root_is_refused() -> void:
	var root_pem := _public_pem(_root)
	var result: Dictionary = NodeTrust.open_envelope(_envelope(_manifest_bytes(7), _root, root_pem), _public_pem(_other_root))
	assert_str(result.reason).is_equal("root-mismatch")


func test_envelope_that_is_not_json_is_refused_quietly() -> void:
	assert_str(NodeTrust.open_envelope("not json".to_utf8_buffer(), _public_pem(_root)).reason).is_equal("envelope-not-json")
	assert_str(NodeTrust.open_envelope('{"payload":"QQ=="}'.to_utf8_buffer(), _public_pem(_root)).reason).is_equal("envelope-incomplete")


# ─── Proof of possession ─────────────────────────────────────────────────────


func test_proof_verifies_under_the_listed_key_only() -> void:
	var fingerprint := NodeTrust.fingerprint_from_pem(_node_cert.save_to_string())
	var challenge := NodeTrust.new_challenge()
	var frame := NodeTrust.proof_frame("olympus-grid", "https://node.example", fingerprint, challenge, 1700000000).to_utf8_buffer()
	var signature := _sign(frame, _node_key)
	assert_bool(NodeTrust.verify_rsa_sha256(frame, signature, _public_pem(_node_key))).is_true()
	assert_bool(NodeTrust.verify_rsa_sha256(frame, signature, _public_pem(_root))).is_false()


func test_proof_for_another_endpoint_does_not_verify() -> void:
	var fingerprint := NodeTrust.fingerprint_from_pem(_node_cert.save_to_string())
	var challenge := NodeTrust.new_challenge()
	var real := NodeTrust.proof_frame("olympus-grid", "https://node.example", fingerprint, challenge, 1700000000).to_utf8_buffer()
	var replayed := NodeTrust.proof_frame("olympus-grid", "https://look-alike.example", fingerprint, challenge, 1700000000).to_utf8_buffer()
	assert_bool(NodeTrust.verify_rsa_sha256(replayed, _sign(real, _node_key), _public_pem(_node_key))).is_false()


func test_challenge_is_64_hex_and_fresh() -> void:
	var a := NodeTrust.new_challenge()
	var b := NodeTrust.new_challenge()
	assert_int(a.length()).is_equal(64)
	assert_bool(a.is_valid_hex_number()).is_true()
	assert_str(a).is_not_equal(b)


func test_fingerprint_has_the_schema_shape() -> void:
	var fp := NodeTrust.fingerprint_from_pem(_node_cert.save_to_string())
	var re := RegEx.create_from_string("^SHA256:[A-Za-z0-9+/]{43}=\\z")
	assert_object(re.search(fp)).is_not_null()
	assert_str(NodeTrust.fingerprint_from_pem("no pem here")).is_equal("")


# ─── Endpoints ───────────────────────────────────────────────────────────────


func test_canonical_endpoint() -> void:
	var cases := {
		"https://APP.Olympus-Grid.com/": "https://app.olympus-grid.com",
		"https://app.olympus-grid.com.:443": "https://app.olympus-grid.com",
		"https://x.example/iris//": "https://x.example/iris",
		"https://xn--bcher-kva.example": "https://xn--bcher-kva.example",
		"https://x.example:8443/iris": "",
		"http://app.olympus-grid.com": "",
		"https://app.olympus-grid.com/?a=1": "",
		"https://user@app.olympus-grid.com": "",
		"https://bücher.example": "",
		"https://x.example/a/../b": "",
		"ftp://x": "",
	}
	for input: String in cases:
		assert_str(NodeTrust.canonical_endpoint(input)).override_failure_message(input).is_equal(cases[input])


func test_custom_url_input_drops_the_well_known_path() -> void:
	assert_str(NodeTrust.base_url_from_input(" https://x.example/iris/.well-known/cosmos-logos.json ")).is_equal("https://x.example/iris")
