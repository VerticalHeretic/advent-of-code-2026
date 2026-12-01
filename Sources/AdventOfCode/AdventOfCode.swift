// The Swift Programming Language
// https://docs.swift.org/swift-book

import Foundation

@main
struct AdventOfCode {
    static func main() {
      solveDay1_part2()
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
