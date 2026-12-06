import Testing

@testable import AdventOfCode

@Test("Day 3 - Part 1 - One Square")
func solveDay3ForOneSquare() {
	let inputs: [String] = [
		"""
		#...#
		.....
		.....
		.....
		#...#
		""",
		"""
		.#..#
		.....
		.....
		.#..#
		.....
		""",
		"""
		.....
		.....
		.##..
		.##..
		.....
		""",
		"""
		#.###
		.##.#
		##.##
		.#.#.
		.##.#
		""",
	]

	inputs.forEach {
		let gridsCount = countSquaresWithoutRotation(in: $0)
		#expect(gridsCount == 1)
	}
}

@Test("Day 3 - Part 1 - Two squares")
func solveDay3ForTwoSquares() {
	let inputs: [String] = [
		"""
		#..#
		.##.
		.##.
		#..#
		""",
		"""
		#...#
		.....
		..#.#
		.....
		#.#.#
		""",
		"""
		#...#..
		.......
		..#...#
		.......
		#...#..
		.......
		..#...#
		""",
		"""
		.##..
		.##.#
		.....
		#.##.
		..##.
		""",
	]

	inputs.forEach {
		let gridsCount = countSquaresWithoutRotation(in: $0)
		#expect(gridsCount == 2)
	}
}

@Test("Day 3 - Part 1 - Five Squares")
func solveDay3ForFiveSquares() {
	let input = """
		#.#.#
		.....
		#.#.#
		.....
		#.#.#
		"""
	let gridsCount = countSquaresWithoutRotation(in: input)
	#expect(gridsCount == 5)
}

@Test("Day 3 - Part 1 - 30 Squares")
func solveDay3ForThirtySquares() {
	let input = """
		#####
		#####
		#####
		#####
		#####
		"""
	let gridsCount = countSquaresWithoutRotation(in: input)
	#expect(gridsCount == 30)
}

@Test("Day 3 - Part 2 - One Square")
func solveDay3Part2ForOneSquare() {
	let inputs: [String] = [
		"""
		#...#
		.....
		.....
		.....
		#...#
		""",
		"""
		.#...
		....#
		.....
		#....
		...#.
		""",
		"""
		..#..
		.....
		#...#
		.....
		..#..
		""",
		"""
		....#..
		.......
		#......
		.......
		......#
		.......
		..#....
		""",
	]

	inputs.forEach {
		let gridsCount = countSquaresWithRotation(in: $0)
		#expect(gridsCount == 1, "Should got 1 for: \n\($0)")
	}
}

@Test("Day 3 - Part 2 - Six squares")
func solveDay3Part2ForSixSquares() {
	let inputs: [String] = [
		"""
		#..#..#
		.......
		.......
		#..#..#
		.......
		.......
		#..#..#
		""",
		"""
		..#....
		....#..
		.#....#
		...#...
		#....#.
		..#....
		....#..
		""",
	]

	inputs.forEach {
		let gridsCount = countSquaresWithRotation(in: $0)
		#expect(gridsCount == 6)
	}
}

@Test("Day 3 - Part 2 - Five Squares")
func solveDay3Part2ForFiveSquares() {
	let input = """
		#.###
		.##.#
		##.##
		.#.#.
		.##.#
		"""
	let gridsCount = countSquaresWithRotation(in: input)
	#expect(gridsCount == 5)
}

@Test("Day 3 - Part 2 - 196 Squares")
func solveDay3Part2MoreThenHundredSquares() {
	let input = """
		#######
		#######
		#######
		#######
		#######
		#######
		#######
		"""
	let gridsCount = countSquaresWithRotation(in: input)
	#expect(gridsCount == 196)
}

@Test("Day 4 - Part 1 - One instruction")
func solveDay4Part1OneInstruction() {
	let input = "??b?????"
	let count = countMinimumRequiredInstructions(for: input)
	#expect(count == 1, "requires a minimum of one instruction, b")
}

@Test("Day 4 - Part 1 - Five instruction")
func solveDay4Part1FiveInstruction() {
	let input = "o??v???y"
	let count = countMinimumRequiredInstructions(for: input)
	#expect(count == 5, "requires a minimum of five instructions to reproduce, such as ovyvo")
}

@Test("Day 4 - Part 1 - Four instruction")
func solveDay4Part1FourInstruction() {
	let input = "??bg?v??"
	let count = countMinimumRequiredInstructions(for: input)
	#expect(count == 4, "requires a minimum of four instructions; one way to do this is with bvbg, producing bvbgbvbg")
}
