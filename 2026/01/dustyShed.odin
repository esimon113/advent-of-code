package main

import "core:fmt"
import "core:os"
import "core:sort"
import "core:strconv"
import "core:strings"

contains :: proc(values: []int, val: int) -> bool {
	for v in values {
		if v == val {
			return true
		}
	}
	return false
}

compareDesc :: proc(a, b: int) -> int {
	if a < b do return 1
	if a > b do return -1
	return 0
}

compareAsc :: proc(a, b: int) -> int {
	if a > b do return 1
	if a < b do return -1
	return 0
}

calculate :: proc(list: []int, isSecondTask: bool = false) {
	counts := make(map[int]int)
	defer delete(counts)

	for n in list {
		counts[n] += 1
	}

	vals := make([dynamic]int)
	for k, v in counts {
		append(&vals, v)
	}

	sort.quick_sort_proc(vals[:], compareAsc if isSecondTask else compareDesc)

	result := 1
	for k, v in counts {
		if contains(vals[:min(3, len(vals))], v) {
			fmt.println(k, ": ", v)
			result *= k
		}
	}

	fmt.println("Result: ", result, "\n")
}

getData :: proc(filepath: string) -> ([]int, bool) {
	data, err := os.read_entire_file(filepath, context.allocator)
	if err != nil {
		fmt.println("Failed to read file: ", filepath)
		return {}, false
	}
	defer delete(data)

	ints := make([dynamic]int)

	for line in strings.split_lines(string(data)) {
		trimmedLine := strings.trim_space(line)
		if trimmedLine == "" do continue

		i, ok := strconv.parse_int(trimmedLine)
		if !ok {
			fmt.println("Error while parsing file to ints")
			delete(ints)
			return {}, false
		}
		append(&ints, i)
	}

	return ints[:], true
}

main :: proc() {
	l := []int{57, 57, 55, 57, 76, 78, 57, 45, 43, 78, 43, 76, 43, 78, 57, 45, 57, 76, 43, 43, 76}

	l1, ok := getData("dustyShed.data")
	if !ok {
		fmt.println("ERROR!")
		return
	}
	defer delete(l1)

	fmt.println("Length of data: ", len(l1), "\n")

	fmt.println("First Task (most):")
	calculate(l1)

	fmt.println("Second Task (least):")
	calculate(l1, true)
}
