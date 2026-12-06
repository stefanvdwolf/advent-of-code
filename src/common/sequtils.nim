iterator combinations*[T](s: openArray[T]): (T, T) =
  for i in 0 ..< s.len:
    for j in i + 1 ..< s.len:
      yield (s[i], s[j])
