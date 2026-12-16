import Lean
open Lean Elab Command

/-- Index the declarations once for a group of modules imported together. -/
def checkBatch (modules : Array Name) (dir : System.FilePath) : CommandElabM Unit := do
  let env := (← getEnv).setExporting false
  let mut owned : Std.HashMap Nat (Array Name) := {}
  for modName in modules do
    let some index := env.header.moduleNames.idxOf? modName | throwError "missing import {modName}"
    owned := owned.insert index #[]
  for (name, _) in env.constants.toList do
    if let some index := env.getModuleIdxFor? name then
      owned := owned.modify index.toNat (·.push name)
  let mut failed := #[]
  for modName in modules do
    let index := env.header.moduleNames.idxOf modName
    let some names := owned.get? index | throwError "missing module index for {modName}"
    let mut violations := #[]
    for name in names do
      let ax ← collectAxioms name
      unless ax.isEmpty do
        violations := violations.push (Json.mkObj [("name", toJson name.toString),
          ("axioms", toJson (ax.map Name.toString))])
    let result := Json.mkObj [("module", toJson modName.toString),
      ("declarations", toJson names.size), ("violations", Json.arr violations)]
    IO.FS.writeFile (dir / (modName.toString ++ ".json")) result.compress
    unless violations.isEmpty do failed := failed.push modName
  unless failed.isEmpty do throwError "declarations with axiom dependencies in {failed}"
