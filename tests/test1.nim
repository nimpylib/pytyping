
import std/unittest

import pytyping

suite "optional_obj public APIs":
  test "newOptionalObj with value and predicates":
    let x = newOptionalObj(42)
    check x.isSome
    check not x.isNone

  test "newOptionalObj empty and predicates":
    let x = newOptionalObj[int]()
    check x.isNone
    check not x.isSome

  test "`is` and `==` with NoneType":
    let someObj = newOptionalObj("hello")
    let noneObj = newOptionalObj[string]()
    check someObj != None
    check noneObj == None

  test "unsafeGet converter":
    let someObj = newOptionalObj(7)
    let value: int = someObj
    check value == 7

  test "unsafeGet asserts for None":
    let noneObj = newOptionalObj[int]()
    expect AssertionDefect:
      discard unsafeGet(noneObj)

  test "unsafeToNone converter":
    let noneObj = newOptionalObj[int]()
    let _: typeof(None) = noneObj
    check true

  test "unsafeToNone asserts for Some":
    let someObj = newOptionalObj(1)
    expect AssertionDefect:
      discard unsafeToNone(someObj)

