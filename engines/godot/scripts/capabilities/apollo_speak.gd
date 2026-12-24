class_name ApolloSpeakCapability
extends Capability


# "Apollo: Speak" (I-0457): Apollo speaks a line on the Cluster this session
# uses, with the sign-in token, and the harness plays it. ApolloClient logs
# omens.apollo.speak; this capability adds no event, and never shows or logs
# the text.
#
# PASS    Apollo answered with audio, and it played
# FAIL    not signed in, no Cluster that counts, or Apollo refused or could
#         not be reached (Ares' 401/503 included)


func id() -> StringName:
	return &"pantheon.apollo.speak"


func display_name() -> String:
	return "Apollo: Speak"


func category() -> StringName:
	return &"pantheon"


func description() -> String:
	return "Apollo speaks a line on the chosen Cluster (POST /v1/apollo/speak, the sign-in token) and the harness plays it."


func requires_network() -> bool:
	return true


func dependencies() -> Array[StringName]:
	return [&"grid.cluster.select"]


func parameter_schema() -> Array[Dictionary]:
	return [
		{"name": &"text", "type": TYPE_STRING, "default": "Hello from Omens.", "required": true,
			"hint": "What Apollo says. Sent to Apollo only; never written to the log."},
		{"name": &"format", "type": TYPE_STRING, "choices": ApolloClient.FORMATS, "default": "mp3", "required": true,
			"hint": "Audio format asked for; the answer's Content-Type decides how it plays"},
	]


func run_async(params: Dictionary, context) -> void:
	if not AuthSession.signed_in():
		context.done(CapabilityResult.fail("not signed in: run Sign in by E-mail first"))
		return
	var endpoint := Clusters.call_endpoint()
	if endpoint == "":
		context.done(CapabilityResult.fail("no Cluster that counts: run Cluster first"))
		return
	var client := ApolloClient.new(AuthSession.network().post_binary, AuthSession.token_provider(),
		AuthSession.request_id_provider())
	var r: Dictionary = await client.speak(endpoint, str(params.get(&"text", "")), str(params.get(&"format", "mp3")))
	var data := {"outcome": r.outcome, "status": r.status, "bytes": r.audio.size(), "content_type": r.content_type,
		"provider": r.provider, "model": r.model, "voice": r.voice, "turn_id": r.turn_id}
	if r.outcome != "spoken":
		context.done(CapabilityResult.fail("%s: %s" % [r.outcome, r.reason], data))
		return
	var played := _play(r.audio, str(r.content_type))
	data["played"] = played
	if played:
		context.done(CapabilityResult.pass_(data))
	else:
		context.done(CapabilityResult.fail("audio came back but could not be played (%s)" % r.content_type, data))


# Plays the bytes once on a player that frees itself when done.
static func _play(bytes: PackedByteArray, content_type: String) -> bool:
	var stream: AudioStream = null
	if content_type.contains("mpeg") or content_type.contains("mp3"):
		var mp3 := AudioStreamMP3.new()
		mp3.data = bytes
		stream = mp3
	elif content_type.contains("wav"):
		stream = AudioStreamWAV.load_from_buffer(bytes)
	if stream == null:
		return false
	var tree := Engine.get_main_loop() as SceneTree
	if tree == null:
		return false
	var player := AudioStreamPlayer.new()
	player.stream = stream
	tree.root.add_child(player)
	player.finished.connect(player.queue_free)
	player.play()
	return true
