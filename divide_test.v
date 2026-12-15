module pcre

__global re_test = &RegEx(unsafe { nil })

fn testsuite_begin() {
	re_test = pcre_compile('a', 0)!
}

fn testsuite_end() {
	re_test.free()
}

fn test_split_empty_1() {
	assert re_test.split('', 0)! == ['']
}

fn test_split_empty_2() {
	assert re_test.split('a', 0)! == ['', '']
}

fn test_split_empty_3() {
	assert re_test.split('aa', 0)! == ['', '', '']
}

fn test_split_1() {
	assert re_test.split('b', 0)! == ['b']
}

fn test_split_2() {
	assert re_test.split('bac', 0)! == ['b', 'c']
}

fn test_split_3() {
	assert re_test.split('bacad', 0)! == ['b', 'c', 'd']
}

fn test_split_first_empty_1() {
	assert re_test.split_first('', 0)! == ['']
}

fn test_split_first_empty_2() {
	assert re_test.split_first('a', 0)! == ['', '']
}

fn test_split_first_empty_3() {
	assert re_test.split_first('aa', 0)! == ['', 'a']
}

fn test_split_first_1() {
	assert re_test.split_first('b', 0)! == ['b']
}

fn test_split_first_2() {
	assert re_test.split_first('bac', 0)! == ['b', 'c']
}

fn test_split_first_3() {
	assert re_test.split_first('bacad', 0)! == ['b', 'cad']
}

fn test_chop_empty_1() {
	assert re_test.chop('', 0)! == ['']
}

fn test_chop_empty_2() {
	assert re_test.chop('a', 0)! == ['', 'a', '']
}

fn test_chop_empty_3() {
	assert re_test.chop('aa', 0)! == ['', 'a', '', 'a', '']
}

fn test_chop_1() {
	assert re_test.chop('b', 0)! == ['b']
}

fn test_chop_2() {
	assert re_test.chop('bac', 0)! == ['b', 'a', 'c']
}

fn test_chop_3() {
	assert re_test.chop('bacad', 0)! == ['b', 'a', 'c', 'a', 'd']
}

fn test_chop_first_empty_1() {
	assert re_test.chop_first('', 0)! == ['']
}

fn test_chop_first_empty_2() {
	assert re_test.chop_first('a', 0)! == ['', 'a', '']
}

fn test_chop_first_empty_3() {
	assert re_test.chop_first('aa', 0)! == ['', 'a', 'a']
}

fn test_chop_first_1() {
	assert re_test.chop_first('b', 0)! == ['b']
}

fn test_chop_first_2() {
	assert re_test.chop_first('bac', 0)! == ['b', 'a', 'c']
}

fn test_chop_first_3() {
	assert re_test.chop_first('bacad', 0)! == ['b', 'a', 'cad']
}
