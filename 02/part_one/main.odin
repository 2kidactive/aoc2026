package main

import "core:fmt"

main :: proc() {
	input := #load("../input.txt", string)

	last := 0
	current := 0
	distance := 0

	loop: for inst in input {
		switch inst {
		case 'r':
			current = 0
		case 'o':
			current = 1
		case 'y':
			current = 2
		case 'g':
			current = 3
		case 'b':
			current = 4
		case 'v':
			current = 5
		case:
			break loop
		}
		if current - last <= 0 {
			distance += current - last + 6
		} else {
			distance += current - last
		}
		last = current
	}
	fmt.println(distance)
}
