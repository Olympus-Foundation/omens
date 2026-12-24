extends GdUnitTestSuite


# ApolloClient against a fake network: apollo's call description of 05:19.


const CLUSTER := "https://beta.olympus-gpt.ai"

var _sent: Array
var _answer: Dictionary
var _tok: String


func before_test() -> void:
	_sent = []
	_tok = "eyJ.sign-in.token"
	_answer = {"ok": true, "status": 200, "body": PackedByteArray([0x49, 0x44, 0x33, 1, 2, 3]),
		"headers": {"content-type": "audio/mpeg", "x-apollo-provider": "openai", "x-apollo-voice": "alloy"}, "cause": ""}


func _post(url: String, headers: Dictionary, body: Dictionary, timeout: float) -> Dictionary:
	_sent.append({"url": url, "headers": headers, "body": body, "timeout": timeout})
	return _answer


func _token() -> String:
	return _tok


func _request_id() -> String:
	return "0123456789abcdef"


func _client() -> ApolloClient:
	return ApolloClient.new(_post, _token, _request_id)


func test_it_posts_the_text_to_apollo_with_the_sign_in_token_and_keeps_the_bytes() -> void:
	var r: Dictionary = await _client().speak(CLUSTER, "Hello from Omens.", "mp3")
	assert_str(str(r.outcome)).is_equal("spoken")
	assert_str(_sent[0].url).is_equal(CLUSTER + "/v1/apollo/speak")
	assert_str(_sent[0].headers["x-user-identity"]).is_equal("eyJ.sign-in.token")
	assert_bool(_sent[0].headers.has("Authorization")).is_false()
	assert_str(str(_sent[0].body.text)).is_equal("Hello from Omens.")
	assert_str(str(_sent[0].body.format)).is_equal("mp3")
	assert_int(r.audio.size()).is_equal(6)
	assert_str(str(r.content_type)).is_equal("audio/mpeg")
	assert_str(str(r.provider)).is_equal("openai")


func test_nothing_is_sent_empty_without_a_cluster_or_without_a_session() -> void:
	assert_str(str((await _client().speak(CLUSTER, "  ")).outcome)).is_equal("empty")
	assert_str(str((await _client().speak("http://beta.olympus-gpt.ai", "hi")).outcome)).is_equal("no-cluster")
	_tok = ""
	assert_str(str((await _client().speak(CLUSTER, "hi")).outcome)).is_equal("signed-out")
	assert_int(_sent.size()).is_equal(0)


func test_a_json_error_or_a_non_audio_answer_is_a_refusal() -> void:
	_answer = {"ok": true, "status": 503, "body": JSON.stringify({"error": "cluster not operational"}).to_utf8_buffer(),
		"headers": {"content-type": "application/json"}, "cause": ""}
	var r: Dictionary = await _client().speak(CLUSTER, "hi")
	assert_str(str(r.outcome)).is_equal("refused")
	assert_int(int(r.status)).is_equal(503)
	assert_str(str(r.reason)).is_equal("cluster not operational")
	_answer = {"ok": true, "status": 200, "body": "{}".to_utf8_buffer(), "headers": {"content-type": "application/json"}, "cause": ""}
	assert_str(str((await _client().speak(CLUSTER, "hi")).outcome)).is_equal("refused")


func test_no_answer_is_unreachable() -> void:
	_answer = {"ok": false, "status": 0, "body": PackedByteArray(), "headers": {}, "cause": "timeout"}
	var r: Dictionary = await _client().speak(CLUSTER, "hi")
	assert_str(str(r.outcome)).is_equal("unreachable")
	assert_str(str(r.reason)).is_equal("timeout")
