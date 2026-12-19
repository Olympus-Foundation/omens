extends GdUnitTestSuite


# Developer presets (ADR-015 §6): what a preset file offers.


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
