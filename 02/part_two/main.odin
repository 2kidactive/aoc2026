package main

import "core:fmt"

main :: proc() {
	input := #load("../input.txt", string)

	counts: [6]int
	length: int

	loop: for inst in input {
		switch inst {
		case 'r':
			counts[0] += 1
		case 'o':
			counts[1] += 1
		case 'y':
			counts[2] += 1
		case 'g':
			counts[3] += 1
		case 'b':
			counts[4] += 1
		case 'v':
			counts[5] += 1
		case:
			break loop
		}
		length += 1
	}

	current := 0
	program: [dynamic]int

	for _ in 0..<length {
		this := current
		for _ in 0..<6 {
			if counts[this] > 0 {
				current = this
				counts[this] -= 1
				append(&program, this)
				break
			}

			this -= 1
			if this < 0 do this += 6
		}
	}

	distance := 0
	last := 0

	for this in program {
		if this - last <= 0 {
			distance += this - last + 6
		} else {
			distance += this - last
		}
		last = this
	}

	fmt.println(distance)
}
