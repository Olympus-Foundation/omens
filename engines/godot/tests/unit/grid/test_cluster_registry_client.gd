extends GdUnitTestSuite


# ClusterRegistryClient against a fake network: the answers grid's
# ApiRouteClusters gives on GET /v1/grid/clusters/me.


const BASE := "https://node.example/services/apexrest/v1"
const URL := BASE + "/grid/clusters/me"

var _answers: Dictionary
var _sent: Array
var _tok: String


func before_test() -> void:
	_answers = {}
	_sent = []
	_tok = "eyJ.access.token"


func _fetch(url: String, headers: Dictionary) -> Dictionary:
	_sent.append({"url": url, "headers": headers})
	if _answers.has(url):
		return _answers[url]
	return {"ok": false, "status": 0, "body": PackedByteArray(), "headers": {}, "cause": "dns"}


func _token() -> String:
	return _tok


func _request_id() -> String:
	return "0123456789abcdef"


func _client() -> ClusterRegistryClient:
	return ClusterRegistryClient.new(_fetch, _token, _request_id)


func _ok(status: int, value: Variant) -> Dictionary:
	return {"ok": true, "status": status, "body": JSON.stringify(value).to_utf8_buffer(), "headers": {}, "cause": ""}


func _row(cluster_name: String, domain: String, status: String) -> Dictionary:
	return {"id": "a0X000000000001", "name": "CL-0001", "clusterName": cluster_name, "domain": domain,
		"endpointUrl": "https://" + domain, "status": status, "runtime": "cloudpremise-aws", "region": "us-east-1",
		"nodeNamespace": "unmanaged", "pantheonVersion": "brain/2.7.x.x", "requestedAt": null, "liveAt": null,
		"errorMessage": null, "ownerIdentityId": "a0Y000000000001", "requestId": "req-1"}


func test_it_asks_the_signed_in_node_with_the_token_in_x_user_identity() -> void:
	_answers[URL] = _ok(200, {"statusCode": 200, "result": {"clusters": [], "count": 0, "node": "unmanaged"}})
	await _client().list_mine(BASE)
	assert_int(_sent.size()).is_equal(1)
	assert_str(_sent[0].url).is_equal(URL)
	assert_str(_sent[0].headers["x-user-identity"]).is_equal("eyJ.access.token")
	assert_str(_sent[0].headers["x-developer-key"]).is_equal("omens-godot")
	assert_str(_sent[0].headers["X-Request-ID"]).is_equal("0123456789abcdef")
	assert_bool(_sent[0].headers.has("Authorization")).is_false()


func test_it_reads_the_clusters_inside_the_nodes_envelope() -> void:
	_answers[URL] = _ok(200, {"statusCode": 200, "result": {"clusters": [
		_row("Local Dev Tunnel", "dev.example", "Live"), _row("athena-717", "athena-717.example", "Pending")],
		"count": 2, "node": "unmanaged"}})
	var r: Dictionary = await _client().list_mine(BASE)
	assert_str(r.outcome).is_equal("ok")
	assert_int(r.count).is_equal(2)
	assert_str(r.node).is_equal("unmanaged")
	assert_str(r.clusters[0].clusterName).is_equal("Local Dev Tunnel")
	assert_str(r.clusters[0].domain).is_equal("dev.example")
	assert_str(r.clusters[0].endpointUrl).is_equal("https://dev.example")
	assert_str(r.clusters[1].status).is_equal("Pending")


func test_a_row_keeps_no_record_owner_or_request_id() -> void:
	_answers[URL] = _ok(200, {"statusCode": 200, "result": {"clusters": [_row("c", "c.example", "Live")], "count": 1, "node": "n"}})
	var r: Dictionary = await _client().list_mine(BASE)
	var row: Dictionary = r.clusters[0]
	assert_bool(row.has("id")).is_false()
	assert_bool(row.has("ownerIdentityId")).is_false()
	assert_bool(row.has("requestId")).is_false()
	assert_bool(row.has("liveAt")).is_false()  # null on the wire: left out


func test_an_answer_without_the_envelope_is_read_too() -> void:
	_answers[URL] = _ok(200, {"clusters": [_row("c", "c.example", "Live")], "count": 1, "node": "n"})
	var r: Dictionary = await _client().list_mine(BASE)
	assert_str(r.outcome).is_equal("ok")
	assert_int(r.count).is_equal(1)


func test_no_cluster_is_an_answer_not_a_failure() -> void:
	_answers[URL] = _ok(200, {"statusCode": 200, "result": {"clusters": [], "count": 0, "node": "n"}})
	var r: Dictionary = await _client().list_mine(BASE)
	assert_str(r.outcome).is_equal("ok")
	assert_int(r.count).is_equal(0)


func test_a_refused_token_is_a_refusal_with_its_reason() -> void:
	_answers[URL] = _ok(200, {"statusCode": 400, "error": "Invalid or expired token: expired"})
	var r: Dictionary = await _client().list_mine(BASE)
	assert_str(r.outcome).is_equal("refused")
	assert_int(r.status).is_equal(400)
	assert_str(r.reason).is_equal("Invalid or expired token: expired")
	assert_int(r.count).is_equal(0)


func test_a_node_that_does_not_answer_is_unreachable() -> void:
	var r: Dictionary = await _client().list_mine(BASE)
	assert_str(r.outcome).is_equal("unreachable")
	assert_str(r.reason).is_equal("dns")


func test_with_no_node_nothing_is_sent() -> void:
	var r: Dictionary = await _client().list_mine("")
	assert_str(r.outcome).is_equal("signed-out")
	assert_int(_sent.size()).is_equal(0)


func test_with_no_token_nothing_is_sent() -> void:
	_tok = ""
	var r: Dictionary = await _client().list_mine(BASE)
	assert_str(r.outcome).is_equal("signed-out")
	assert_int(_sent.size()).is_equal(0)


func test_the_token_is_asked_for_on_each_call() -> void:
	_answers[URL] = _ok(200, {"statusCode": 200, "result": {"clusters": [], "count": 0, "node": "n"}})
	var client := _client()
	await client.list_mine(BASE)
	_tok = "eyJ.fresh.token"
	await client.list_mine(BASE)
	assert_str(_sent[0].headers["x-user-identity"]).is_equal("eyJ.access.token")
	assert_str(_sent[1].headers["x-user-identity"]).is_equal("eyJ.fresh.token")


func test_the_console_line_shows_label_domain_status_and_place() -> void:
	var line := GridClustersListCapability._line({"clusterName": "Local Dev Tunnel", "domain": "dev.example",
		"status": "Live", "runtime": "offgrid", "region": "us-east-1"})
	assert_str(line).is_equal("Local Dev Tunnel · dev.example · Live · offgrid/us-east-1")
