import Testing

@testable import AdventOfCode

@Test("Process button - [*9]")
func testProcessButtonForMultiplicationNine() {
    let cases: [Int: Int] = [
        0: 0,
        1: 9,
        11: 99,
        111: 999
    ]

    cases.forEach { (input: Int, want: Int) in
        #expect(processButton(input: input, b: "[*9]") == want)
    }
}

@Test("Process button - [*6]")
func testProcessButtonForMultiplicationSix() {
    let cases: [Int: Int] = [
        0: 0,
        1: 6,
        11: 66,
        111: 666
    ]

    cases.forEach { (input: Int, want: Int) in
        #expect(processButton(input: input, b: "[*6]") == want)
    }
}

@Test("Process button - [7]")
func testProcessButtonFor7() {
    let cases: [Int: Int] = [
        0: 7,
        1: 17,
        11: 117,
    ]

    cases.forEach { (input: Int, want: Int) in
        #expect(processButton(input: input, b: "[7]") == want)
    }
}

@Test("Process button - [9]")
func testProcessButtonFor9() {
    let cases: [Int: Int] = [
        0: 9,
        1: 19,
        11: 119,
    ]

    cases.forEach { (input: Int, want: Int) in
        #expect(processButton(input: input, b: "[9]") == want)
    }
}

@Test("Process button - [1->9]")
func testProcessButtonForReplaceWithOneWithNine() {
    let cases: [Int: Int] = [
        0: 0,
        1: 9,
        11: 99,
        111: 999,
        121: 929,
        211: 299
    ]

    cases.forEach { (input: Int, want: Int) in
        #expect(processButton(input: input, b: "[1->9]") == want)
    }
}

@Test("Process button - [0->2]")
func testProcessButtonForReplaceZeroWithTwo() {
    let cases: [Int: Int] = [
        1: 1,
        0: 2,
    ]

    cases.forEach { (input: Int, want: Int) in
        #expect(processButton(input: input, b: "[0->2]") == want)
    }
}

@Test("Process button - [oct]")
func testProcessButtonForOctal() {
    let cases: [Int: Int] = [
        0: 0,
        7: 7,
        8: 10,
        64: 100,
        123: 173,
        173: 255,
    ]

    cases.forEach { (input: Int, want: Int) in
        #expect(processButton(input: input, b: "[oct]") == want)
    }
}

@Test("Process button - [bksp]")
func testProcessButtonForBackspace() {
    let cases: [Int: Int] = [
        0: 0,
        2: 0,
        26: 2,
        100: 10,
        999: 99,
    ]

    cases.forEach { (input: Int, want: Int) in
        #expect(processButton(input: input, b: "[bksp]") == want)
    }
}

@Test("Process button - [/3]")
func testProcessButtonForDivisionByThree() {
    let cases: [Int: Int] = [
        0: 0,
        1: 0,
        2: 0,
        3: 1,
        9: 3,
        118: 39,
    ]

    cases.forEach { (input: Int, want: Int) in
        #expect(processButton(input: input, b: "[/3]") == want)
    }
}
