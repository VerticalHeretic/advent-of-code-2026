import Foundation

func solveDay5_part1() -> Int {
	let input = Bundle.module.url(forResource: "day5_input", withExtension: "txt")!
	let buttons = try! String(contentsOf: input, encoding: .utf8)
		.trimmingCharacters(in: .whitespacesAndNewlines)
		.split(separator: " ")
		.map { String($0) }

	for b in buttons {
		print("Button: \(b)")
	}

	var visited: Set<Int> = [0]
	var current: Set<Int> = [0]

	for level in 0..<3 {
		print(level)
		var next: Set<Int> = []
		for value in current {
			for b in buttons {
				let w = processButton(input: value, b: b)
				next.insert(w)
				visited.insert(w)
			}
		}
		current = next
	}

	let sum = visited.reduce(into: 0, { partialResult, node in partialResult += node })
	print(sum)
	return sum
}

func solveDay5_part2() -> Int {
	let input = Bundle.module.url(forResource: "day5_input", withExtension: "txt")!
	let buttons = try! String(contentsOf: input, encoding: .utf8)
		.trimmingCharacters(in: .whitespacesAndNewlines)
		.split(separator: " ")
		.map { String($0) }

	for b in buttons {
		print("Button: \(b)")
	}

	var visited: Set<Int> = [0]
	var current: Set<Int> = [0]
	var next: Set<Int> = [0]

	while next.isEmpty == false {
	    next = []
		for value in current {
			for b in buttons {
				let w = processButton(input: value, b: b, limit: 9999)
				if visited.contains(w) == false {
					next.insert(w)
				}
				visited.insert(w)
			}
		}
		current = next
	}

	let sum = visited.reduce(into: 0, { partialResult, node in partialResult += node })
	print(sum)
	return sum
}

func processButton(input: Int, b: String, limit: Int? = nil) -> Int {
	switch b {
	case "[*9]":
		let newValue = input * 9
		if let limit {
			return newValue <= limit ? newValue : input
		}
		return newValue
	case "[7]":
		if input == 0 {
			return 7
		}

		var stringRepresentation = String(input)
		stringRepresentation.append("7")

		let newValue = Int(stringRepresentation)!

		if let limit {
			return newValue <= limit ? newValue : input
		}

		return newValue
	case "[0->2]":
		var stringRepresentation = String(input)
		stringRepresentation = stringRepresentation.replacingOccurrences(of: "0", with: "2")
		let newValue = Int(stringRepresentation)!

		if let limit {
			return newValue <= limit ? newValue : input
		}

		return newValue
	case "[*6]":
		let newValue = input * 6
		if let limit {
			return newValue <= limit ? newValue : input
		}
		return newValue
	case "[9]":
		if input == 0 {
			return 9
		}

		var stringRepresentation = String(input)
		stringRepresentation.append("9")
		let newValue = Int(stringRepresentation)!

		if let limit {
			return newValue <= limit ? newValue : input
		}

		return newValue
	case "[oct]":
		let newValue = Int(String(input, radix: 8))!

		if let limit {
			return newValue <= limit ? newValue : input
		}

		return newValue
	case "[bksp]":
		var stringRepresentation = String(input)
		if stringRepresentation.count == 1 {
			return 0
		}

		stringRepresentation.removeLast()
		let newValue = Int(stringRepresentation)!

		if let limit {
			return newValue <= limit ? newValue : input
		}

		return newValue
	case "[1->9]":
		var stringRepresentation = String(input)
		stringRepresentation = stringRepresentation.replacingOccurrences(of: "1", with: "9")
		let newValue = Int(stringRepresentation)!

		if let limit {
			return newValue <= limit ? newValue : input
		}

		return newValue
	case "[/3]":
		let newValue =  input / 3

		if let limit {
			return newValue <= limit ? newValue : input
		}

		return newValue
	default:
		fatalError("We don't handle this button my friend")
	}
}
