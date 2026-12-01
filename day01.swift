import Foundation

let inputPath = CommandLine.arguments.dropFirst().first ?? "inputs/day01.txt"

guard let raw = try? String(contentsOfFile: inputPath, encoding: String.Encoding.utf8)
else {
  exit(1)
}

let input = raw.trimmingCharacters(in: CharacterSet.newlines)
let lines = input.split(separator: "\n", omittingEmptySubsequences: false)

func part1() -> Int {

  // Unsorted dictionary of [value: frequency]
  let counts = Dictionary(
    lines.map { x in (x, 1) },
    uniquingKeysWith: +
  )

  let ordered = counts.sorted { $0.value > $1.value }

  let topThree = ordered.prefix(3)

  let solution = topThree.reduce(
    1,
    { (acc, next) in
      if let nextVal = Int(next.key) {
        acc * nextVal
      } else {
        1
      }
    })

  return solution
}

print("Part 1:", part1())