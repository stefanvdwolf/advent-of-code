import std/sequtils
import std/strutils

type Color {.pure.} = enum
  red = "r"
  orange = "o"
  yellow = "y"
  green = "g"
  blue = "b"
  violet = "v"

const max = ord(Color.high) + 1

const program = staticRead("../inputs/202602.txt")
  .strip()
  .mapIt(parseEnum[Color]($it))

func distance(source: Color, to: Color): int =
  if source == to:
    return max
  return (ord(to) - ord(source) + max) mod max

func total(program: seq[Color]): int =
  var current = Color.red
  for instruction in program:
    result += distance(current, instruction)
    current = instruction

func optimized(program: seq[Color]): seq[Color] =
  var remaining = program
  var current = Color.red
  while remaining.len > 0:
    var best = remaining[0]
    for color in remaining:
      if distance(current, color) > distance(current, best):
        best = color

    # Found the best result. Instead of just adding it, lets add all the
    # matching colors as going from the same color would always be the furthest
    result.add(remaining.filterIt(it == best))
    remaining.keepItIf(it != best)
    current = best

echo total(program)
echo total(optimized(program))
