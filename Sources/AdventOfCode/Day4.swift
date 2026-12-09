import Foundation

func solveDay4_part1() {
	let input = Bundle.module.url(forResource: "day4_input", withExtension: "txt")!
	let barcodesInstructionsSum = try! String(contentsOf: input, encoding: .utf8)
		.trimmingCharacters(in: .whitespacesAndNewlines)
		.split(separator: "\n")
		.map { String($0) }
		.reduce(into: 0) { partialResult, barcode in
			partialResult += countMinimumRequiredInstructions(for: barcode)
		}

	print(barcodesInstructionsSum)
}

func solveDay4_part2() {
	let input = Bundle.module.url(forResource: "day4_input", withExtension: "txt")!
	let barcodesInstruction = try! String(contentsOf: input, encoding: .utf8)
		.trimmingCharacters(in: .whitespacesAndNewlines)
		.replacingOccurrences(of: "\n", with: "")

	print(countMinimumRequiredInstructions(for: barcodesInstruction))
	// print(barcodesInstructionsSum)
}

func countMinimumRequiredInstructions(for barcode: String) -> Int {
	var currentPatternLength = 1

	while currentPatternLength <= barcode.count {
		var slots: [Set<Character>] = .init(repeating: [], count: currentPatternLength)

		for (offset, char) in barcode.enumerated() where char != "?" {
			slots[offset % currentPatternLength].insert(char)
		}

		if slots.allSatisfy({ $0.count <= 1 }) {
			break
		}

		currentPatternLength += 1
	}

	return currentPatternLength
}
