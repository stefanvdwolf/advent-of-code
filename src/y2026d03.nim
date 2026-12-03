import std/sequtils
import std/strutils
import std/sets
import std/sugar
import std/enumerate

import ./common/vec
import ./common/combinations

const points = collect:
  for r, line in pairs(staticRead("../inputs/202603.txt").strip().splitLines()):
    for c, ch in line:
      if ch == '#':
        initVec(c, r)

let map = points.toHashSet()

var p1 = 0
var p2 = 0

for (v1, v2) in map.toSeq.combinations:
  let dx = v2.x - v1.x
  let dy = v2.y - v1.y

  let isAxisAligned = dx == 0 or dy == 0

  if initVec(v1.x - dy, v1.y + dx) in map and initVec(v2.x - dy, v2.y + dx) in map:
    p2 += 1
    if isAxisAligned:
      p1 += 1
  if initVec(v1.x + dy, v1.y - dx) in map and initVec(v2.x + dy, v2.y - dx) in map:
    p2 += 1
    if isAxisAligned:
      p1 += 1

echo p1 div 4
echo p2 div 4
