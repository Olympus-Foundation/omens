class_name ArgosLogCapability
extends Capability


# "Argos Log" (I-0446 item 1): where this run's log goes, and a way to prove
# it gets there. Shows the Cluster entries go to, the threshold and the counts
# (ArgosLogs), sets the threshold, and can send one test entry by the contract
# of I-0439 and report the Cluster's answer. Sending is silent in the log by
# rule; the result pane is where it shows.
#
# PASS    the test entry was taken (2xx), or the last send was
# PARTIAL forwarding has a Cluster but nothing has been sent yet
# FAIL    no session, no Cluster that counts, or the Cluster refused or could
#         not be reached


const STATUS := "Show status"
const TEST := "Send a test entry"
const LEVELS: Array[String] = ["INFO", "WARN", "ERROR", "DEBUG", "OFF"]


func id() -> StringName:
	return &"argos.log"


func display_name() -> String:
	return "Argos Log"


func category() -> StringName:
	return &"pantheon"


func description() -> String:
	return "Send this run's log to Argos on the chosen Cluster (POST /v1/argos/api/log, the sign-in token). Shows where it goes and what was sent; can send one test entry."


func requires_network() -> bool:
	return true


func dependencies() -> Array[StringName]:
	return [&"grid.cluster.select"]


func parameter_schema() -> Array[Dictionary]:
	var current := str(ArgosLogs.status().min_level)
	return [
		{"name": &"action", "type": TYPE_STRING, "choices": [STATUS, TEST], "default": STATUS, "required": true,
			"hint": "Show status, or send one INFO test entry now"},
		{"name": &"min_level", "type": TYPE_STRING, "choices": LEVELS, "default": current, "required": true,
			"hint": "The lowest level forwarded from now on; OFF stops forwarding. Resets at launch."},
	]


func run_async(params: Dictionary, context) -> void:
	ArgosLogs.set_min_level(_level(str(params.get(&"min_level", "INFO"))))
	if not AuthSession.signed_in():
		context.done(CapabilityResult.fail("not signed in: run Sign in by E-mail first", ArgosLogs.status()))
		return
	if ArgosLogs.target() == "":
		var why := str(Clusters.current().why)
		context.done(CapabilityResult.fail("no Cluster that counts: run Cluster first" + (" (%s)" % why if why != "" else ""), ArgosLogs.status()))
		return
	if str(params.get(&"action", STATUS)) == TEST:
		var one := ArgosLogClient.entry("INFO", "omens.argos.test", {"build": BuildInfo.sha_short, "surface": EmailSignIn.url_key_for_this_surface()}, ArgosLogClient.now_iso())
		var r: Dictionary = await ArgosLogs.send_now(one)
		var data := ArgosLogs.status()
		if r.outcome == "sent":
			context.done(CapabilityResult.pass_(data))
		else:
			context.done(CapabilityResult.fail("%s: %s" % [r.outcome, r.reason if r.reason != "" else "status %d" % r.status], data))
		return
	var st := ArgosLogs.status()
	if str(st.last_outcome) == "sent":
		context.done(CapabilityResult.pass_(st))
	elif str(st.last_outcome) == "":
		context.done(CapabilityResult.partial(st, "nothing sent yet: send a test entry"))
	else:
		context.done(CapabilityResult.fail("last send %s (status %d)" % [st.last_outcome, st.last_status], st))


static func _level(name: String) -> int:
	match name:
		"DEBUG": return LogService.Level.DEBUG
		"WARN": return LogService.Level.WARN
		"ERROR": return LogService.Level.ERROR
		"OFF": return ArgosLogsService.OFF
	return LogService.Level.INFO
