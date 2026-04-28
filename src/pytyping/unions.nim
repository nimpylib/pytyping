
import std/macros

#[
const Union* = (distinct char)(0)
#type Union* = typeof(distinct char)
macro `[]`*(t: typeof Union, v: varargs[typedesc]): untyped = nestList(bindSym"or", v)
]#

macro Union*(pack: untyped): typedesc =
  expectKind pack, nnkBracket
  result = pack[^1]
  for i in countdown(pack.len - 2, 0):
    result = infix(pack[i], "|", result)


when isMainModule:
  type A = (Union [int, float])
  proc f(A: (Union [int, float]))  = discard
  static: assert 1 is A
  static: assert compiles f(1)

