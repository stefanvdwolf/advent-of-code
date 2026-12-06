iterator digits*(n: int): int =
  ## Yields the decimal digits of `n` from least significant (rightmost)
  ## to most significant (leftmost).
  ##
  ## Yields nothing when `n == 0`.
  runnableExamples:
    import std/sequtils
    doAssert toSeq(1234.digits) == @[4, 3, 2, 1]
    doAssert toSeq(0.digits).len == 0

  var x = n
  while x > 0:
    yield x mod 10
    x = x div 10

proc replace*(source: int, origin: int, replacement: int): int =
  ## Replaces every occurrence of the single digit `origin` in `source`
  ## with `replacement`.
  ##
  ## Both `origin` and `replacement` are expected to be single digits (`0..9`).
  runnableExamples:
    doAssert replace(1213, 1, 9) == 9293
    doAssert replace(105, 1, 0) == 5

  doAssert(origin < 10)
  doAssert(replacement < 10)

  var at = 1
  for digit in source.digits:
    let d =
      if digit == origin:
        replacement
      else: digit

    result += d * at
    at *= 10
