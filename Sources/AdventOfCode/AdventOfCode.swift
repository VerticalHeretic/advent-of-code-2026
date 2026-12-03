// The Swift Programming Language
// https://docs.swift.org/swift-book

import Foundation

@main
struct AdventOfCode {
    static func main() {
      solveDay2_part1()
    }
}

func solveDay1_part1() {
  let inputs = Bundle.module.url(forResource: "day1_input", withExtension: "txt")!

  let idsListString = try! String(contentsOf: inputs, encoding: .utf8)
  let ids = idsListString.split(separator: "\n").map { String($0) }

  let topThreeMultiplied = ids.reduce(into: [String: Int](), { partialResult, id in
      if let exists = partialResult[id] {
        partialResult[id] = exists + 1
        } else {
        partialResult[id] = 1
      }

  })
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

  let leastCommonThreeMultiplied = ids.reduce(into: [String: Int](), { partialResult, id in
      if let exists = partialResult[id] {
        partialResult[id] = exists + 1
        } else {
        partialResult[id] = 1
      }

  })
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
  var totalDistance = 0

  for point in waypoints {
    // First we look if the waypoint fits in the range from cursor to the end
    if let nextWaypointIndex = road[cursor...].firstIndex(of: point) {
      // If the cursor is the nextWaypoint (same character), then distance is it's position + the end of the current trip
      let distance = if nextWaypointIndex == cursor {
        cursor.encodedOffset + (road.count - cursor.encodedOffset)
        } else {
        nextWaypointIndex.encodedOffset - cursor.encodedOffset
      }

      print("Distance from \(road[cursor]) to \(point) is \(distance)")
      cursor = nextWaypointIndex
      totalDistance += distance

    // If it doesn't fit in cursor to the end we look past the end from the start
    } else if let nextWaypointIndex = road.firstIndex(of: point) {
      print("We are at the end, we need to find the index from start cursor is currently on: \(cursor) and the nextIndex is on: \(nextWaypointIndex)")
      let distanceFromCurrentToEnd = road.count - cursor.encodedOffset
      let distance = distanceFromCurrentToEnd + nextWaypointIndex.encodedOffset
      print("Distance from \(road[cursor]) to \(point) is \(distance)")
      cursor = nextWaypointIndex
      totalDistance += distance
    }
  }

  print("Total distance: \(totalDistance)")
}
