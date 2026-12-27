#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT HUP INT TERM
swiftc -module-cache-path "$tmp/cache" Memorize/Memorize/MemoryGame.swift tests/MemoryGameTests.swift -o "$tmp/test-model"
"$tmp/test-model"
