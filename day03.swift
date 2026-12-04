import Foundation

let inputPath = CommandLine.arguments.dropFirst().first ?? "inputs/day03.txt"

guard let raw = try? String(contentsOfFile: inputPath, encoding: .utf8)
else { exit(1) }

let input = raw.trimmingCharacters(in: .newlines)
let lines = input.split(separator: "\n", omittingEmptySubsequences: false)
let size = lines.count

struct Coord: Hashable {
  let x: Int
  let y: Int
}

let trees = Set(
  lines.enumerated().flatMap({
    y, line in
    // Loving compactMap, why doesn't ts have this?!
    line.enumerated().compactMap({
      x, char in char == "#" ? Coord(x: x, y: y) : nil
    })
  }))

struct Square: Hashable {
  let tl: Coord
  let tr: Coord
  let bl: Coord
  let br: Coord
  var coords: [Coord] { [tl, tr, bl, br] }
}

func part1() -> Int {
  let squares = Set(
    trees.flatMap({
      tl in
      // Tree is 'top left' - iterate through increasing sizes of 
      // squares and check corners against the set of trees
      let maxLength = min(size - tl.x, size - tl.y)
      return (1...maxLength).compactMap({
        sideLength in
        let sq = Square(
          tl: tl,
          tr: Coord(x: tl.x + sideLength, y: tl.y),
          bl: Coord(x: tl.x, y: tl.y + sideLength),
          br: Coord(x: tl.x + sideLength, y: tl.y + sideLength)
        )
        return sq.coords.allSatisfy(trees.contains) ? sq : nil
      })

    })
  )

  return squares.count
}

print("Part 1:", part1())
