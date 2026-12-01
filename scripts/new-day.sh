#!/usr/bin/env bash
# Usage: scripts/new-day.sh <day>
# Creates dayNN.swift from the template, plus empty input files.
# If AOC_SESSION is set (your adventofcode.com session cookie), also downloads your input.
set -euo pipefail

if [[ $# -ne 1 || ! $1 =~ ^[0-9]+$ ]]; then
  echo "usage: $0 <day>" >&2
  exit 64
fi

cd "$(dirname "$0")/.."
day=$((10#$1))
nn=$(printf '%02d' "$day")
file="day$nn.swift"

if [[ -e $file ]]; then
  echo "$file already exists, not overwriting" >&2
else
  sed "s/DAY_NUMBER/$nn/g" scripts/template.swift > "$file"
  chmod +x "$file"
  echo "created $file"
fi

# Register the day in Package.swift so editors and `swift run` know about it.
if [[ -f Package.swift ]] && ! grep -q "\"day$nn\"" Package.swift; then
  sed -i '' "s|^\( *\)// new-day.sh inserts new days above this line|\1\"day$nn\",\\
&|" Package.swift
  echo "added day$nn to Package.swift"
fi

touch "inputs/day$nn.example.txt"

input="inputs/day$nn.txt"
if [[ -s $input ]]; then
  echo "$input already has content"
elif [[ -e $input && -z ${AOC_SESSION:-} ]]; then
  echo "$input exists but is empty (paste your input, or set AOC_SESSION to download it)"
elif [[ -n ${AOC_SESSION:-} ]]; then
  curl --fail --silent --show-error \
    --cookie "session=$AOC_SESSION" \
    --user-agent "${AOC_USER_AGENT:-adventofcode2026 new-day.sh}" \
    "https://adventofcode.com/2026/day/$day/input" -o "$input"
  echo "downloaded $input"
else
  touch "$input"
  echo "created empty $input (paste your input, or set AOC_SESSION to download it)"
fi
