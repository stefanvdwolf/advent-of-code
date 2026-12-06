import std/sequtils
import std/strutils
import std/sugar

type Color {.pure.} = enum
  unknown = "?"
  red = "r"
  orange = "o"
  yellow = "y"
  green = "g"
  blue = "b"
  violet = "v"

const barcodes = collect:
  for line in staticRead("../inputs/202604.txt").strip().splitLines():
    collect:
      for ch in line:
        parseEnum[Color]($ch)

const total = collect:
  for barcode in barcodes:
    for color in barcode:
      color

func shortest(barcode: seq[Color]): int =
  for len in 1 .. barcode.len:
    var buckets = newSeq[Color](len)

    block check:
      for i, color in barcode.pairs:
        if color == Color.unknown:
          continue # Unknown colors accept any other color so they are always correct.

        let index = i mod len
        let current = buckets[index]
        if current == Color.unknown:
          buckets[index] = color
        elif current != color:
          break check

      return len
  return barcode.len

echo barcodes.foldl(a + shortest(b), 0)
echo shortest(total)
