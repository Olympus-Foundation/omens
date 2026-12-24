extends GdUnitTestSuite


# ArgosLogs: what an entry becomes on the wire, and that nothing is queued
# without a session and a Cluster that counts. A fresh instance outside the
# tree: it sends nothing here.


func _service() -> ArgosLogsService:
	return auto_free(ArgosLogsService.new())


func _entry(level: int) -> LogService.Entry:
	return LogService.Entry.new(level, &"omens.auth.session.established", {"account_status": "Active"}, 1234)


func test_an_entry_goes_out_by_the_contract() -> void:
	var wire := ArgosLogsService.to_wire(_entry(LogService.Level.WARN))
	assert_str(str(wire.level)).is_equal("WARN")
	assert_str(str(wire.god)).is_equal("omens")
	assert_str(str(wire.msg)).is_equal("omens.auth.session.established")
	assert_str(str(wire.meta.account_status)).is_equal("Active")
	assert_str(str(wire.ts)).ends_with("Z")


func test_without_a_session_nothing_is_queued_or_sent() -> void:
	var s := _service()
	assert_bool(AuthSession.signed_in()).is_false()
	assert_str(s.target()).is_empty()
	s._on_entry(_entry(LogService.Level.ERROR))
	var st := s.status()
	assert_int(int(st.queued)).is_equal(0)
	assert_int(int(st.sent)).is_equal(0)
	assert_int(int(st.dropped)).is_equal(0)


func test_the_threshold_can_be_set_and_turned_off() -> void:
	var s := _service()
	assert_str(str(s.status().min_level)).is_equal("INFO")
	s.set_min_level(LogService.Level.WARN)
	assert_str(str(s.status().min_level)).is_equal("WARN")
	s.set_min_level(ArgosLogsService.OFF)
	assert_str(str(s.status().min_level)).is_equal("OFF")
