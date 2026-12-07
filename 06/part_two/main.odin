package main

import "core:fmt"
import "core:strings"
import "core:strconv"
import "core:slice"
import "core:math"

remove :: proc(lights: ^map[int][dynamic]int, num: int) {
	for key, &val in lights {
		index, ok := slice.linear_search(val[:], num)
		if ok do val[index] = -1
	}
}

main :: proc() {
	input := #load("../input.txt", string)

	lights := make(map[int][dynamic]int)
	defer delete(lights)
	for line in strings.split_lines(input) {
		if line == "" do break
		a, _ := strings.split(line, "-")
		index, _ := strconv.parse_int(a[0])
		b, _ := strings.split(a[1], ",")
		links, _ := slice.mapper(b[:],
			proc(s: string) -> int {
				x, _ := strconv.parse_int(s)
				return x
			})
		for i in links {
			if !(index in lights) do lights[index] = {}
			if !(i in lights) do lights[i] = {}
			append(&(lights[index]), i)
			append(&(lights[i]), index)
		}
	}

	corner: int
	for x, ys in lights {
		if len(ys) == 2 {
			corner = x
			break
		}
	}
	corner = 395

	size := cast(int)math.sqrt(cast(f16)len(lights))
	grid := make([][dynamic]int, size)
	for &row, i in grid {
		row = make([dynamic]int, size)
	}

	grid[0][0] = corner
	remove(&lights, corner)
	for i in 0..<size {
		for j in 0..<size {
			if i == 0 && j == 0 do continue
			if i == 0 {
				opts := lights[grid[i][j-1]]
				val: int
				for opt in opts {
					if opt == -1 do continue
					if len(lights[opt]) == 3 do val = opt
					if len(lights[opt]) == 2 {
						val = opt
						break
					}
				}
				grid[i][j] = val
				remove(&lights, val)
				continue
			} else if j == 0 {
				opts := lights[grid[i-1][j]]
				val: int
				for opt in opts {
					if opt == -1 do continue
					if len(lights[opt]) == 3 do val = opt
					if len(lights[opt]) == 2 {
						val = opt
						break
					}
				}
				grid[i][j] = val
				remove(&lights, val)
				continue
			}
			opts_u := lights[grid[i-1][j]]
			opts_l := lights[grid[i][j-1]]
			for a in opts_u {
				for b in opts_l {
					if a == b {
						if a == -1 do continue
						remove(&lights, a)
						grid[i][j] = a
					}
				}
			}
		}
	}
	// fmt.println(grid)
	fmt.println(size)
	for row, i in grid {
		for x, j in row {
			if x == 1 || x == 2 || x == 3 || x == 2026 do fmt.print(x, ": ", i, " ", j, "\n", sep="")
		}
	}
	// PUT THESE INTO DESMOS WITH REQUIRED COORDINATES
}
