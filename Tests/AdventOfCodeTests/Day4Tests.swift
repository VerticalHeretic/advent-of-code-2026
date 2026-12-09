import Testing

@testable import AdventOfCode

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
