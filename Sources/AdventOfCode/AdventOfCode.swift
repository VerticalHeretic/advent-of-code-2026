// The Swift Programming Language
// https://docs.swift.org/swift-book

import Foundation

@main
struct AdventOfCode {
    static func main() {
        solveDay3_part2()
    }
}

func solveDay1_part1() {
    let inputs = Bundle.module.url(forResource: "day1_input", withExtension: "txt")!

    let idsListString = try! String(contentsOf: inputs, encoding: .utf8)
    let ids = idsListString.split(separator: "\n").map { String($0) }

    let topThreeMultiplied = ids.reduce(
        into: [String: Int](),
        { partialResult, id in
            if let exists = partialResult[id] {
                partialResult[id] = exists + 1
            } else {
                partialResult[id] = 1
            }

        }
    )
    .sorted { $0.value > $1.value }
    .prefix(3)
    .compactMap { Int($0.key) }
    .reduce(1, *)

    print(topThreeMultiplied)
}

func solveDay1_part2() {
    let inputs = Bundle.module.url(forResource: "day1_input", withExtension: "txt")!

    let idsListString = try! String(contentsOf: inputs, encoding: .utf8)
    let ids = idsListString.split(separator: "\n").map { String($0) }

    let leastCommonThreeMultiplied = ids.reduce(
        into: [String: Int](),
        { partialResult, id in
            if let exists = partialResult[id] {
                partialResult[id] = exists + 1
            } else {
                partialResult[id] = 1
            }

        }
    )
    .sorted { $0.value < $1.value }
    .prefix(3)
    .compactMap { Int($0.key) }
    .reduce(1, *)

    print(leastCommonThreeMultiplied)
}

func solveDay2_part1() {
    let input = Bundle.module.url(forResource: "day2_input", withExtension: "txt")!
    let waypoints = try! String(contentsOf: input, encoding: .utf8)
    let road = "roygbv"
    var cursor = road.firstIndex(of: "r")!

    let totalDistance = waypoints.reduce(
        into: 0,
        { partialResult, point in
            partialResult += calculateDistance(for: point, in: road, with: &cursor)
        })

    print("Total distance: \(totalDistance)")
}

func solveDay2_part2() {
    let input = Bundle.module.url(forResource: "day2_input", withExtension: "txt")!
    let waypoints = try! String(contentsOf: input, encoding: .utf8).trimmingCharacters(
        in: .whitespacesAndNewlines)
    let road = "roygbv"
    var cursor = road.firstIndex(of: "r")!

    var distances: [Character: Int] = [:]

    for point in Set(waypoints) {
        distances[point] = forwardDistance(from: "r", to: point, in: road)
    }

    let sortedWaypoints = waypoints.sorted { (distances[$0] ?? 0) > (distances[$1] ?? 0) }

    cursor = road.firstIndex(of: "r")!
    let totalDistance = sortedWaypoints.reduce(into: 0) {
        $0 += calculateDistance(for: $1, in: road, with: &cursor)
    }

    print("Total distance: \(totalDistance)")
}

func forwardDistance(from: Character, to: Character, in road: String) -> Int {
    let distance = road.firstIndex(of: to)!.encodedOffset - road.firstIndex(of: from)!.encodedOffset
    return distance > 0 ? distance : distance + road.count
}

func calculateDistance(for point: Character, in road: String, with cursor: inout String.Index)
    -> Int
{
    if let nextWaypointIndex = road[cursor...].firstIndex(of: point) {
        // If the cursor is the nextWaypoint (same character), then distance is it's position + the end of the current trip
        let distance =
            if nextWaypointIndex == cursor {
                cursor.encodedOffset + (road.count - cursor.encodedOffset)
            } else {
                nextWaypointIndex.encodedOffset - cursor.encodedOffset
            }

        cursor = nextWaypointIndex
        print("Distance from \(road[cursor]) to \(point) is \(distance)")
        return distance

        // If it doesn't fit in cursor to the end we look past the end from the start
    } else if let nextWaypointIndex = road.firstIndex(of: point) {
        print(
            "We are at the end, we need to find the index from start cursor is currently on: \(cursor) and the nextIndex is on: \(nextWaypointIndex)"
        )
        let distanceFromCurrentToEnd = road.count - cursor.encodedOffset
        let distance = distanceFromCurrentToEnd + nextWaypointIndex.encodedOffset
        print("Distance from \(road[cursor]) to \(point) is \(distance)")

        cursor = nextWaypointIndex
        return distance
    }

    return 0
}

