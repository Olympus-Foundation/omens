extends GdUnitTestSuite


# EmailSignIn against a fake network: the shapes the node answers with, as the
# Guardians of Olympus web client reads them (iris).


const ROUTE := "https://node.example/services/apexrest/v1/app/auth/guardians"

# Per test: url → answer, and every call sent.
var _answers: Dictionary
var _sent: Array


func before_test() -> void:
	_answers = {}
	_sent = []


func _send(url: String, headers: Dictionary, body: Dictionary) -> Dictionary:
	_sent.append({"url": url, "headers": headers, "body": body})
	if _answers.has(url):
		return _answers[url]
	return {"ok": false, "status": 0, "body": PackedByteArray(), "headers": {}, "cause": "dns"}


func _request_id() -> String:
	return "0123456789abcdef"


func _client() -> EmailSignIn:
	return EmailSignIn.new(_send, _request_id)


func _ok(status: int, value: Variant, headers: Dictionary = {}) -> Dictionary:
	return {"ok": true, "status": status, "body": JSON.stringify(value).to_utf8_buffer(), "headers": headers, "cause": ""}


# A JWT whose payload is claims; the signature is not read here.
func _jwt(claims: Dictionary) -> String:
	var payload := Marshalls.utf8_to_base64(JSON.stringify(claims)).replace("+", "-").replace("/", "_").replace("=", "")
	return "eyJhbGciOiJSUzI1NiJ9." + payload + ".c2ln"


# ─── Request ─────────────────────────────────────────────────────────────────


func test_an_approved_address_gets_a_code() -> void:
	_answers[ROUTE + "/email/link/request"] = _ok(201, {"statusCode": 201, "result": {"success": true, "requestId": "req-1", "expiresIn": 600}})
	var r: Dictionary = await _client().request_code(ROUTE, "reader@example.com")
	assert_str(r.outcome).is_equal("code-sent")
	assert_str(r.request_id).is_equal("req-1")
	assert_int(r.expires_in).is_equal(600)
	assert_dict(_sent[0].body).is_equal({"email": "reader@example.com"})
	assert_str(_sent[0].headers["X-Request-ID"]).is_equal("0123456789abcdef")


func test_a_waitlisted_address_gets_no_code() -> void:
	_answers[ROUTE + "/email/link/request"] = _ok(201, {"statusCode": 201, "result": {"success": true, "expiresIn": 0}})
	var r: Dictionary = await _client().request_code(ROUTE, "reader@example.com")
	assert_str(r.outcome).is_equal("waitlisted")
	assert_str(r.get("request_id", "")).is_empty()


func test_a_refusal_inside_a_200_is_a_refusal() -> void:
	_answers[ROUTE + "/email/link/request"] = _ok(200, {"statusCode": 429, "error": "too many requests"})
	var r: Dictionary = await _client().request_code(ROUTE, "reader@example.com")
	assert_str(r.outcome).is_equal("refused")
	assert_int(r.status).is_equal(429)
	assert_str(r.reason).is_equal("too many requests")


func test_a_node_that_does_not_answer_is_unreachable() -> void:
	var r: Dictionary = await _client().request_code(ROUTE, "reader@example.com")
	assert_str(r.outcome).is_equal("unreachable")
	assert_str(r.reason).is_equal("dns")


# ─── Verify ──────────────────────────────────────────────────────────────────


func test_a_right_code_signs_in_with_tokens_from_the_headers() -> void:
	var access := _jwt({"sub": "id-1", "exp": 1900000000})
	_answers[ROUTE + "/email/link/verify"] = _ok(201, {"statusCode": 201, "result": {"user": {"accountStatus": "Active"}}},
		{"x-og-access-token": access, "x-og-refresh-token": "refresh-1"})
	var r: Dictionary = await _client().verify_code(ROUTE, "req-1", " ABCD1234 ")
	assert_str(r.outcome).is_equal("signed-in")
	assert_str(r.access_token).is_equal(access)
	assert_str(r.refresh_token).is_equal("refresh-1")
	assert_int(r.expires_at).is_equal(1900000000)
	assert_str(r.account_status).is_equal("Active")
	assert_dict(_sent[0].body).is_equal({"code": "ABCD1234", "requestId": "req-1"})
	assert_str(_sent[0].headers["X-Request-ID"]).is_equal("req-1")
	assert_str(_sent[0].headers["x-token-delivery"]).is_equal("header")


