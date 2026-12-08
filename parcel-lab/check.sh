#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
if command -v rustc >/dev/null; then
  rustc --test margin.rs -o "$tmp/margin-test"
  "$tmp/margin-test"
else echo "SKIP Rust: rustc missing"; fi
if command -v g++ >/dev/null; then
  g++ -std=c++17 -Wall -Wextra -Werror break_even.cpp -o "$tmp/break_even"
  test "$("$tmp/break_even" 800 130 70 0.2 50)" = "1042.50"
else echo "SKIP C++: g++ missing"; fi
if command -v javac >/dev/null && command -v java >/dev/null; then
  javac -d "$tmp" ParcelWeight.java
  test "$(java -cp "$tmp" ParcelWeight 30 20 10 0.8 5000)" = "1.5"
else echo "SKIP Java: JDK missing"; fi
if command -v kotlinc >/dev/null && command -v java >/dev/null; then
  kotlinc DispatchSummary.kt -include-runtime -d "$tmp/dispatch.jar"
  test "$(printf 'delivered\nreturned\ndelivered\n' | java -jar "$tmp/dispatch.jar")" = "$(printf 'delivered\t2\nreturned\t1')"
else echo "SKIP Kotlin: compiler or Java missing"; fi
if command -v tsc >/dev/null && command -v node >/dev/null; then
  tsc --strict --target ES2020 --module commonjs --outDir "$tmp" tracking.ts
  node - "$tmp/tracking.js" <<'NODE'
const assert = require("node:assert/strict");
const {validateTimeline} = require(process.argv[2]);
assert.deepEqual(validateTimeline([{status:"created",timestamp:"2026-01-01T00:00:00Z"},{status:"dispatched",timestamp:"2026-01-02T00:00:00Z"}]), []);
assert.equal(validateTimeline([{status:"created",timestamp:"2026-01-01T00:00:00Z"},{status:"delivered",timestamp:"2026-01-02T00:00:00Z"}]).length,1);
NODE
else echo "SKIP TypeScript: tsc or Node missing"; fi
if command -v sqlite3 >/dev/null; then
  sqlite3 :memory: < dispatch.sql | grep -Fx 'delivered|1|130000|13000'
else echo "SKIP SQL: sqlite3 missing"; fi
echo "Available smoke tests passed."
