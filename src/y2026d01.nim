import std/sequtils
import std/strutils
import std/tables
import std/math

const ids = staticRead("../inputs/202601.txt")
        .strip()
        .splitLines()
        .map(parseInt)

var counts = ids.toCountTable()

counts.sort()

let values = counts.keys.toSeq()

echo values[0 ..< min(3, counts.len)]
  .prod()

echo values[max(0, counts.len - 3) .. ^1]
  .prod()
