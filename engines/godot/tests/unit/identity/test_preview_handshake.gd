extends GdUnitTestSuite


# The developer-build preview (ADR-015 §6), loaded by path from res://dev_only/
# as IdentityNodes loads it. Keys are made in this run and held in memory.


const BASE := "https://scratch.example/iris"
const DIGEST := "SHA256:CCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCC="
const TOP_DIGEST := "SHA256:TTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTT="
const PREVIEW_SCRIPT := "res://dev_only/preview_handshake.gd"

var _crypto := Crypto.new()
var _root: CryptoKey
var _node_key: CryptoKey
var _other_key: CryptoKey
var _node_cert_pem: String
var _fingerprint: String
var _routes: Dictionary


func before() -> void:
	_root = _crypto.generate_rsa(4096)
	_node_key = _crypto.generate_rsa(2048)
	_other_key = _crypto.generate_rsa(2048)
	_node_cert_pem = _crypto.generate_self_signed_certificate(
		_node_key, "CN=scratch,O=Omens Test,C=US", "20260101000000", "20360101000000").save_to_string()
	_fingerprint = NodeTrust.fingerprint_from_pem(_node_cert_pem)


func before_test() -> void:
	_routes = {}
	_routes[BASE + NodeHandshake.WELL_KNOWN_MANIFEST] = _ok(200, JSON.stringify({
		"identity": {"codename": "olympus-grid", "role": "node"},
		"network": {"endpoint": BASE},
		"cryptography": {"algorithm": "RSA-SHA256", "public_key": _node_cert_pem, "fingerprint": _fingerprint},
		"code": {"digest": DIGEST},
		"capabilities": [{"verb": "x-node-proof", "path": "/proof"}],
	}))


func _ok(status: int, text: String) -> Dictionary:
	return {"ok": true, "status": status, "body": text.to_utf8_buffer(), "cause": ""}


func _fetch(url: String) -> Dictionary:
	if url.begins_with(BASE + "/proof?challenge="):
		var challenge := url.get_slice("challenge=", 1)
		var signed := NodeTrust.proof_frame("olympus-grid", BASE, _fingerprint, challenge, 1700000000)
		var sig := _crypto.sign(HashingContext.HASH_SHA256, NodeTrust.sha256(signed.to_utf8_buffer()), _node_key)
		return _ok(200, JSON.stringify({"agent_codename": "olympus-grid", "endpoint": BASE, "fingerprint": _fingerprint,
			"proof_hash": NodeTrust.proof_hash(challenge), "timestamp": 1700000000, "signed": signed,
			"response_signature": Marshalls.raw_to_base64(sig)}))
	return _routes.get(url, {"ok": false, "status": 0, "body": PackedByteArray(), "cause": "dns"})


func _noop(_s: float) -> void:
	pass


func _zero() -> float:
	return 0.0


func _preview(spki_key: CryptoKey, endpoint: String = BASE, entry_digest: String = DIGEST, top_digest: String = "") -> String:
	var entry := {"key": "scratch", "endpoint": endpoint,
		"keys": [{"fingerprint": _fingerprint, "status": "active", "public_key_spki": spki_key.save_to_string(true)}]}
	if entry_digest != "":
		entry["code_digest"] = entry_digest
	var doc := {"nodes": [entry]}
	if top_digest != "":
		doc["code"] = {"digest": top_digest, "previous": null}
	return JSON.stringify(doc)


func _signed_envelope_listing_base_with(spki_key: CryptoKey) -> PackedByteArray:
	var manifest := {"identity": {"role": "authority"}, "metadata": {"serial": 2},
		"code": {"digest": DIGEST, "previous": null},
		"nodes": [{"key": "scratch", "endpoint": BASE,
			"keys": [{"fingerprint": _fingerprint, "status": "active", "public_key_spki": spki_key.save_to_string(true)}]}]}
	var payload := JSON.stringify(manifest).to_utf8_buffer()
	var sig := _crypto.sign(HashingContext.HASH_SHA256, NodeTrust.sha256(payload), _root)
	return JSON.stringify({"payload": Marshalls.raw_to_base64(payload), "signature": Marshalls.raw_to_base64(sig),
		"root_fingerprint": NodeTrust.fingerprint_from_pem(_root.save_to_string(true))}).to_utf8_buffer()


