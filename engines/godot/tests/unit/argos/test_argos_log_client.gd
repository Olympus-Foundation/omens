extends GdUnitTestSuite


# ArgosLogClient against a fake network: the log contract of I-0439.


const CLUSTER := "https://beta.olympus-gpt.ai"
const URL := CLUSTER + "/v1/argos/api/log"

var _sent: Array
var _answer: Dictionary
var _tok: String


func before_test() -> void:
	_sent = []
	_tok = "eyJ.sign-in.token"
	_answer = _ok(200, {"ok": true})


func _post(url: String, headers: Dictionary, body: Variant) -> Dictionary:
	_sent.append({"url": url, "headers": headers, "body": body})
	return _answer


func _token() -> String:
	return _tok


func _request_id() -> String:
	return "0123456789abcdef"


func _client() -> ArgosLogClient:
	return ArgosLogClient.new(_post, _token, _request_id)


func _ok(status: int, value: Variant) -> Dictionary:
	return {"ok": true, "status": status, "body": JSON.stringify(value).to_utf8_buffer(), "headers": {}, "cause": ""}


func _one() -> Dictionary:
	return ArgosLogClient.entry("WARN", "omens.grid.clusters.list", {"outcome": "refused", "status": 403}, "2026-12-24T05:03:50Z")


func test_an_entry_follows_the_contract_and_names_no_user_cluster_or_node() -> void:
	var e := _one()
	assert_array(e.keys()).contains_exactly_in_any_order(["ts", "level", "god", "msg", "meta"])
	assert_str(str(e.god)).is_equal("omens")
	assert_str(str(e.level)).is_equal("WARN")
	assert_str(str(e.msg)).is_equal("omens.grid.clusters.list")
	assert_int(int(e.meta.status)).is_equal(403)
	assert_str(str(ArgosLogClient.entry("NOTICE", "x", {}, "t").level)).is_equal("INFO")
	assert_bool(ArgosLogClient.entry("INFO", "x", {}, "t").has("meta")).is_false()


func test_it_posts_to_the_cluster_with_the_sign_in_token_in_x_user_identity() -> void:
	var r: Dictionary = await _client().send(CLUSTER + "/", _one())
	assert_str(str(r.outcome)).is_equal("sent")
	assert_int(_sent.size()).is_equal(1)
	assert_str(_sent[0].url).is_equal(URL)
	assert_str(_sent[0].headers["x-user-identity"]).is_equal("eyJ.sign-in.token")
	assert_bool(_sent[0].headers.has("Authorization")).is_false()
	assert_str(str(_sent[0].body.god)).is_equal("omens")


func test_a_batch_goes_as_one_array_with_the_same_headers() -> void:
	var r: Dictionary = await _client().send_many(CLUSTER, [_one(), _one(), _one()])
	assert_str(str(r.outcome)).is_equal("sent")
	assert_int(_sent.size()).is_equal(1)
	assert_bool(_sent[0].body is Array).is_true()
	assert_int(_sent[0].body.size()).is_equal(3)
	assert_str(str(_sent[0].body[2].god)).is_equal("omens")
	assert_str(_sent[0].headers["x-user-identity"]).is_equal("eyJ.sign-in.token")
	assert_str(_sent[0].headers["x-developer-key"]).is_equal("omens-godot")


func test_fit_keeps_a_write_within_100_entries_and_the_byte_cap() -> void:
	var many: Array = []
	for i in 150:
		many.append(_one())
	assert_int(ArgosLogClient.fit(many)).is_equal(100)
	assert_int(ArgosLogClient.fit([])).is_equal(0)
	var size := JSON.stringify(_one()).to_utf8_buffer().size()
	# [a] fits in size + 2 bytes; [a,b] needs 2 * size + 3.
	assert_int(ArgosLogClient.fit(many, 100, size + 2)).is_equal(1)
	assert_int(ArgosLogClient.fit(many, 100, 2 * size + 2)).is_equal(1)
	assert_int(ArgosLogClient.fit(many, 100, 2 * size + 3)).is_equal(2)
	var huge := ArgosLogClient.entry("INFO", "x", {"blob": "a".repeat(300000)}, "t")
	assert_int(ArgosLogClient.fit([huge, _one()])).is_equal(0)


func test_nothing_is_sent_to_a_cluster_that_is_not_https_on_443() -> void:
	for endpoint in ["http://beta.olympus-gpt.ai", "https://beta.olympus-gpt.ai:8443", ""]:
		var r: Dictionary = await _client().send(endpoint, _one())
		assert_str(str(r.outcome)).is_equal("no-cluster")
	assert_int(_sent.size()).is_equal(0)


func test_nothing_is_sent_without_a_session() -> void:
	_tok = ""
	var r: Dictionary = await _client().send(CLUSTER, _one())
	assert_str(str(r.outcome)).is_equal("signed-out")
	assert_int(_sent.size()).is_equal(0)


func test_a_refusal_and_no_answer_are_told_apart() -> void:
	_answer = _ok(403, {"error": "origin not allowed"})
	var refused: Dictionary = await _client().send(CLUSTER, _one())
	assert_str(str(refused.outcome)).is_equal("refused")
	assert_int(int(refused.status)).is_equal(403)
	_answer = {"ok": false, "status": 0, "body": PackedByteArray(), "headers": {}, "cause": "dns"}
	var gone: Dictionary = await _client().send(CLUSTER, _one())
	assert_str(str(gone.outcome)).is_equal("unreachable")
	assert_str(str(gone.reason)).is_equal("dns")
