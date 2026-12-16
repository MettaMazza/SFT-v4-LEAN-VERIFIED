import Lean
import LeanExport.Parse
open Lean
def readExport (p : String) := do
  let h ← IO.FS.Handle.mk p .read
  LeanExport.parseStream (IO.FS.Stream.ofHandle h)
partial def clean (e : Expr) : Expr :=
  match e with
  | .mdata _ b => clean b
  | .letE n d v b _ => .letE n (clean d) (clean v) (clean b) false
  | .app f a => .app (clean f) (clean a)
  | .forallE n d b i => .forallE n (clean d) (clean b) i
  | .lam n d b i => .lam n (clean d) (clean b) i
  | .proj n j b => .proj n j (clean b)
  | _ => e
def main : IO Unit := do
  initSearchPath (← findSysroot)
  let mod := `SFT.Applications.Discovery.FloatText
  let env ← importModules #[{module := mod}] {}
  let orig ← readExport "../0017aFloat/model.ndjson"
  for label in ["trial3","safe19","total21"] do
    let b ← readExport (label ++ "/model.ndjson")
    let mut same := 0
    let mut aliases := 0
    let mut proofs := 0
    let mut inlineCount := 0
    for (n,c) in env.constants.toList do
      if let some i := env.getModuleIdxFor? n then
        if env.header.moduleNames[i.toNat]! == mod then
          let some d := b.constMap[n]? | do
            unless (label == "trial3" && n.isInternal) || (label == "safe19" && c.isPartial) do
              throw <| IO.userError s!"missing {n}"
            continue
          unless clean c.type == d.type && c.levelParams == d.levelParams && !d.isPartial && !d.isUnsafe do
            throw <| IO.userError s!"signature {n}"
          if c.isPartial then
            unless n == n.getPrefix ++ `_unsafe_rec && d.value? == some (mkConst n.getPrefix) do
              throw <| IO.userError s!"wrong alias {n}"
            aliases := aliases+1
          else
            unless (c.value? (allowOpaque := true)).map clean == d.value? (allowOpaque := true) do
              throw <| IO.userError s!"changed {n}"
            same := same+1
    for (n,d) in b.constMap do
      if let .axiomInfo _ := d then throw <| IO.userError s!"axiom {n}"
      let some c := orig.constMap[n]? | continue
      unless c.type == d.type && c.levelParams == d.levelParams do throw <| IO.userError s!"type {n}"
      if c.value? (allowOpaque := true) != d.value? (allowOpaque := true) then
        if n == `Nat.instOrOp then
          let v := c.value?.get!.replace fun e => if e.isConstOf `Nat.lor then orig.constMap[`Nat.lor]!.value? else none
          unless d.value? == some v do throw <| IO.userError "delta mismatch"
          inlineCount := inlineCount+1
        else
          unless c.isTheorem && d.isTheorem && [`Nat.bitwise_rec_lemma,`Nat.or_lt_two_pow,`BitVec.shiftLeftZeroExtend._proof_1].contains n do
            throw <| IO.userError s!"unexpected change {n}"
          proofs := proofs+1
    unless proofs == 3 && inlineCount == 1 && same == (if label == "trial3" then 17 else 19) && aliases == (if label == "total21" then 2 else 0) do
      throw <| IO.userError "unexpected counts"
    IO.println s!"{label} unchanged={same} totalAliases={aliases} libraryProofs={proofs} delta={inlineCount} axioms=0"
