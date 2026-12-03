type Vec = object
  x*: int
  y*: int

func initVec*(x, y: int): Vec = Vec(x: x, y: y)

func `+`*(a, b: Vec): Vec = initVec(a.x + b.x, a.y + b.y)
func `-`*(a, b: Vec): Vec = initVec(a.x - b.x, a.y - b.y)
func `*`*(a: Vec, s: int): Vec = initVec(a.x * s, a.y * s)
func `*`*(s: int, a: Vec): Vec = initVec(a.x * s, a.y * s)
func `-`*(a: Vec): Vec = initVec(-a.x, -a.y)

proc `+=`*(a: var Vec, b: Vec) =
  a.x += b.x
  a.y += b.y

proc `-=`*(a: var Vec, b: Vec) =
  a.x -= b.x
  a.y -= b.y

  # TODO: Remove from cmmit
# iterator neighbors4(v: Vec): Vec =
#   for dir in Cardinals:
#     yield v + dir
# #
# iterator neighbors8(v: Vec): Vec =
#   for dir in AllDirs:
#     yield v + dir
