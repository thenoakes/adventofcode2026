import Foundation

let inputPath = CommandLine.arguments.dropFirst().first ?? "inputs/day01.txt"

guard let raw = try? String(contentsOfFile: inputPath, encoding: String.Encoding.utf8)
else { exit(1) }

let input = raw.trimmingCharacters(in: CharacterSet.newlines)
let lines = input.split(separator: "\n", omittingEmptySubsequences: false)

// Unsorted dictionary of [value: frequency]
let counts = Dictionary(
  lines.map { x in (x, 1) },
  uniquingKeysWith: +
)

let ordered = counts.sorted { (a, b) in a.value > b.value }

func productReducer(acc: Int, next: (key: String.SubSequence, value: Int)) -> Int {
  if let nextVal = Int(next.key) { acc * nextVal } else { 1 }
}

func part1() -> Int {
  ordered.prefix(3).reduce(1, productReducer)
}

func part2() -> Int {
  ordered.suffix(3).reduce(1, productReducer)
}

print("Part 1:", part1())
print("Part 2:", part2())
