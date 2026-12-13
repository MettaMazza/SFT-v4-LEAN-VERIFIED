import Lean
open Lean Elab Command

/-- Sweep declarations by their defining module, including private names and
compiler auxiliaries. Generated runtime recursors and constructor injection
equalities are retained in the inventory and labelled separately; their use
by an audited declaration is still covered by transitive collectAxioms. -/
def auditModuleDeclarations (modules : Array Name) : CommandElabM Json := do
 let env := (← getEnv).setExporting false
 let mut rows : Array Json := #[]
 for (name, info) in env.constants.toList do
  let some idx := env.getModuleIdxFor? name | continue
  let moduleName := env.header.moduleNames[idx.toNat]!
  unless modules.contains moduleName do continue
  let generatedAux := match name with
   | .str parent "_unsafe_rec" =>
     match env.find? parent with
     | some (.defnInfo d) => match d.safety with | .safe => true | _ => false
     | some (.opaqueInfo d) => !d.isUnsafe
     | _ => false
   | .str parent "injEq" => env.isConstructor parent
   | _ => false
  let axioms ← collectAxioms name
  let kind := match info with
   | .axiomInfo _ => "axiom" | .defnInfo _ => "definition"
   | .thmInfo _ => "theorem" | .opaqueInfo _ => "opaque"
   | .inductInfo _ => "inductive" | .ctorInfo _ => "constructor"
   | .recInfo _ => "recursor" | .quotInfo _ => "quotient"
  rows := rows.push <| Json.mkObj [
   ("name", toJson name.toString), ("module", toJson moduleName.toString),
   ("kind", toJson kind), ("generated_auxiliary", toJson generatedAux), ("unsafe", toJson info.isUnsafe),
   ("partial", toJson info.isPartial),
   ("axioms", toJson (axioms.map Name.toString))]
 return Json.arr rows
