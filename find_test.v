module pcre

__global re_test = &RegEx(unsafe { nil })

fn testsuite_begin() {
	re_test = pcre_compile('a', 0)!
}

fn testsuite_end() {
	re_test.free()
}

fn test_matches_yes() {
	assert re_test.matches('a', 0)!
	assert re_test.matches_within(' a', 1, -1, 0)!
	assert re_test.matches_within('a ', 0, 1, 0)!
}

fn test_matches_no() {
	assert !re_test.matches('b', 0)!
	assert !re_test.matches('a ', 0)!
	assert !re_test.matches(' a', 0)!
	assert !re_test.matches_within('a', 0, 0, 0)!
	assert !re_test.matches_within(' a', 0, -1, 0)!
	assert !re_test.matches_within('a ', 1, -1, 0)!
}

fn test_contains_yes() {
	assert re_test.contains('aa', 0)!
	assert re_test.contains(' aa', 0)!
	assert re_test.contains_within('aa ', 1, -1, 0)!
}

fn test_contains_no() {
	assert !re_test.contains('b', 0)!
	assert !re_test.contains_within('a ', 0, 0, 0)!
	assert !re_test.contains_within('a ', 1, -1, 0)!
}

fn test_starts_with_yes() {
	assert re_test.starts_with('a ', 0)!
	assert re_test.starts_with_within(' a ', 1, -1, 0)!
}

fn test_starts_with_no() {
	assert !re_test.starts_with('b', 0)!
	assert !re_test.starts_with(' a ', 0)!
	assert !re_test.starts_with_within('a ', 0, 0, 0)!
	assert !re_test.starts_with_within('a ', 1, -1, 0)!
}

fn test_index_of_yes() {
	assert re_test.index_of('aa', 0)! == 0
	assert re_test.index_of(' aa', 0)! == 1
	assert re_test.index_of_within('aa ', 1, -1, 0)! == 1
}

fn test_index_of_no() {
	assert re_test.index_of('b', 0)! == -1
	assert re_test.index_of_within('a ', 0, 0, 0)! == -1
	assert re_test.index_of_within('a ', 1, -1, 0)! == -1
}

fn test_index_range_yes() {
	mut start, mut end := re_test.index_range('aa', 0)!
	assert start == 0
	assert end == 1
	start, end = re_test.index_range(' aa', 0)!
	assert start == 1
	assert end == 2
	start, end = re_test.index_range_within('aa ', 1, -1, 0)!
	assert start == 1
	assert end == 2
}

fn test_index_range_no() {
	mut start, mut end := re_test.index_range('b', 0)!
	assert start == -1
	assert end == -1
	start, end = re_test.index_range_within('a ', 0, 0, 0)!
	assert start == -1
	assert end == -1
	start, end = re_test.index_range_within('a ', 1, -1, 0)!
	assert start == -1
	assert end == -1
}

fn test_ends_with_yes() {
	assert re_test.ends_with(' a', 0)!
	assert re_test.ends_with_within('  a', 1, -1, 0)!
}

fn test_ends_with_no() {
	assert !re_test.ends_with('b', 0)!
	assert !re_test.ends_with(' a ', 0)!
	assert !re_test.ends_with_within(' a', 0, 0, 0)!
	assert !re_test.ends_with_within(' a ', 1, -1, 0)!
}

fn test_count_of_yes() {
	assert re_test.count_of('aa', 0)! == 2
	assert re_test.count_of(' aa', 0)! == 2
	assert re_test.count_of_within('aa ', 1, -1, 0)! == 1
}

fn test_count_of_no() {
	assert re_test.count_of('b', 0)! == 0
	assert re_test.count_of_within('a ', 0, 0, 0)! == 0
	assert re_test.count_of_within('a ', 1, -1, 0)! == 0
}
