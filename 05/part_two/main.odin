package main

import "core:fmt"
import "core:strings"
import "core:strconv"
import "core:slice"

bksp :: proc(x: int) -> int {
	return x / 10
}
one_to_nine :: proc(x: int) -> int {
	buf: [4]byte
	result := strconv.write_int(buf[:], cast(i64)x, 10)
	result, _ = strings.replace(result, "1", "9", -1)
	val, _ := strconv.parse_int(result)
	return val
}
zero_to_seven :: proc(x: int) -> int {
	buf: [4]byte
	result := strconv.write_int(buf[:], cast(i64)x, 10)
	result, _ = strings.replace(result, "0", "7", -1)
	val, _ := strconv.parse_int(result)
	return val
}
times_six :: proc(x: int) -> int {
	return x * 6
}
times_nine :: proc(x: int) -> int {
	return x * 9
}
append_nine :: proc(x: int) -> int {
	return x * 10 + 9
}
append_two :: proc(x: int) -> int {
	return x * 10 + 2
}
oct :: proc(x: int) -> int {
	buf: [4]byte
	result := strconv.write_int(buf[:], cast(i64)x, 8)
	val, _ := strconv.parse_int(result)
	return val
}
divide_three :: proc(x: int) -> int {
	return x / 3
}

add_val :: proc(values: ^[dynamic]int, val: int) -> bool {
	if slice.contains(values[:], val) {
		return true
	}
	append(values, val)
	return false
}

Command :: proc(x: int) -> int
commands := [9]Command{ bksp, one_to_nine, zero_to_seven, times_six, times_nine, append_nine, append_two, oct, divide_three }
values: [dynamic]int

search :: proc(last, old: int) {
	if last == old {
		return
	}
	for f in commands {
		val := last
		val = f(val)
		if val / 10000 > 0 {
			continue
		} else if add_val(&values, val) {
			continue
		}
		search(val, last)
	}
}

main :: proc() {
	search(0, -1)
	fmt.println(values)

	sum := 0
	for i in values {
		sum += i
	}
	fmt.println(sum)
}
