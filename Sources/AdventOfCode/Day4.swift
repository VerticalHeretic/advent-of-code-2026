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

func countMinimumRequiredInstructions(for barcode: String) -> Int {
    return 0
}
