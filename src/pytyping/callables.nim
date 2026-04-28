

import std/macros


macro Callable*(TR): typedesc =
  ## .. hint::
  ##   Currently it's `ProcCallable`, meaning we only accept proc type as this Callable, because:
  ##
  ## 1. in Nim unless `{.experimental: "callOperator".}` is enabled, only proc is callable.
  ## 2. I've tried to declare `Callable[T: openArray[typedesc], R] = concept ...` but it just cannot matched proc

  #T: openArray[typedesc], R
  let
    T = TR[0]
    R = TR[1]
  # let argsT = newNimNode nnkArgList
  let argDefs = nnkFormalParams.newTree R
  for i, t in T:
    let a = newIdentDefs(ident("a" & $i), t)
    # argsT.add a
    argDefs.add a

  #result = quote do: proc (`argsT`): `R`
  result = nnkProcTy.newTree argDefs
  result.add newEmptyNode()

when isMainModule:
  type
    A = Callable [[int, float], bool]
  static:
    assert (proc (a: int, b: float): bool = discard) is A
