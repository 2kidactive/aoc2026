package main

import "core:fmt"
import "core:strings"
import "core:strconv"
import "core:slice"

main :: proc() {
	input := #load("../input.txt", string)

	ids: [dynamic]u64
	for line in strings.split_lines(input) {
		val, _ := strconv.parse_u64(line)
		if val == 0 do continue
		append(&ids, val)
	}

	uniques := slice.clone(ids[:])
	slice.sort(uniques)
	uniques = slice.unique(uniques)

	counts: [3]int = { 10000, 10000, 10000 }
	largest: [3]u64
	for id in uniques {
		count := slice.count(ids[:], id)
		if count < slice.max(counts[:]) {
			i, _ := slice.max_index(counts[:])
			counts[i] = count
			largest[i] = id
		}
	}

	fmt.println(counts)
	fmt.println(largest)

	prod: u64 = 1
	for i in largest do prod *= i
	fmt.println(prod)
}
