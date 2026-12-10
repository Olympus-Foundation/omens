class_name NodeTrust
extends RefCounted


# Pure functions for the Olympus-Grid node handshake (ADR-015).
#
# No network, no state, no logging: the handshake that calls these logs its own
# business events. Every signature check here is RSASSA-PKCS1-v1_5 over SHA-256
# through Godot's Crypto class; nothing in this file implements RSA by hand.


const PROOF_FRAME_PREFIX: String = "cosmos-logos-node-proof/v1"
const CHALLENGE_BYTES: int = 32


# ─── Endpoints ───────────────────────────────────────────────────────────────


# The one canonical form of a node endpoint (schema 1.2.0): https, lowercase
# ASCII host, no port, no trailing dot, path prefix kept, no trailing slash.
# Returns "" for anything that is not an HTTPS base URL (query, fragment,
# credentials and non-ASCII hosts are refused, not repaired).
static func canonical_endpoint(url: String) -> String:
	var s := url.strip_edges()
	var scheme_end := s.find("://")
	if scheme_end <= 0:
		return ""
	var scheme := s.substr(0, scheme_end).to_lower()
	if scheme != "https":
		return ""
	var rest := s.substr(scheme_end + 3)
	if rest.contains("?") or rest.contains("#") or rest.contains("@") or rest.contains("\\"):
		return ""
	var slash := rest.find("/")
	var authority := rest if slash < 0 else rest.substr(0, slash)
	var path := "" if slash < 0 else rest.substr(slash)
	var host := authority
	var port := ""
	var colon := authority.rfind(":")
	if colon >= 0:
		host = authority.substr(0, colon)
		port = authority.substr(colon + 1)
		if not port.is_valid_int():
			return ""
	host = host.to_lower()
	while host.ends_with("."):
		host = host.substr(0, host.length() - 1)
	if host == "" or not _is_ascii(host):
		return ""
	# The schema allows no port at all. An explicit :443 is the same URL and is
	# dropped; any other port cannot name a published endpoint.
	if port != "" and port != "443":
		return ""
	port = ""
	while path.ends_with("/"):
		path = path.substr(0, path.length() - 1)
	if path.contains("/../") or path.ends_with("/..") or path.contains("/./"):
		return ""
	return "https://" + host + ("" if port == "" else ":" + port) + path


# What a person types into the custom-URL field, reduced to a base URL: a
# trailing /.well-known/cosmos-logos.json is removed, then canonical_endpoint().
static func base_url_from_input(text: String) -> String:
	var s := text.strip_edges()
	const WELL_KNOWN := "/.well-known/cosmos-logos.json"
	if s.ends_with(WELL_KNOWN):
		s = s.substr(0, s.length() - WELL_KNOWN.length())
	return canonical_endpoint(s)


# ─── Hashes and fingerprints ─────────────────────────────────────────────────


static func sha256(data: PackedByteArray) -> PackedByteArray:
	var ctx := HashingContext.new()
	ctx.start(HashingContext.HASH_SHA256)
	ctx.update(data)
	return ctx.finish()


# "SHA256:" + base64 of the SHA-256 of the DER inside the first PEM block.
# For a certificate this is the node-key fingerprint; for a PUBLIC KEY block it
# is the root fingerprint. Returns "" when the text holds no PEM block.
static func fingerprint_from_pem(pem: String) -> String:
	var der := pem_to_der(pem)
	if der.is_empty():
		return ""
	return "SHA256:" + Marshalls.raw_to_base64(sha256(der))


static func pem_to_der(pem: String) -> PackedByteArray:
	var body := ""
	var inside := false
	for raw_line in pem.split("\n"):
		var line := raw_line.strip_edges()
		if line.begins_with("-----BEGIN "):
			inside = true
			continue
		if line.begins_with("-----END "):
			break
		if inside:
			body += line
	if body == "":
		return PackedByteArray()
	return Marshalls.base64_to_raw(body)


# ─── Signatures ──────────────────────────────────────────────────────────────


# RSA-SHA256 (PKCS#1 v1.5) over `message`, under a PUBLIC KEY PEM.
static func verify_rsa_sha256(message: PackedByteArray, signature: PackedByteArray, public_key_pem: String) -> bool:
	if signature.is_empty():
		return false
	var key := CryptoKey.new()
	if key.load_from_string(public_key_pem, true) != OK:
		return false
	return Crypto.new().verify(HashingContext.HASH_SHA256, sha256(message), signature, key)


# Opens a signed envelope: {payload, signature, root_fingerprint}, where payload
# is the base64 of the manifest's exact bytes. The signature is checked over the
# decoded bytes, and the bytes are parsed only after it verifies.
# Returns {ok: bool, reason: String, payload_bytes: PackedByteArray, manifest: Dictionary}.
static func open_envelope(envelope_bytes: PackedByteArray, root_public_key_pem: String) -> Dictionary:
	var out := {"ok": false, "reason": "", "payload_bytes": PackedByteArray(), "manifest": {}}
	var envelope: Variant = parse_json(envelope_bytes.get_string_from_utf8())
	if not envelope is Dictionary:
		out.reason = "envelope-not-json"
		return out
	var payload_b64: Variant = envelope.get("payload")
	var signature_b64: Variant = envelope.get("signature")
	var root_fp: Variant = envelope.get("root_fingerprint")
	if not (payload_b64 is String and signature_b64 is String and root_fp is String):
		out.reason = "envelope-incomplete"
		return out
	if root_fp != fingerprint_from_pem(root_public_key_pem):
		out.reason = "root-mismatch"
		return out
	var payload := Marshalls.base64_to_raw(payload_b64)
	var signature := Marshalls.base64_to_raw(signature_b64)
	if payload.is_empty() or not verify_rsa_sha256(payload, signature, root_public_key_pem):
		out.reason = "signature-invalid"
		return out
	var manifest: Variant = parse_json(payload.get_string_from_utf8())
	if not manifest is Dictionary:
		out.reason = "manifest-not-json"
		return out
	out.ok = true
	out.payload_bytes = payload
	out.manifest = manifest
	return out


# ─── Proof of possession ─────────────────────────────────────────────────────


# The one call site for the challenge's randomness (Constitution Hard Rule 4,
# erratum of 2026-12-08): the platform's cryptographic source, never RngService.
static func new_challenge() -> String:
	return Crypto.new().generate_random_bytes(CHALLENGE_BYTES).hex_encode()


static func proof_hash(challenge: String) -> String:
	return sha256(challenge.to_utf8_buffer()).hex_encode()


# The exact string a node signs. `endpoint` is the base URL the client called,
# in canonical form, so a proof fetched elsewhere cannot be replayed here.
static func proof_frame(codename: String, endpoint: String, fingerprint: String, challenge: String, timestamp: int) -> String:
	return "|".join(PackedStringArray([
		PROOF_FRAME_PREFIX, codename, endpoint, fingerprint, proof_hash(challenge), str(timestamp),
	]))


# Parses JSON text without writing to the log. JSON.parse_string() prints an
# engine ERROR on bad input, and a hostile node must not be able to fill the
# log by serving garbage. Reflection-free (Hard Rule 1). Null on failure.
static func parse_json(text: String) -> Variant:
	var json := JSON.new()
	if json.parse(text) != OK:
		return null
	return json.data


# ─── Internals ───────────────────────────────────────────────────────────────


static func _is_ascii(s: String) -> bool:
	for i in s.length():
		if s.unicode_at(i) > 127:
			return false
	return true