func _preview_handshake(text: String) -> NodeHandshake:
	return load(PREVIEW_SCRIPT).new(_fetch, _noop, _zero, text)


func test_the_developer_script_is_present_in_this_build() -> void:
	assert_bool(ResourceLoader.exists(PREVIEW_SCRIPT)).is_true()


func test_a_scratch_listed_only_by_preview_ends_verified_preview() -> void:
	var r: Dictionary = await _preview_handshake(_preview(_node_key)).run(BASE, _root.save_to_string(true), {}, [], 0)
	assert_str(r.verdict).is_equal("verified-preview")
	assert_str(r.trust).is_equal("unsigned")
	assert_str(r.color).is_equal("green")


func test_without_preview_the_same_scratch_is_manifest_untrusted() -> void:
	var r: Dictionary = await NodeHandshake.new(_fetch, _noop, _zero).run(BASE, _root.save_to_string(true), {}, [], 0)
	assert_str(r.verdict).is_equal("manifest-untrusted")


func test_an_endpoint_the_preview_does_not_list_is_not_published() -> void:
	var r: Dictionary = await _preview_handshake(_preview(_node_key, "https://other.example")).run(BASE, _root.save_to_string(true), {}, [], 0)
	assert_str(r.verdict).is_equal("not-published")


func test_where_the_signed_manifest_lists_the_endpoint_it_alone_decides() -> void:
	# The signed manifest lists BASE with a key the node cannot prove; the preview
	# lists the right key. The signed listing must win, so the proof fails.
	var held := [{"bytes": _signed_envelope_listing_base_with(_other_key), "source": "shipped"}]
	var r: Dictionary = await _preview_handshake(_preview(_node_key)).run(BASE, _root.save_to_string(true), {}, held, 0)
	assert_str(r.trust).is_equal("signed")
	assert_str(r.verdict).is_equal("proof-failed")


func test_a_preview_that_is_not_json_adds_nothing() -> void:
	var h := _preview_handshake("not json")
	assert_int(h.preview_count()).is_equal(0)
	var r: Dictionary = await h.run(BASE, _root.save_to_string(true), {}, [], 0)
	assert_str(r.verdict).is_equal("manifest-untrusted")


func test_a_preview_entry_with_a_non_canonical_endpoint_is_ignored() -> void:
	assert_int(_preview_handshake(_preview(_node_key, "https://Scratch.example/iris/")).preview_count()).is_equal(0)


# ─── A preview names no code (ADR-015 §6, amended 2026-12-19) ────────────────


func _step3(r: Dictionary) -> Dictionary:
	for s in r.steps:
		if int(s.step) == 3:
			return s
	return {}


func test_preview_code_is_unverifiable_whatever_the_preview_names() -> void:
	# The node states DIGEST; the entry and the top level name other digests.
	var other := "SHA256:OOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOO="
	var r: Dictionary = await _preview_handshake(_preview(_node_key, BASE, other, TOP_DIGEST)).run(BASE, _root.save_to_string(true), {}, [], 0)
	assert_str(r.verdict).is_equal("verified-preview")
	assert_str(r.color).is_equal("green")
	assert_str(str(_step3(r).color)).is_equal("amber")
	assert_str(str(_step3(r).reason)).is_equal("code-unverifiable")
	assert_str(r.code_digest).is_equal(DIGEST)


func test_preview_with_no_digest_still_runs_to_the_proof() -> void:
	var r: Dictionary = await _preview_handshake(_preview(_node_key, BASE, "", "")).run(BASE, _root.save_to_string(true), {}, [], 0)
	assert_str(r.verdict).is_equal("verified-preview")
	assert_str(str(_step3(r).reason)).is_equal("code-unverifiable")
