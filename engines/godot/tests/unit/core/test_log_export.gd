extends GdUnitTestSuite


# Log.clear() and Log.export_text(): the text the harness copies or saves.


func test_export_holds_each_entry_redacted() -> void:
	Log.clear()
	Log.info(&"omens.test.export", {"access_token": "abc", "email": "reader@example.com", "n": 1})
	var text := Log.export_text()
	assert_str(text).starts_with("# Omens log export")
	assert_str(text).contains("1 entries")
	assert_str(text).contains("INFO omens.test.export")
	assert_str(text).contains("access_token=***")
	assert_str(text).contains("email=***@example.com")
	assert_str(text).not_contains("abc")


func test_clear_empties_the_ring_and_says_so() -> void:
	Log.info(&"omens.test.export", {})
	var heard := [false]
	var on_cleared := func() -> void: heard[0] = true
	Log.cleared.connect(on_cleared)
	Log.clear()
	Log.cleared.disconnect(on_cleared)
	assert_bool(heard[0]).is_true()
	assert_array(Log.recent(10)).is_empty()
	assert_str(Log.export_text()).contains("0 entries")
