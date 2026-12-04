import Foundation

let inputPath = CommandLine.arguments.dropFirst().first ?? "inputs/day03.txt"

guard let raw = try? String(contentsOfFile: inputPath, encoding: .utf8)
else { exit(1) }

let input = raw.trimmingCharacters(in: .newlines)
let lines = input.split(separator: "\n", omittingEmptySubsequences: false)
let size = lines.count

var trees = [(x: Int, y: Int)]()
// Build a map of all co-ordinates of '#' trees
for (y, line) in lines.enumerated() {
  for (x, char) in line.enumerated() {
    if char == "#" {
      trees.append((x, y))
    }
  }
}

for (x, y) in trees {
  let possSizes = min(size - x, size - y)
  for poss in 1...possSizes {
    let tr = (x + poss, y)
    let bl = (x, y + poss)
    let br = (x + poss, y + poss)
    // if [tr, bl, br].allSatisfy({
    //   x, y in trees.first({ i in i.x == x && i.y == y  }) !== nil }) {

    //   }
  }
}



// print(
//   "The first few trees are at co-ordinates "
//     + trees.map({ c in "(\(c.x), \(c.y))" }).prefix(10).joined(separator: ", "))

//
