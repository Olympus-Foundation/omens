extends GdUnitTestSuite


# ClusterRules: which Cluster counts, from a saved choice, this session's
# listing and the node's default. The Agent's cluster picker rules.


const BETA_DEFAULT := "https://beta.olympus-gpt.ai"


func _row(cluster_name: String, domain: String, status: String, endpoint: String = "") -> Dictionary:
	return {"clusterName": cluster_name, "domain": domain, "status": status,
		"endpointUrl": endpoint if endpoint != "" else "https://ares." + domain}


func _beta() -> Dictionary:
	return _row("Beta", "beta.olympus-gpt.ai", "Live")


func _other() -> Dictionary:
	return _row("Other", "other.example", "Live")


func test_only_live_rows_with_an_endpoint_can_be_chosen() -> void:
	assert_bool(ClusterRules.eligible(_beta())).is_true()
	assert_bool(ClusterRules.eligible(_row("P", "p.example", "Provisioning"))).is_false()
	var no_endpoint := _beta()
	no_endpoint.endpointUrl = " / "
	assert_bool(ClusterRules.eligible(no_endpoint)).is_false()
	no_endpoint.erase("endpointUrl")
	assert_bool(ClusterRules.eligible(no_endpoint)).is_false()
	var rows: Array = [_row("P", "p.example", "Provisioning"), _beta(), "not a row", _other()]
	var choosable := ClusterRules.choosable(rows)
	assert_int(choosable.size()).is_equal(2)
	assert_str(str(choosable[0].domain)).is_equal("beta.olympus-gpt.ai")


func test_only_https_on_443_counts_as_a_cluster_endpoint() -> void:
	for good in ["https://ares.example.com", "https://ares.example.com/", "https://ares.example.com:443",
			"https://Ares.Example.com/v1", "  https://ares.example.com  "]:
		assert_bool(ClusterRules.secure_endpoint(good)).override_failure_message(good).is_true()
	for bad in ["http://ares.example.com", "https://ares.example.com:8443", "https://user@ares.example.com",
			"https://ares.example.com?x=1", "https://ares.example.com#f", "https://", "ftp://ares.example.com",
			"https://ares.example.com.", "https://ares example.com", "https://:443", "ares.example.com"]:
		assert_bool(ClusterRules.secure_endpoint(bad)).override_failure_message(bad).is_false()
	var plain := _beta()
	plain.endpointUrl = "http://ares.beta.olympus-gpt.ai"
	assert_bool(ClusterRules.eligible(plain)).is_false()
	var other_port := _beta()
	other_port.endpointUrl = "https://ares.beta.olympus-gpt.ai:8443"
	assert_bool(ClusterRules.eligible(other_port)).is_false()


func test_keys_compare_endpoints_and_domains_loosely() -> void:
	assert_str(ClusterRules.endpoint_key(" https://Ares.Example.com// ")).is_equal("https://ares.example.com")
	assert_str(ClusterRules.domain_key("https://Beta.Olympus-GPT.ai/")).is_equal("beta.olympus-gpt.ai")
	assert_str(ClusterRules.domain_key("beta.olympus-gpt.ai")).is_equal("beta.olympus-gpt.ai")
	assert_str(ClusterRules.label(_beta())).is_equal("Beta · beta.olympus-gpt.ai")
	assert_str(ClusterRules.label({"domain": "d.example"})).is_equal("d.example")


func test_a_saved_choice_keeps_no_ids() -> void:
	var row := _beta()
	row["id"] = "a0X000000000001"
	row["ownerIdentityId"] = "a0Y000000000001"
	var saved := ClusterRules.saved_from(row)
	assert_array(saved.keys()).contains_exactly_in_any_order(["endpointUrl", "domain", "label"])


func test_with_no_choice_the_nodes_default_counts_once_listed_live() -> void:
	var r := ClusterRules.resolve({}, [_other(), _beta()], BETA_DEFAULT)
	assert_str(str(r.source)).is_equal("default")
	assert_bool(r.counts).is_true()
	assert_str(str(r.domain)).is_equal("beta.olympus-gpt.ai")
	assert_str(str(r.endpoint)).is_equal("https://ares.beta.olympus-gpt.ai")
	assert_str(str(r.why)).is_empty()


func test_the_default_does_not_count_before_the_node_has_answered() -> void:
	var r := ClusterRules.resolve({}, null, BETA_DEFAULT)
	assert_str(str(r.source)).is_equal("default")
	assert_bool(r.counts).is_false()
	assert_str(str(r.domain)).is_equal("beta.olympus-gpt.ai")
	assert_str(str(r.endpoint)).is_empty()
	assert_str(str(r.why)).contains("list the Clusters")


func test_a_default_that_is_not_live_does_not_count() -> void:
	var r := ClusterRules.resolve({}, [_row("Beta", "beta.olympus-gpt.ai", "Provisioning")], BETA_DEFAULT)
	assert_str(str(r.source)).is_equal("default")
	assert_bool(r.counts).is_false()
	assert_str(str(r.endpoint)).is_empty()
	assert_str(str(r.why)).contains("not Live")


func test_a_saved_choice_counts_once_the_node_lists_it_again_live() -> void:
	var saved := ClusterRules.saved_from(_other())
	var r := ClusterRules.resolve(saved, [_beta(), _other()], BETA_DEFAULT)
	assert_str(str(r.source)).is_equal("chosen")
	assert_bool(r.counts).is_true()
	assert_str(str(r.endpoint)).is_equal("https://ares.other.example")
	assert_str(str(r.saved)).is_empty()


func test_a_saved_choice_read_back_from_the_device_waits_for_the_node() -> void:
	var saved := ClusterRules.saved_from(_other())
	var r := ClusterRules.resolve(saved, null, BETA_DEFAULT)
	assert_str(str(r.source)).is_equal("default")
	assert_bool(r.counts).is_false()
	assert_str(str(r.saved)).is_equal("Other · other.example")
	assert_str(str(r.why)).contains("waits for the node")


func test_a_saved_choice_the_node_no_longer_lists_falls_back_to_the_default() -> void:
	var saved := ClusterRules.saved_from(_other())
	var r := ClusterRules.resolve(saved, [_beta()], BETA_DEFAULT)
	assert_str(str(r.source)).is_equal("default")
	assert_bool(r.counts).is_true()
	assert_str(str(r.domain)).is_equal("beta.olympus-gpt.ai")
	assert_str(str(r.saved)).is_equal("Other · other.example")
	assert_str(str(r.why)).contains("did not list the saved choice")


func test_a_saved_choice_listed_but_not_live_does_not_count() -> void:
	var saved := ClusterRules.saved_from(_other())
	var r := ClusterRules.resolve(saved, [_row("Other", "other.example", "Failed"), _beta()], BETA_DEFAULT)
	assert_str(str(r.source)).is_equal("default")
	assert_str(str(r.domain)).is_equal("beta.olympus-gpt.ai")


func test_a_saved_choice_matches_by_endpoint_not_by_name() -> void:
	var saved := {"endpointUrl": "https://ares.other.example", "domain": "beta.olympus-gpt.ai", "label": "Beta"}
	var r := ClusterRules.resolve(saved, [_beta(), _other()], "")
	assert_str(str(r.source)).is_equal("chosen")
	assert_str(str(r.domain)).is_equal("other.example")


func test_no_choice_and_no_default_counts_nothing() -> void:
	var r := ClusterRules.resolve({}, [_beta()], "")
	assert_str(str(r.source)).is_equal("none")
	assert_bool(r.counts).is_false()
	assert_str(str(r.why)).contains("no default")
