extends GdUnitTestSuite


# DelphiFeedbackClient against a fake network: grid ApiRouteDelphi's submit.


const BASE := "https://node.example/services/apexrest/v1"
const URL := BASE + "/app/delphi/olympus-omens/submit"

var _sent: Array
var _answer: Dictionary
var _tok: String


func before_test() -> void:
	_sent = []
	_tok = "eyJ.sign-in.token"
	_answer = _ok(200, {"statusCode": 200, "result": {"neuronId": "a0N000000000001", "attachmentBytes": 10}})


func _post(url: String, headers: Dictionary, body: Dictionary) -> Dictionary:
	_sent.append({"url": url, "headers": headers, "body": body})
	return _answer


func _token() -> String:
	return _tok


func _request_id() -> String:
	return "0123456789abcdef"


func _client() -> DelphiFeedbackClient:
	return DelphiFeedbackClient.new(_post, _token, _request_id)


func _ok(status: int, value: Variant) -> Dictionary:
	return {"ok": true, "status": status, "body": JSON.stringify(value).to_utf8_buffer(), "headers": {}, "cause": ""}


func test_it_submits_to_the_nodes_delphi_with_the_app_key_and_the_token() -> void:
	var r: Dictionary = await _client().submit(BASE, "the map is slow", "Medium", "INFO omens.boot\n", "abc1234", "macOS")
	assert_str(str(r.outcome)).is_equal("submitted")
	assert_str(str(r.thread_id)).is_equal("a0N000000000001")
	assert_str(_sent[0].url).is_equal(URL)
	assert_str(_sent[0].headers["x-user-identity"]).is_equal("eyJ.sign-in.token")
	var body: Dictionary = _sent[0].body
	assert_str(str(body.body)).is_equal("the map is slow")
	assert_str(str(body.severity)).is_equal("Medium")
	assert_str(str(body.source)).is_equal("Feedback")
	assert_str(str(body.sessionLog.fileName)).starts_with("omens-session-")
	assert_str(Marshalls.base64_to_raw(str(body.sessionLog.contentBase64)).get_string_from_utf8()).is_equal("INFO omens.boot\n")


func test_the_log_is_scrubbed_of_tokens_keys_and_bearer_values() -> void:
	# Built from parts, so the secret scan never sees a key marker in source.
	var marker := "PRIVATE" + " KEY"
	var dirty := "a " + "eyJ" + "hbGciOi.eyJzdWIiOi.c2lnbmF0dXJl b\nAuthorization: Bearer abc.def-ghi\n" \
		+ "-----BEGIN %s-----\nMIIE\n-----END %s-----\nend" % [marker, marker]
	var clean := DelphiFeedbackClient.scrub(dirty)
	assert_str(clean).not_contains("eyJhbGciOi")
	assert_str(clean).not_contains("abc.def-ghi")
	assert_str(clean).not_contains("MIIE")
	assert_str(clean).contains("Bearer ***")
	assert_str(clean).ends_with("end")


func test_no_log_and_an_unknown_severity_leave_those_fields_out() -> void:
	var body := DelphiFeedbackClient.body("hello", "Urgent", "", "v", "d", "2026-12-24T05:00:00Z")
	assert_bool(body.has("sessionLog")).is_false()
	assert_bool(body.has("severity")).is_false()


func test_nothing_is_sent_empty_or_without_a_session() -> void:
	var empty: Dictionary = await _client().submit(BASE, "  ", "", "", "v", "d")
	assert_str(str(empty.outcome)).is_equal("empty")
	var no_node: Dictionary = await _client().submit("", "hi", "", "", "v", "d")
	assert_str(str(no_node.outcome)).is_equal("signed-out")
	_tok = ""
	var no_token: Dictionary = await _client().submit(BASE, "hi", "", "", "v", "d")
	assert_str(str(no_token.outcome)).is_equal("signed-out")
	assert_int(_sent.size()).is_equal(0)


func test_a_refusal_is_reported_with_its_status() -> void:
	_answer = _ok(400, {"statusCode": 400, "error": "body or attachments required"})
	var r: Dictionary = await _client().submit(BASE, "hi", "", "", "v", "d")
	assert_str(str(r.outcome)).is_equal("refused")
	assert_int(int(r.status)).is_equal(400)
