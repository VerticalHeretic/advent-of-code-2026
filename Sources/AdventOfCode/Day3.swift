import Foundation

func solveDay3_part1(verbose: Bool = false) {
	let input = Bundle.module.url(forResource: "day3_input", withExtension: "txt")!
	let grid = try! String(contentsOf: input, encoding: .utf8)
		.trimmingCharacters(in: .whitespacesAndNewlines)

	let gridsCount = countSquaresWithoutRotation(in: grid)
	print(gridsCount)
}

func solveDay3_part2(verbose: Bool = false) {
	let input = Bundle.module.url(forResource: "day3_input", withExtension: "txt")!
	let grid = try! String(contentsOf: input, encoding: .utf8)
		.trimmingCharacters(in: .whitespacesAndNewlines)

	let gridsCount = countSquaresWithRotation(in: grid)
	print(gridsCount)
}

struct Vec: Hashable {
	let dr: Int  // rows
	let dc: Int  // cols

	var rotated90: Vec { Vec(dr: -dc, dc: dr) }
}

struct Position: Hashable {
	let row: Int
	let col: Int

	static func - (a: Position, b: Position) -> Vec {
		Vec(dr: a.row - b.row, dc: a.col - b.col)
	}

	static func + (p: Position, v: Vec) -> Position {
		Position(row: p.row + v.dr, col: p.col + v.dc)
	}
}

func countSquaresWithRotation(in input: String) -> Int {
	var grid = [[Character]]()
	let rows = input.split(separator: "\n").map { String($0) }
	var gridFoundCount = 0

	rows.enumerated().forEach {
		let row: [Character] = Array($0.element)
		grid.append(row)
	}

	var byChar: [Character: Set<Position>] = [:]

	for (r, row) in grid.enumerated() {
		for (c, ch) in row.enumerated() {
			byChar[ch, default: []].insert(Position(row: r, col: c))
		}
	}

	let trees = byChar["#"]!
	for current in trees {
		let otherTrees = trees.subtracting([current])
		for other in otherTrees {
			if other.col > current.col, other.row >= current.row {
				let side = current - other
				let perp = side.rotated90
				let c = other + perp
				let d = current + perp

				if otherTrees.contains(c), otherTrees.contains(d) {
					gridFoundCount += 1
				}
			}
		}
	}

	return gridFoundCount
}

func countSquaresWithoutRotation(in input: String) -> Int {
	var grid = [[Character]]()
	let rows = input.split(separator: "\n").map { String($0) }
	var gridFoundCount = 0

	rows.enumerated().forEach {
		let row: [Character] = Array($0.element)
		grid.append(row)
	}

	var byChar: [Character: Set<Position>] = [:]

	for (r, row) in grid.enumerated() {
		for (c, ch) in row.enumerated() {
			byChar[ch, default: []].insert(Position(row: r, col: c))
		}
	}

	let trees = byChar["#"]!
	for current in trees {
		let otherTrees = trees.subtracting([current])

		for other in otherTrees {
			if other.col > current.col, other.row == current.row {
				let side = current - other
				let perp = side.rotated90
				let c = other + perp
				let d = current + perp

				if otherTrees.contains(c), otherTrees.contains(d) {
					gridFoundCount += 1
				}
			}
		}
	}

	return gridFoundCount
}
