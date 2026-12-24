extends GdUnitTestSuite


# AthenaClient against a fake network: athena's call description of 05:40.


const CLUSTER := "https://beta.olympus-gpt.ai"
const CONVERSATION := "3f2b8c1e-9a4d-4e6f-8b21-0c5d7e9f1a23"

var _sent: Array
var _answer: Dictionary
var _tok: String


static func _stream(frames: Array) -> String:
	var parts := PackedStringArray()
	for f in frames:
		parts.append(f)
	return "\n\n".join(parts) + "\n\n"


func before_test() -> void:
	_sent = []
	_tok = "eyJ.sign-in.token"
	var body := _stream([
		"event: metadata\ndata: {\"requestId\":\"r-1\",\"conversationId\":\"%s\"}" % CONVERSATION,
		":keepalive",
		"event: message\ndata: {\"type\":\"token\",\"content\":\"Hello\"}",
		"event: message\ndata: {\"type\":\"token\",\"content\":\", Omens.\"}",
		"event: provenance\ndata: {\"chatProvider\":\"openai\",\"chatModel\":\"gpt-4o\",\"tokensIn\":12,\"tokensOut\":3}",
		"event: message\ndata: [DONE]",
	])
	_answer = {"ok": true, "status": 200, "body": body.to_utf8_buffer(),
		"headers": {"content-type": "text/event-stream; charset=utf-8", "x-agent-name": "Athena", "x-agent-provider": "openai"},
		"cause": ""}


func _post(url: String, headers: Dictionary, body: Dictionary, timeout: float) -> Dictionary:
	_sent.append({"url": url, "headers": headers, "body": body, "timeout": timeout})
	return _answer


func _token() -> String:
	return _tok


func _request_id() -> String:
	return "0123456789abcdef"


func _client() -> AthenaClient:
	return AthenaClient.new(_post, _token, _request_id)


func test_it_posts_the_prompt_with_the_sign_in_token_and_joins_the_tokens() -> void:
	var r: Dictionary = await _client().chat(CLUSTER, "Say hello.")
	assert_str(str(r.outcome)).is_equal("answered")
	assert_str(_sent[0].url).is_equal(CLUSTER + "/v1/athena/chat")
	assert_str(_sent[0].headers["x-user-identity"]).is_equal("eyJ.sign-in.token")
	assert_bool(_sent[0].headers.has("Authorization")).is_false()
	assert_str(str(_sent[0].body.prompt)).is_equal("Say hello.")
	assert_bool(_sent[0].body.saveConversation).is_false()
	assert_bool(_sent[0].body.has("agentId")).is_false()
	assert_str(str(r.text)).is_equal("Hello, Omens.")
	assert_str(str(r.conversation_id)).is_equal(CONVERSATION)
	assert_str(str(r.provider)).is_equal("openai")
	assert_str(str(r.model)).is_equal("gpt-4o")
	assert_int(int(r.tokens_out)).is_equal(3)
	assert_bool(r.done).is_true()


func test_only_a_plain_brain_name_and_a_uuid_conversation_are_sent() -> void:
	await _client().chat(CLUSTER, "hi", "claude", CONVERSATION)
	assert_str(str(_sent[0].body.agentId)).is_equal("claude")
	assert_str(str(_sent[0].body.conversationId)).is_equal(CONVERSATION)
	await _client().chat(CLUSTER, "hi", "../x", "not-a-uuid")
	assert_bool(_sent[1].body.has("agentId")).is_false()
	assert_bool(_sent[1].body.has("conversationId")).is_false()


func test_a_lens_id_of_18_or_15_characters_continues_a_thread() -> void:
	assert_bool(AthenaClient.valid_conversation_id("a0B5g00000AbCdEFGH")).is_true()
	assert_bool(AthenaClient.valid_conversation_id("a0B5g00000AbCdE")).is_true()
	assert_bool(AthenaClient.valid_conversation_id("a0B5g00000AbCdEF")).is_false()
	assert_bool(AthenaClient.valid_conversation_id("a0B5g00000AbCd/../x")).is_false()
	await _client().chat(CLUSTER, "hi", "", "a0B5g00000AbCdEFGH")
	assert_str(str(_sent[0].body.conversationId)).is_equal("a0B5g00000AbCdEFGH")


func test_nothing_is_sent_empty_without_a_cluster_or_without_a_session() -> void:
	assert_str(str((await _client().chat(CLUSTER, "  ")).outcome)).is_equal("empty")
	assert_str(str((await _client().chat("http://beta.olympus-gpt.ai", "hi")).outcome)).is_equal("no-cluster")
	_tok = ""
	assert_str(str((await _client().chat(CLUSTER, "hi")).outcome)).is_equal("signed-out")
	assert_int(_sent.size()).is_equal(0)


func test_an_error_frame_fails_with_its_code_and_a_json_answer_is_a_refusal() -> void:
	_answer.body = _stream([
		"event: metadata\ndata: {\"requestId\":\"r-2\"}",
		"event: message\ndata: {\"type\":\"error\",\"code\":\"rate_limited\",\"content\":\"slow down\"}",
		"event: message\ndata: [DONE]",
	]).to_utf8_buffer()
	var failed: Dictionary = await _client().chat(CLUSTER, "hi")
	assert_str(str(failed.outcome)).is_equal("failed")
	assert_str(str(failed.reason)).is_equal("rate_limited")
	_answer = {"ok": true, "status": 503, "body": JSON.stringify({"error": "cluster not operational"}).to_utf8_buffer(),
		"headers": {"content-type": "application/json"}, "cause": ""}
	var refused: Dictionary = await _client().chat(CLUSTER, "hi")
	assert_str(str(refused.outcome)).is_equal("refused")
	assert_str(str(refused.reason)).is_equal("cluster not operational")


func test_frames_drop_comments_and_join_data_lines() -> void:
	var got := AthenaClient.frames(":keepalive\r\n\r\nevent: warning\r\ndata: a\r\ndata: b\r\n\r\ndata: c\n\n")
	assert_int(got.size()).is_equal(2)
	assert_str(str(got[0].event)).is_equal("warning")
	assert_str(str(got[0].data)).is_equal("a\nb")
	assert_str(str(got[1].event)).is_equal("message")
	assert_str(str(got[1].data)).is_equal("c")
