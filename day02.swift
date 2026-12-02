import Foundation

let inputPath = CommandLine.arguments.dropFirst().first ?? "inputs/day02.txt"

guard let raw = try? String(contentsOfFile: inputPath, encoding: .utf8)
else { exit(1) }

let input = raw.trimmingCharacters(in: .newlines)

enum Waypoint: Int, CaseIterable {
  case r, o, y, g, b, v

  func advanceTo(_ next: Waypoint) -> Int {
    // Assuming an infinitely repeating sequence,
    // get a representative distance by subtracting
    // the raw values
    let dist = next.rawValue - self.rawValue

    let count = Waypoint.allCases.count

    // This might be negative if the distance is across
    // multiple sequences - adjust for it by adding the
    // sequence length and using modulo to clamp it
    let naiveCount = (dist + count) % count

    return naiveCount == 0 ? count : naiveCount
  }

  static func parse(input: String) -> Waypoint? {
    for w in Waypoint.allCases {
      if String(describing: w) == input {
        return w
      }
    }
    return nil
  }
}

let instructions = input.compactMap { Waypoint.parse(input: String($0)) }

func part1() -> Int {
  var currentPos = Waypoint.r
  var distance = 0
  for i in instructions {
    distance += currentPos.advanceTo(i)
    currentPos = i
  }
  return distance
}

print("Part 1:", part1())

