extends GdUnitTestSuite


# The harness shows a result value as written: a bracket from a Cluster's
# answer is escaped, so it cannot become markup in the result pane.


func test_brackets_in_a_result_value_are_shown_not_read_as_markup() -> void:
	assert_str(Harness._plain("[url=https://x.test]look[/url]")).is_equal("[lb]url=https://x.test]look[lb]/url]")
	assert_str(Harness._plain("plain text")).is_equal("plain text")
