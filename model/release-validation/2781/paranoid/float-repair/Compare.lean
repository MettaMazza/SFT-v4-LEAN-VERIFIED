import Lean
import LeanExport.Parse
open Lean
def readExport (p : String) := do
  let h ← IO.FS.Handle.mk p .read
  LeanExport.parseStream (IO.FS.Stream.ofHandle h)
def main : IO Unit := do
  let a ← readExport "../0017aFloat/model.ndjson"
  let b ← readExport "trial2/model.ndjson"
  let mut seen := 0
  let mut changes := 0
  let mut shared := 0
  for (n,c) in a.constMap do
    let project := (`SFT).isPrefixOf n
    let some d := b.constMap[n]? | do
      if project then throw <| IO.userError s!"missing {n}"
      continue
    shared := shared+1
    if c.type != d.type || c.levelParams != d.levelParams then throw <| IO.userError s!"signature {n}"
    if c.value? (allowOpaque := true) != d.value? (allowOpaque := true) then
      unless [`Nat.bitwise_rec_lemma,`Nat.or_lt_two_pow,`BitVec.shiftLeftZeroExtend._proof_1].contains n && c.isTheorem && d.isTheorem do
        throw <| IO.userError s!"value {n}"
      IO.println s!"theorem re-proved {n}"
      changes := changes + 1
    if (`SFT.Applications.Discovery.FloatText).isPrefixOf n then
      seen := seen+1
      IO.println s!"unchanged {n}"
  for (n,c) in b.constMap do
    if let .axiomInfo _ := c then throw <| IO.userError s!"axiom {n}"
    if (`SFT).isPrefixOf n && !a.constMap.contains n then throw <| IO.userError s!"extra {n}"
  unless changes == 3 do throw <| IO.userError "unexpected changes"
  IO.println s!"shared {shared} FloatText {seen} re-proved {changes}"
