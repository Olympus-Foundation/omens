class_name LogProbeCapability
extends Capability


# Emits one event at each log level with a sensitive-looking props dict so the
# log stream + DevOverlay + file log all demonstrate color-coded levels AND the
# Log autoload's redaction layer in one Run.


func id() -> StringName:
	return &"log.probe"


func display_name() -> String:
	return "Log probe (levels + redaction)"


func category() -> StringName:
	return &"log"


func description() -> String:
	return "Emits one event at each level (DEBUG, INFO, WARN, ERROR), each carrying a value under a sensitive key (token / jwt / api_key / email). Confirm in the log stream that the sensitive values render as *** and the email collapses to ***@domain. If anything leaks, the redaction layer has regressed."


func run_async(_params: Dictionary, context) -> void:
	context.log_debug(&"log.probe.debug", {
		"note": "a quiet thought",
		"api_key": "sk-should-be-masked-abcdef",
	})
	context.log_info(&"log.probe.info", {
		"note": "an ordinary event",
		"email": "reader@example.com",
	})
	context.log_warn(&"log.probe.warn", {
		"note": "proceeds anyway",
		"authorization": "Bearer should-be-masked-xyz",
	})
	context.log_error(&"log.probe.error", {
		"note": "pretend this failed",
		"jwt": "eyJhbGciOiJIUzI1NiJ9.fake.token.must.not.leak",
	})
	context.done(CapabilityResult.pass_({
		"levels_emitted": 4,
		"redaction_verify": "check *** for token/api_key/jwt/authorization, ***@domain for email",
	}))
