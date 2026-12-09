import Testing

@testable import AdventOfCode

@Test("Day 6 - part 1 - Test example input")
func testExampleInputForGrid() {
    let input = """
    7-8
    6-9,8
    1-4,6
    5-7,6,2
    9-2,4
    3-1
    8-3
    """
    .split(separator: "\n")
    .map { String($0) }

    let middleId = findMiddleNodeID(in: input)

    #expect(middleId == "6")

}
