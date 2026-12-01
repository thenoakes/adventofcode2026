// swift-tools-version: 6.0
//
// This file exists so editors (VS Code with the Swift extension, or Xcode) give full code
// completion and error checking. Each day is still one standalone file in the repo root.
//
// Run a day as a plain script:      swift -O day01.swift
// or through the package:           swift run -c release day01
//
// scripts/new-day.sh adds each new day to the list below.

import Foundation
import PackageDescription

let days = [
    "day01",
    // new-day.sh inserts new days above this line
]

// Every other file and folder in the repo root, so each target compiles only its own day file.
let root = URL(fileURLWithPath: #filePath).deletingLastPathComponent().path
let rootEntries = ((try? FileManager.default.contentsOfDirectory(atPath: root)) ?? [])
    .filter { !$0.hasPrefix(".") }

let package = Package(
    name: "AdventOfCode2026",
    platforms: [.macOS(.v14)],
    targets: days.map { day in
        .executableTarget(
            name: day,
            path: ".",
            exclude: rootEntries.filter { $0 != "\(day).swift" },
            sources: ["\(day).swift"]
        )
    },
    // Swift 5 mode matches what `swift day01.swift` uses, so both ways behave the same.
    swiftLanguageModes: [.v5]
)
