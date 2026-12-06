import std/sequtils
import std/strutils
import std/sugar
import std/strscans
import std/strformat
import std/sets
import std/math
import std/deques

import "./common/intutils"

type
  Button* = object
    case
    of Backspace: discard
    of Octal: discard
    of Append: appender: int
    of Multiply: multiplier: int
    of Divide: divider: int
    of Replace: origin, replacement: int

func press(self: Button, value: int): int =
  case self
  of Backspace:
    value div 10
  of Append(appender):
    value * 10 + appender
  of Multiply(multiplier):
    if value == 0:
      multiplier
    else:
      value * multiplier
  of Divide(divider):
    value div divider
  of Octal:
    fmt"{value:o}".parseInt()
  of Replace(origin, replacement):
    if value == 0:
      replacement
    else:
      value.replace(origin, replacement)

func parseButton*(s: string): Button =
  var n, j: int
  if s == "[bksp]":
    Backspace()
  elif s == "[oct]":
    Octal()
  elif s.scanf("[$i]", n):
    Append(appender: n)
  elif s.scanf("[*$i]", n):
    Multiply(multiplier: n)
  elif s.scanf("[/$i]", n):
    Divide(divider: n)
  elif s.scanf("[$i->$i]", n, j):
    Replace(origin: n, replacement: j)
  else:
    raise newException(ValueError, "Invalid button token: " & s)

const buttons = collect:
  for line in staticRead("../inputs/202605.txt").strip().split():
    line.parseButton()

type
  Microwave = object
    buttons: seq[Button]
    maxDisplayValue: int = int.high

func press(self: Microwave, presses: int = int.high): int =
  var seen = initHashSet[int]()
  var queue = [(value: 0, depth: 0)].toDeque

  while queue.len > 0:
    let (curr, depth) = queue.popLast()

    if depth == presses:
      continue

    for button in self.buttons:
      let nextVal = button.press(curr)
      if nextVal <= self.maxDisplayValue and nextVal notin seen:
        seen.incl(nextVal)
        queue.addLast((nextVal, depth + 1))

  seen.toSeq().sum()

echo Microwave(buttons: buttons).press(3)
echo Microwave(buttons: buttons, maxDisplayValue: 9999).press()
