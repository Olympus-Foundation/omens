extends GdUnitTestSuite


# Developer presets (ADR-015 §6): what a preset file offers, and the beta
# preset this repo carries.


const BETA_PRESET := "res://dev_only/presets/beta.cosmos-logos.json"
const BETA_ENDPOINT := "https://beta.olympus-grid.com"
const BETA_CLUSTER := "https://beta.olympus-gpt.ai"
# OG_Signing_Key's certificate fingerprint, as I-0424 gives it.
const BETA_FINGERPRINT := "SHA256:eFfMhkrVVS1+StbQexlZPPyr0sTVJ3nyrq+OlcrpQ5o="
const PREVIEW_SCRIPT := "res://dev_only/preview_handshake.gd"


func _preview(nodes: Array) -> String:
	return JSON.stringify({"metadata": {"serial": 1}, "code": {"digest": "SHA256:x"}, "nodes": nodes})


func test_each_listed_node_is_offered_as_a_developer_preset() -> void:
	var text := _preview([{"key": "beta", "label": "Beta", "endpoint": "https://node.example"}])
	var offered := IdentityNodesService.preset_choices(text)
	assert_array(offered.keys()).contains_exactly(["Beta · developer preset"])
	assert_str(offered["Beta · developer preset"].endpoint).is_equal("https://node.example")
	assert_str(offered["Beta · developer preset"].text).is_equal(text)


func test_a_node_without_a_label_is_offered_by_its_key() -> void:
	var offered := IdentityNodesService.preset_choices(_preview([{"key": "k", "endpoint": "https://node.example"}]))
	assert_array(offered.keys()).contains_exactly(["k · developer preset"])


func test_a_node_whose_endpoint_is_not_canonical_is_not_offered() -> void:
	var offered := IdentityNodesService.preset_choices(_preview([
		{"key": "a", "endpoint": "http://node.example"},
		{"key": "b", "endpoint": "https://node.example/"},
		{"key": "c", "endpoint": ""},
	]))
	assert_dict(offered).is_empty()


func test_text_that_is_not_a_preview_offers_nothing() -> void:
	assert_dict(IdentityNodesService.preset_choices("not json")).is_empty()
	assert_dict(IdentityNodesService.preset_choices("{}")).is_empty()
	assert_dict(IdentityNodesService.preset_choices("[]")).is_empty()


func test_the_beta_preset_offers_beta_and_names_its_cluster_and_key() -> void:
	var text := FileAccess.get_file_as_string(BETA_PRESET)
	var offered := IdentityNodesService.preset_choices(text)
	assert_array(offered.keys()).contains_exactly(["Beta · developer preset"])
	assert_str(offered["Beta · developer preset"].endpoint).is_equal(BETA_ENDPOINT)
	var node: Dictionary = NodeTrust.parse_json(text).nodes[0]
	assert_str(node.default_cluster).is_equal(BETA_CLUSTER)
	assert_str(node.keys[0].fingerprint).is_equal(BETA_FINGERPRINT)
	assert_str(node.keys[0].status).is_equal("active")
	# The listed certificate is the key the fingerprint names.
	assert_str(NodeTrust.fingerprint_from_pem(node.keys[0].certificate)).is_equal(BETA_FINGERPRINT)


# With no network at all, the beta preset still carries the run to the
# listing: beta is listed, unsigned, with its cluster named, and the run then
# stops at the node's own manifest. No request leaves this test.
func test_the_beta_preset_lists_beta_unsigned_with_its_cluster() -> void:
	var text := FileAccess.get_file_as_string(BETA_PRESET)
	var handshake: NodeHandshake = load(PREVIEW_SCRIPT).new(_unreachable, _noop, _zero, text)
	var r: Dictionary = await handshake.run(BETA_ENDPOINT, "", {}, [], 0)
	assert_str(r.trust).is_equal("unsigned")
	assert_str(r.default_cluster).is_equal(BETA_CLUSTER)
	assert_str(r.steps[1].reason).is_equal("listed")
	assert_str(r.verdict).is_equal("unreachable")


func _unreachable(_url: String) -> Dictionary:
	return {"ok": false, "status": 0, "body": PackedByteArray(), "cause": "dns"}


func _noop(_s: float) -> void:
	pass


func _zero() -> float:
	return 0.0
