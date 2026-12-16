import LeanExport.Basic
open Lean
def main (args : List String) : IO Unit := do
  let inventory :: ledger :: roots := args | throw <| IO.userError "expected inventory, ledger, roots"
  if roots.isEmpty then throw <| IO.userError "missing roots"
  initSearchPath (← findSysroot)
  let names := roots.toArray.map String.toName
  let env ← importModules (((#[`HasOwner] ++ names).push `ReplayBase).map fun n => { module := n }) {}
  let target := `SFT.Mathematics.ProbabilityIndependence
  let i := env.header.moduleNames.idxOf target
  let extra := `SFT.Mathematics.DiscreteObjects.has.congr_simp
  let orig := env.header.moduleData[i]!.constNames
  unless orig.size == 40 && orig.contains extra do throw <| IO.userError "unexpected original scope"
  for n in orig do
    let some idx := env.getModuleIdxFor? n | throw <| IO.userError "missing name"
    let owner := env.header.moduleNames[idx.toNat]!
    unless owner == (if n == extra then `HasOwner else target) do throw <| IO.userError "unexpected owner"
    IO.eprintln s!"{n} {owner}"
  let mut project : Std.HashSet Name := {}
  for line in (← IO.FS.lines inventory) do
    project := project.insert line.toName
  if project.size != 20281 then throw <| IO.userError "incomplete inventory"
  let mut counts : Std.HashMap Nat Nat := {}
  for i in [:env.header.moduleNames.size] do
    if names.contains env.header.moduleNames[i]! then counts := counts.insert i 0
  for n in names do
    unless project.contains n && env.header.moduleNames.contains n do
      throw <| IO.userError s!"missing {n}"
  let mut cs := #[]
  for (c,_) in env.constants.toList do
    if let some idx := env.getModuleIdxFor? c then
      if counts.contains idx.toNat then
        counts := counts.modify idx.toNat (· + 1)
        if !c.isInternal then cs := cs.push c
  IO.FS.writeFile ledger (String.join <| counts.toList.map fun (i,n) => s!"{env.header.moduleNames[i]!} {n}\n")
  LeanExport.dumpEnv env (some ([`SFT.Mathematics.DiscreteObjects.has.congr_simp, `SFT.Mathematics.DiscreteObjects.hasCongrReplay, `ReplayPrimitives1292505, ``Nat, ``Char.ofNat, ``String.ofList] ++ cs.toList))
