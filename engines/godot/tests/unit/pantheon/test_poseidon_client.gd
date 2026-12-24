extends GdUnitTestSuite


# PoseidonClient against a fake network: poseidon's call description of 05:22.


const CLUSTER := "https://beta.olympus-gpt.ai"
const BASE := CLUSTER + "/v1/poseidon/mcp"

var _sent: Array
var _answers: Dictionary
var _tok: String


func before_test() -> void:
	_sent = []
	_answers = {}
	_tok = "eyJ.sign-in.token"


func _fake_get(url: String, headers: Dictionary) -> Dictionary:
	_sent.append({"method": "GET", "url": url, "headers": headers})
	return _answers.get(url, {"ok": false, "status": 0, "body": PackedByteArray(), "headers": {}, "cause": "dns"})


func _fake_post(url: String, headers: Dictionary, body: Dictionary) -> Dictionary:
	_sent.append({"method": "POST", "url": url, "headers": headers, "body": body})
	return _answers.get(url, {"ok": false, "status": 0, "body": PackedByteArray(), "headers": {}, "cause": "dns"})


func _token() -> String:
	return _tok


func _request_id() -> String:
	return "0123456789abcdef"


func _client() -> PoseidonClient:
	return PoseidonClient.new(_fake_get, _fake_post, _token, _request_id)


func _ok(status: int, value: Variant) -> Dictionary:
	return {"ok": true, "status": status, "body": JSON.stringify(value).to_utf8_buffer(), "headers": {}, "cause": ""}


func test_it_lists_servers_with_the_sign_in_token() -> void:
	_answers[BASE + "/servers"] = _ok(200, {"servers": [
		{"codename": "weather", "description": "Open-Meteo", "auth": {"type": "none"}},
		{"codename": "Bad Name", "description": "dropped"}]})
	var r: Dictionary = await _client().list_servers(CLUSTER)
	assert_str(str(r.outcome)).is_equal("ok")
	assert_int(r.servers.size()).is_equal(1)
	assert_str(str(r.servers[0].codename)).is_equal("weather")
	assert_str(str(r.servers[0].auth)).is_equal("none")
	assert_str(_sent[0].headers["x-user-identity"]).is_equal("eyJ.sign-in.token")


func test_a_tool_call_is_json_rpc_with_both_accept_types() -> void:
	_answers[BASE + "/weather"] = _ok(200, {"jsonrpc": "2.0", "id": 1,
		"result": {"content": [{"type": "text", "text": "Forecast for Paris"}]}})
	var r: Dictionary = await _client().rpc(CLUSTER, "weather", "tools/call", {"name": "get_forecast", "arguments": {"location": "Paris"}})
	assert_str(str(r.outcome)).is_equal("ok")
	assert_bool(r.is_error).is_false()
	assert_str(PoseidonClient.text_of(r.result)).is_equal("Forecast for Paris")
	var sent: Dictionary = _sent[0]
	assert_str(sent.url).is_equal(BASE + "/weather")
	assert_str(sent.headers["Accept"]).is_equal("application/json, text/event-stream")
	assert_str(str(sent.body.jsonrpc)).is_equal("2.0")
	assert_str(str(sent.body.method)).is_equal("tools/call")
	assert_str(str(sent.body.params.arguments.location)).is_equal("Paris")


func test_a_tools_own_error_is_ok_with_is_error() -> void:
	_answers[BASE + "/weather"] = _ok(200, {"jsonrpc": "2.0", "id": 1, "result": {"isError": true, "content": []}})
	var r: Dictionary = await _client().rpc(CLUSTER, "weather", "tools/call", {"name": "x"})
	assert_str(str(r.outcome)).is_equal("ok")
	assert_bool(r.is_error).is_true()


func test_a_json_rpc_error_is_a_refusal_with_its_message() -> void:
	_answers[BASE + "/nope"] = _ok(404, {"jsonrpc": "2.0", "id": 1, "error": {"code": -32601, "message": "MCP server \"nope\" not in catalog (visible to this identity)."}})
	var r: Dictionary = await _client().rpc(CLUSTER, "nope", "tools/list")
	assert_str(str(r.outcome)).is_equal("refused")
	assert_int(int(r.status)).is_equal(404)
	assert_str(str(r.reason)).contains("not in catalog")


func test_nothing_is_sent_for_a_bad_codename_a_bad_cluster_or_no_session() -> void:
	assert_str(str((await _client().rpc(CLUSTER, "../ares", "tools/list")).outcome)).is_equal("bad-codename")
	assert_str(str((await _client().list_servers("http://beta.olympus-gpt.ai")).outcome)).is_equal("no-cluster")
	_tok = ""
	assert_str(str((await _client().rpc(CLUSTER, "weather", "tools/list")).outcome)).is_equal("signed-out")
	assert_int(_sent.size()).is_equal(0)
