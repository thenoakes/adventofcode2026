import Foundation

let inputPath = CommandLine.arguments.dropFirst().first ?? "inputs/day02.txt"

guard let raw = try? String(contentsOfFile: inputPath, encoding: .utf8)
else { exit(1) }

let input = raw.trimmingCharacters(in: .newlines)

enum Waypoint: Int, CaseIterable {
  case r, o, y, g, b, v
  static let count = allCases.count

  func distance(to next: Waypoint) -> Int {
    // Assuming an infinitely repeating sequence,
    // get a representative distance by subtracting
    // the raw values
    let dist = next.rawValue - rawValue

    // This might be negative if the distance is across
    // multiple sequences - adjust for it by adding the
    // sequence length and using modulo to clamp it
    let naiveCount = (dist + Self.count) % Self.count

    return naiveCount == 0 ? Self.count : naiveCount
  }

  init(_ ch: Character) {
    guard let w = Self.allCases.first(where: { "\($0)" == String(ch) })
    else {
      // Crash on any unparseable instructions
      fatalError("Unknown waypoint: \(ch)")
    }
    self = w
  }

}

let instructions = input.map { Waypoint($0) }



func part1() -> Int {
  var currentPos = Waypoint.r
  var distance = 0
  for i in instructions {
    distance += currentPos.distance(to: i)
    currentPos = i
  }
  return distance
}

print("Part 1:", part1())

let groupedMoves = Dictionary(
  instructions.map { x in (x, 1) },
  uniquingKeysWith: +
)

func part2() -> Int {
  var currentPos = Waypoint.r
  var distance = 0
  for i in instructions {
    distance += currentPos.distance(to: i)
    currentPos = i
  }
  return distance
}