func test_tokens_fall_back_to_the_body() -> void:
	var access := _jwt({"exp": 1900000000})
	_answers[ROUTE + "/email/link/verify"] = _ok(201, {"result": {"accessToken": access, "refreshToken": "refresh-2", "accountStatus": "Approved"}})
	var r: Dictionary = await _client().verify_code(ROUTE, "req-1", "ABCD1234")
	assert_str(r.outcome).is_equal("signed-in")
	assert_str(r.refresh_token).is_equal("refresh-2")
	assert_str(r.account_status).is_equal("Approved")


func test_a_wrong_code_is_refused() -> void:
	_answers[ROUTE + "/email/link/verify"] = _ok(401, {"statusCode": 401, "error": "invalid code"})
	var r: Dictionary = await _client().verify_code(ROUTE, "req-1", "WRONG")
	assert_str(r.outcome).is_equal("refused")
	assert_str(r.access_token).is_empty()


func test_an_answer_with_no_token_is_refused() -> void:
	_answers[ROUTE + "/email/link/verify"] = _ok(201, {"result": {"user": {}}})
	var r: Dictionary = await _client().verify_code(ROUTE, "req-1", "ABCD1234")
	assert_str(r.outcome).is_equal("refused")
	assert_str(r.reason).is_equal("no-token")


# ─── Refresh and routes ──────────────────────────────────────────────────────


func test_refresh_returns_a_fresh_pair() -> void:
	var access := _jwt({"exp": 1900000600})
	_answers[ROUTE + "/token/session/refresh"] = _ok(200, {"result": {}}, {"x-og-access-token": access, "x-og-refresh-token": "refresh-3"})
	var r: Dictionary = await _client().refresh(ROUTE, "refresh-2")
	assert_str(r.outcome).is_equal("signed-in")
	assert_int(r.expires_at).is_equal(1900000600)
	assert_dict(_sent[0].body).is_equal({"refreshToken": "refresh-2"})


func test_the_route_joins_endpoint_auth_path_and_url_key() -> void:
	assert_str(EmailSignIn.route("https://node.example/iris", "/services/apexrest/v1/app/auth", "guardians")) \
		.is_equal("https://node.example/iris/services/apexrest/v1/app/auth/guardians")


func test_a_malformed_jwt_has_no_claims() -> void:
	assert_dict(EmailSignIn.jwt_claims("not-a-jwt")).is_empty()


func test_logout_revokes_with_the_access_token_in_x_user_identity() -> void:
	var url := "https://node.example/services/apexrest/v1/auth/logout"
	_answers[url] = _ok(201, {"statusCode": 201, "result": {"success": true}})
	var outcome: String = await _client().logout(url, "access-1", "refresh-1")
	assert_str(outcome).is_equal("signed-out")
	assert_str(_sent[0].headers["x-user-identity"]).is_equal("access-1")
	assert_dict(_sent[0].body).is_equal({"refreshToken": "refresh-1"})


func test_the_logout_route_keeps_the_nodes_namespace() -> void:
	assert_str(EmailSignIn.logout_url("https://n.example", "/services/apexrest/v1/app/auth")) 		.is_equal("https://n.example/services/apexrest/v1/auth/logout")
	assert_str(EmailSignIn.logout_url("https://n.example", "/services/apexrest/ns_1/v1/app/auth")) 		.is_equal("https://n.example/services/apexrest/ns_1/v1/auth/logout")
	assert_str(EmailSignIn.logout_url("https://n.example", "/somewhere/else")).is_empty()


func test_the_api_base_is_the_root_the_sign_in_route_hangs_from() -> void:
	assert_str(EmailSignIn.api_base("https://n.example", "/services/apexrest/v1/app/auth")).is_equal("https://n.example/services/apexrest/v1")
	assert_str(EmailSignIn.api_base("https://n.example", "/services/apexrest/ns_1/v1/app/auth")).is_equal("https://n.example/services/apexrest/ns_1/v1")
	assert_str(EmailSignIn.api_base("https://n.example", "/somewhere/else")).is_empty()


func test_a_refresh_that_cannot_reach_the_node_is_unreachable_not_refused() -> void:
	var r: Dictionary = await _client().refresh(ROUTE, "refresh-2")
	assert_str(r.outcome).is_equal("unreachable")
