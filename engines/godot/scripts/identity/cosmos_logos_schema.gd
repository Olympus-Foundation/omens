class_name CosmosLogosSchema
extends RefCounted


# A hand-written validator for the cosmos-logos schema (1.2.0 and later 1.x).
#
# It interprets the schema file itself, so it cannot drift from grid's schema:
# ship the schema, not a copy of its rules. Only the keywords the schema
# promises to use are understood: type, required, properties,
# additionalProperties, items, enum, const, pattern, minItems, minimum, oneOf
# and local $ref. Any other keyword is an error in the schema, not a pass.
#
# Client mode (strict = false) ignores a field it does not know (R-117): an
# `additionalProperties: false` is not enforced. Grid's own CI is the strict
# reader of what grid writes.
#
# Two JSON details are handled explicitly:
#   - Godot parses every JSON number as a float, so "integer" means a float
#     with an integral value.
#   - Godot's RegEx (PCRE2) lets `$` match before a final newline, where JSON
#     Schema (ECMA-262) does not; a trailing `$` is compiled as `\z`.


const _KNOWN_KEYWORDS: Array[String] = [
	"$schema", "$id", "$defs", "title", "description",
	"type", "required", "properties", "additionalProperties", "items",
	"enum", "const", "pattern", "minItems", "minimum", "oneOf", "$ref",
]

static var _regex_cache: Dictionary = {}  # pattern String → RegEx (null when it does not compile)


# Returns the list of errors; an empty list means `document` is valid.
static func validate(document: Variant, schema: Dictionary, strict: bool = false) -> PackedStringArray:
	var errors := PackedStringArray()
	_check(document, schema, schema, "$", strict, errors)
	return errors


static func is_valid(document: Variant, schema: Dictionary, strict: bool = false) -> bool:
	return validate(document, schema, strict).is_empty()


# ─── Interpreter ─────────────────────────────────────────────────────────────


static func _check(value: Variant, sub: Dictionary, root: Dictionary, path: String, strict: bool, errors: PackedStringArray) -> void:
	for keyword in sub:
		if not _KNOWN_KEYWORDS.has(keyword):
			errors.append("%s: schema uses unsupported keyword '%s'" % [path, keyword])
			return

	if sub.has("$ref"):
		var target := _resolve(String(sub["$ref"]), root)
		if target.is_empty():
			errors.append("%s: unresolvable $ref %s" % [path, sub["$ref"]])
			return
		_check(value, target, root, path, strict, errors)

	if sub.has("oneOf"):
		var matches := 0
		var closest := PackedStringArray()
		for branch: Dictionary in sub["oneOf"]:
			var branch_errors := PackedStringArray()
			_check(value, branch, root, path, strict, branch_errors)
			if branch_errors.is_empty():
				matches += 1
			elif closest.is_empty() or branch_errors.size() < closest.size():
				closest = branch_errors
		if matches != 1:
			errors.append("%s: matches %d of the oneOf branches, needs exactly 1" % [path, matches])
			if matches == 0:
				# Say why, from the branch that came closest.
				for e in closest:
					errors.append("  closest branch: " + e)
			return

	if sub.has("type") and not _is_type(value, String(sub["type"])):
		errors.append("%s: expected %s" % [path, sub["type"]])
		return

	if sub.has("const") and not _json_equal(value, sub["const"]):
		errors.append("%s: must equal %s" % [path, JSON.stringify(sub["const"])])

	if sub.has("enum"):
		var found := false
		for option in sub["enum"]:
			if _json_equal(value, option):
				found = true
				break
		if not found:
			errors.append("%s: not one of %s" % [path, JSON.stringify(sub["enum"])])

	if sub.has("pattern") and value is String:
		var re := _regex(String(sub["pattern"]))
		if re == null:
			errors.append("%s: schema pattern does not compile" % path)
		elif re.search(value) == null:
			errors.append("%s: does not match the required pattern" % path)

	if sub.has("minimum") and (value is float or value is int) and float(value) < float(sub["minimum"]):
		errors.append("%s: below minimum %s" % [path, sub["minimum"]])

	if value is Array:
		if sub.has("minItems") and value.size() < int(sub["minItems"]):
			errors.append("%s: fewer than %d items" % [path, int(sub["minItems"])])
		if sub.has("items"):
			for i in value.size():
				_check(value[i], sub["items"], root, "%s[%d]" % [path, i], strict, errors)

	if value is Dictionary:
		for key in sub.get("required", []):
			if not value.has(key):
				errors.append("%s: missing required '%s'" % [path, key])
		var properties: Dictionary = sub.get("properties", {})
		for key in value:
			if properties.has(key):
				_check(value[key], properties[key], root, "%s.%s" % [path, key], strict, errors)
			elif strict and sub.get("additionalProperties", true) == false:
				errors.append("%s: unknown field '%s'" % [path, key])


static func _resolve(ref: String, root: Dictionary) -> Dictionary:
	if not ref.begins_with("#/"):
		return {}
	var node: Variant = root
	for part in ref.substr(2).split("/"):
		if not node is Dictionary or not node.has(part):
			return {}
		node = node[part]
	return node if node is Dictionary else {}


static func _is_type(value: Variant, type: String) -> bool:
	match type:
		"object": return value is Dictionary
		"array": return value is Array
		"string": return value is String
		"boolean": return value is bool
		"null": return value == null
		"number": return value is float or value is int
		"integer":
			if value is int:
				return true
			return value is float and is_finite(value) and value == floorf(value)
	return false


static func _json_equal(a: Variant, b: Variant) -> bool:
	if (a is float or a is int) and (b is float or b is int):
		return float(a) == float(b)
	if typeof(a) != typeof(b):
		return false
	return a == b


static func _regex(pattern: String) -> RegEx:
	if _regex_cache.has(pattern):
		return _regex_cache[pattern]
	var source := pattern
	if source.ends_with("$") and not source.ends_with("\\$"):
		source = source.substr(0, source.length() - 1) + "\\z"
	var re := RegEx.new()
	var compiled: RegEx = re if re.compile(source) == OK else null
	_regex_cache[pattern] = compiled
	return compiled