func solveDay3_part1(verbose: Bool = false) {

    let input = Bundle.module.url(forResource: "day3_input", withExtension: "txt")!
    let grid = try! String(contentsOf: input, encoding: .utf8)
        .trimmingCharacters(in: .whitespacesAndNewlines)

    let gridsCount = countGrids(in: grid)
    print(gridsCount)
}

func solveDay3_part2(verbose: Bool = false) {

    let input = Bundle.module.url(forResource: "day3_input", withExtension: "txt")!
    let grid = try! String(contentsOf: input, encoding: .utf8)
        .trimmingCharacters(in: .whitespacesAndNewlines)

    let gridsCount = countGridsWithRotation(in: grid)
    print(gridsCount)
}

struct Vec: Hashable {
  let dr: Int   // rows
  let dc: Int   // cols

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

func countGridsWithRotation(in input: String, verbose: Bool = false) -> Int {
    var grid = [[Character]]()
    let rows = input.split(separator: "\n").map { String($0) }
     var gridFoundCount = 0

    rows.enumerated().forEach {
        let row: [Character] = Array($0.element)
        grid.append(row)
    }

    var byChar: [Character: Set<Position>] = [:]

    for (r, row) in grid.enumerated() {
        for (c, ch)  in row.enumerated() {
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

func countGrids(in input: String, verbose: Bool = false) -> Int {
    var grid = [[Character]]()
    let rows = input.split(separator: "\n").map { String($0) }
    rows.enumerated().forEach {
        let row: [Character] = Array($0.element)
        grid.append(row)
    }

    let rowsCount = grid.count
    let columnsCount = grid[0].count
    var gridFoundCount = 0

    for row in 0..<rowsCount {
        for column in 0..<columnsCount {
            if verbose {
                showGridPosition(rowPosition: row, columnPosition: column, grid: grid)
            }
            let character = grid[row][column]

            if character == "#" {
                if verbose {
                    print(
                        "Oh there is a tree on: (R:\(row),C:\(column), let's look for next on the right"
                    )
                }
                // Time to look for next tree on the right
                for rightIndex in column..<columnsCount {
                    if grid[row][rightIndex] == "#" {
                        if verbose {
                            print(
                                "Oh there is a tree on the right on: (R:\(row),C:\(rightIndex), let's check the distance between them"
                            )
                        }
                        // Okey we got next tree on the right, let's check the distance now and then we can just
                        // check this distance from rightIndexDown and column down and this is a square
                        let distance = rightIndex - column

                        if verbose {
                            print("Distance is: \(distance)")
                        }

                        if distance != 0,
                            row + distance < rowsCount,
                            grid[row + distance][column] == "#",
                            grid[row + distance][rightIndex] == "#"
                        {
                            if verbose {
                                print(
                                    "There are trees on: (R:\(row+distance),C:\(column)) and (R:\(row+distance),C:\(rightIndex)) it's a square then"
                                )
                            }

                            gridFoundCount += 1
                        }

                    }
                }
            }

        }
    }

    // print("FULL GRID:")
    // print("====")
    // grid.forEach {
    //     print("\($0)")
    // }
    // print("====")
    return gridFoundCount
}

func showGridPosition(rowPosition: Int, columnPosition: Int, grid: [[Character]]) {
    let rowsCount = grid.count
    let columnsCount = grid[0].count

    print("We are at: (R:\(rowPosition),C:\(columnPosition))")
    print("\(String(repeating: "-", count: columnsCount + 2))")
    for row in 0..<rowsCount {
        var rowString = "|"
        for column in 0..<columnsCount {
            if row == rowPosition && column == columnPosition {
                rowString.append("^")
            } else {
                rowString.append(grid[row][column])
            }
        }
        rowString.append("|")
        print(rowString)
    }
    print("\(String(repeating: "-", count: columnsCount + 2))")
}
