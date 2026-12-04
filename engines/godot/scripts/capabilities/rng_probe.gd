class_name RngProbeCapability
extends Capability


# Pulls N integers from a named RNG stream via RngService (Hard Rule 4 compliance).
# Same stream_name within one session is deterministic — press Run twice with the
# same stream_name and the second batch continues the sequence. Change stream_name
# to get a fresh independent sequence. Replay the exact session by capturing
# session_seed from omens.rng.service.ready and calling Rng.set_session_seed().


func id() -> StringName:
	return &"rng.probe"


func display_name() -> String:
	return "RNG probe (named streams)"


func category() -> StringName:
	return &"rng"


func description() -> String:
	return "Pulls N integers from a named RNG stream. Proves RngService is reachable from a capability, and that named streams are independent + deterministic within a session."


func parameter_schema() -> Array[Dictionary]:
	return [
		{
			"name": &"sample_count",
			"type": TYPE_INT,
			"default": 5,
			"required": false,
			"hint": "How many integers to sample (clamped 1..100)",
		},
		{
			"name": &"stream_name",
			"type": TYPE_STRING,
			"default": "probe",
			"required": false,
			"hint": "Which named stream to pull from",
		},
	]


func run_async(params: Dictionary, context) -> void:
	var count: int = int(params.get(&"sample_count", 5))
	var stream_name_str: String = str(params.get(&"stream_name", "probe"))
	count = clampi(count, 1, 100)
	var stream_name := StringName(stream_name_str)

	var rng := Rng.stream(stream_name)
	var samples: Array = []
	for i in range(count):
		samples.append(rng.randi())

	context.log_info(&"rng.probe.samples", {
		"stream": stream_name,
		"count": count,
		"first_sample": samples[0],
	})

	context.done(CapabilityResult.pass_({
		"stream_name": stream_name_str,
		"count": count,
		"samples": samples,
		"session_seed": Rng.get_session_seed(),
	}))
