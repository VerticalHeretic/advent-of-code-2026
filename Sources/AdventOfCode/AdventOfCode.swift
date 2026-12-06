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
        for (c, ch)  in row.enumerated() {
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
