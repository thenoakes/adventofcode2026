# Advent of Code 2026 — Swift

One self-contained Swift file per day, run directly with the `swift` command. No package, no build step.

```
day01.swift            your solution for day 1
day02.swift
...
inputs/day01.txt       your puzzle input (git-ignored)
inputs/day01.example.txt   the example from the puzzle text (git-ignored)
scripts/template.swift starting point for each day
scripts/new-day.sh     creates dayNN.swift + input files
```

## Start a day

```bash
scripts/new-day.sh 1
```

This creates `day01.swift`, `inputs/day01.txt` and `inputs/day01.example.txt`. Paste your input and the puzzle's example into those two files.

To have the script download your input instead, set your adventofcode.com session cookie (browser dev tools → Application → Cookies → `session`):

```bash
export AOC_SESSION=your-cookie-value
```

## Run a day

Always run from the repo root, because input paths are relative to where you run the command.

```bash
swift -O day01.swift
```

```bash
swift -O day01.swift inputs/day01.example.txt
```

The template has a shebang line (`#!/usr/bin/env -S swift -O`), so this works too:

```bash
./day01.swift
```

### What `-O` does

`swift file.swift` compiles the file in memory and runs it straight away. Without `-O` the code is unoptimised, which is fine for most days but can be 5–50x slower on heavy puzzles. `-O` costs a little more compile time and is almost always worth it.

For a really slow day, compile a proper binary and run that:

```bash
swiftc -O day01.swift -o .build/day01 && .build/day01
```

Leave `-O` off while debugging if you want overflow traps and assertions to be as strict as possible. `-O` still traps on overflow; `-Ounchecked` does not.

## What the template gives you

- `input`: the whole file as a `String`, trailing newline removed.
- `lines`: `[Substring]`, one per line, blank lines kept.
- `part1()` / `part2()`: empty functions returning `Int`. Change the return type to `String` when a puzzle wants text.

## Input parsing cheat sheet

General Swift techniques, not tied to any puzzle.

```swift
// A Substring is a view into the original String. Most String methods work on it.
// Convert with String(sub) when you need to store it long-term or pass it where String is required.

// Numbers
let n = Int("42")!                       // Int(...) returns Int? because parsing can fail
let nums = lines.map { Int($0)! }        // one number per line

// Splitting a line
let parts = "a: 1 2 3".split(separator: ": ")       // ["a", "1 2 3"]
let words = "1 2   3".split(separator: " ")         // ["1", "2", "3"] (empty pieces dropped)
let values = words.compactMap { Int($0) }           // [1, 2, 3], skips anything that isn't a number

// Sections separated by a blank line
let sections = input.split(separator: "\n\n")       // works because `input` is a String

// Character grid
let grid = lines.map { Array($0) }                  // [[Character]]
let height = grid.count, width = grid[0].count
let c = grid[2][5]                                  // row 2, column 5

// Characters
let ch: Character = "7"
ch.wholeNumberValue                                 // Optional(7)
ch.isNumber; ch.isLetter

// Strings can't be indexed with Int. Convert to an Array first:
let chars = Array("hello")                          // [Character]
chars[1]                                            // "e"

// Regex. Use the #/.../# form: plain /.../ literals need an extra compiler flag
// when running a script with `swift file.swift`.
if let m = "x=12, y=-3".firstMatch(of: #/x=(-?\d+), y=(-?\d+)/#) {
    let x = Int(m.1)!, y = Int(m.2)!
}
```

## Editor support (Package.swift)

`Package.swift` is only there for editors. It makes each `dayNN.swift` its own executable target, so VS Code (with the Swift extension) or Xcode gives full code completion, jump-to-definition and error checking. Open the repo root folder in VS Code.

Each day is still one standalone file: days can't see each other's code, and `swift -O day01.swift` works exactly as before. You can also run through the package:

```bash
swift run -c release day01
```

```bash
swift run -c release day01 inputs/day01.example.txt
```

`scripts/new-day.sh` adds each new day to the `days` list in `Package.swift`. If you create a day file by hand, add its name there yourself. The list is written out by hand on purpose: SwiftPM caches the manifest and only re-reads it when the file's text changes, so finding day files automatically would miss new ones.

`Package.swift` uses Swift 5 language mode, which is what `swift file.swift` uses, so both ways of running behave the same.
