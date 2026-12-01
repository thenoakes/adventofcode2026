#!/usr/bin/env -S swift -O
// Advent of Code 2026 — Day DAY_NUMBER
//
// Run from the repo root:
//   swift -O dayDAY_NUMBER.swift                          uses inputs/dayDAY_NUMBER.txt
//   swift -O dayDAY_NUMBER.swift inputs/dayDAY_NUMBER.example.txt
//   ./dayDAY_NUMBER.swift                                 same as the first line, via the shebang

import Foundation

// MARK: - Input

let inputPath = CommandLine.arguments.dropFirst().first ?? "inputs/dayDAY_NUMBER.txt"

guard let raw = try? String(contentsOfFile: inputPath, encoding: .utf8) else {
    print("Could not read \(inputPath)")
    exit(1)
}

/// The whole input, without the trailing newline.
let input = raw.trimmingCharacters(in: .newlines)

/// One entry per line. Empty lines are kept, so blank-line-separated sections still work.
let lines = input.split(separator: "\n", omittingEmptySubsequences: false)

// MARK: - Part 1

func part1() -> Int {
    return 0
}

// MARK: - Part 2

func part2() -> Int {
    return 0
}

// MARK: - Run

print("Part 1:", part1())
print("Part 2:", part2())
