extends GdUnitTestSuite


# Clusters: a listing counts only while the session is with the node that
# gave it, and only a choosable row can be chosen. A fresh instance, outside
# the tree: it reads and writes no file here.


func _service() -> ClustersService:
	return auto_free(ClustersService.new())


func _beta() -> Dictionary:
	return {"clusterName": "Beta", "domain": "beta.olympus-gpt.ai", "status": "Live",
		"endpointUrl": "https://ares.beta.olympus-gpt.ai"}


func test_a_listing_from_a_node_the_session_is_not_with_does_not_count() -> void:
	var s := _service()
	s.note_listed("https://node.example/services/apexrest/v1", [_beta()])
	# No session in the test run: AuthSession.api_base() is "".
	assert_str(AuthSession.api_base()).is_empty()
	assert_that(s.listed()).is_null()
	assert_int(s.choosable().size()).is_equal(0)
	assert_bool(s.current().counts).is_false()


func test_with_no_listing_nothing_can_be_chosen() -> void:
	var s := _service()
	assert_dict(s.choose("Beta · beta.olympus-gpt.ai")).is_empty()
	assert_bool(s.has_saved_choice()).is_false()
