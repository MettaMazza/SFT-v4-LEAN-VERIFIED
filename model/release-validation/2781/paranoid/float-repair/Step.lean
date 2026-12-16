import Lean
open Lean Elab Term
elab "rawStep" : term => do
  let v := (← getConstInfo `Nat.bitwise._unary).value?.get!
  let t := v.bindingBody!.getAppArgs.back!
  return t.instantiate1 (mkConst ``Bool.or)
def step := rawStep
#print step
