package main

import "core:fmt"
import "core:strings"

scan_row :: proc(grid: [dynamic][dynamic]bool, row, col: int) -> int {
	sum: int
	for i in col+1..<len(grid[row]) {
		if grid[row][i] {
			sum += check_square(grid, row, col, i-col)
		}
	}
	return sum
}

check_square :: proc(grid: [dynamic][dynamic]bool, row, col, size: int) -> int {
	if row+size >= len(grid) {
		return 0
	}
	if grid[row+size][col] && grid[row+size][col+size] {
		return 1
	}
	return 0
}

main :: proc() {
	input := #load("../input.txt", string)

	grid: [dynamic][dynamic]bool
	for line in strings.split_lines(input) {
		row: [dynamic]bool
		for p in line {
			if p == '#' {
				append(&row, true)
			} else {
				append(&row, false)
			}
		}
		if len(row) == 0 do break
		append(&grid, row)
	}

	sum: int
	for i in 0..<len(grid) {
		for j in 0..<len(grid[i]) {
			if grid[i][j] do sum += scan_row(grid, i, j)
		}
	}

	fmt.println(sum)
}
