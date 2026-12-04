package main

import "core:fmt"
import "core:strings"

main :: proc() {
	input := #load("../input.txt", string)

	sum := 0
	for line in strings.split_lines(input) {
		if line == "" do break
		mid: for i in 1..=len(line) {
			code := make([dynamic]rune, i)
			for color, p in line {
				if color == '?' do continue
				pos := p % i
				if strings.is_null(code[pos]) {
					code[pos] = color
				} else if code[pos] != color {
					continue mid
				}
			}
			sum += len(code)
			break
		}
	}
	fmt.println(sum)
}
