package main

import "core:fmt"
import "core:strings"
import "core:strconv"
import "core:slice"

bksp :: proc(x: int) -> int {
	return x / 10
}
one_to_nine :: proc(x: int) -> int {
	buf: [8]byte
	result := strconv.write_int(buf[:], cast(i64)x, 10)
	result, _ = strings.replace(result, "1", "9", -1)
	val, _ := strconv.parse_int(result)
	return val
}
zero_to_seven :: proc(x: int) -> int {
	buf: [8]byte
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
	buf: [8]byte
	result := strconv.write_int(buf[:], cast(i64)x, 8)
	val, _ := strconv.parse_int(result)
	return val
}
divide_three :: proc(x: int) -> int {
	return x / 3
}

add_val :: proc(values: ^[dynamic]int, val: int) {
	if slice.contains(values[:], val) {
		return
	}
	append(values, val)
}

main :: proc() {
	Command :: proc(x: int) -> int
	commands := [9]Command{ bksp, one_to_nine, zero_to_seven, times_six, times_nine, append_nine, append_two, oct, divide_three }

	values: [dynamic]int

	for f in commands {
		val := 0
		val = f(val)
		add_val(&values, val)
		for g in commands {
			new_val := val
			new_val = g(new_val)
			add_val(&values, new_val)
			for h in commands {
				newer_val := new_val
				newer_val = h(newer_val)
				add_val(&values, newer_val)
			}
		}
	}
	sum := 0
	for i in values {
		sum += i
	}
	fmt.println(sum)
}
