import SFT.Chemistry.RamanTransitionIntensity
import Lean
open SFT.Host SFT.Host.Canonical SFT.Physics.CapabilityValues SFT.Chemistry.NMRChemicalShift SFT.Chemistry.RamanTransitionIntensity
namespace NMRCases
abbrev V := SFT.Host.Canonical.Value
def field (j : Lean.Json) (k : String) := j.getObjVal? k
def labelInput (j : Lean.Json) : Except String HeldLabel := do
 let xs ← j.getArr?
 heldLabel (← xs[0]!.getStr?) (← xs[1]!.getStr?)
def ratInput (j : Lean.Json) : Except String Rat := do
 let xs ← j.getArr?
 pure (mkRat (← xs[0]!.getInt?) (← xs[1]!.getNat?))
def magnitudeInput (j : Lean.Json) : Except String Magnitude := do
 if j==.null then pure .emptyOne else
  match j with
  | .arr _ => pure (.fraction (← ratInput j))
  | .obj _ => pure (.otherEmptyOne (← j.getObjValAs? String "identity"))
  | .str _ | .num _ | .bool _ | .null => pure .invalid
def labelValue (x : HeldLabel) : V := .object [("family",.text x.family),("label",.text x.label)]
def ratValue (q : Rat) : V := .object [("numerator",.integer q.num),("denominator",.integer q.den)]
def magnitudeValue : Magnitude → V
 | .fraction q => ratValue q
 | .emptyOne => .object [("identity",.text "empty-One")]
 | .otherEmptyOne x => .object [("identity",.text x)]
 | .invalid => .null
def recordInput (j : Lean.Json) : Except String LineRecord := do
 SFT.Chemistry.RamanTransitionIntensity.makeRecord (← field j "carrier" >>= labelInput) (← field j "initial" >>= labelInput)
  (← field j "final" >>= labelInput) (← field j "polarizability" >>= labelInput) (← field j "side" >>= labelInput)
  (← field j "shift" >>= magnitudeInput) (← field j "intensity" >>= magnitudeInput)
  (← field j "condition" >>= labelInput) (← field j "unit" >>= labelInput) (← field j "position" >>= Lean.Json.getNat? >>= count)
def recordValue (r : LineRecord) : V := .object [
 ("molecular_carrier",labelValue r.molecularCarrier),("initial_state",labelValue r.initialState),("final_state",labelValue r.finalState),
 ("polarizability_relation",labelValue r.polarizabilityRelation),("scattering_side",labelValue r.scatteringSide),
 ("shift_magnitude",magnitudeValue r.shiftMagnitude),("intensity_ratio",magnitudeValue r.intensityRatio),
 ("condition",labelValue r.condition),("unit",labelValue r.unit),("position",.object [("value",.integer r.position.value)])]
def runCase (j : Lean.Json) : Except String V := do
 let kind ← field j "kind" >>= Lean.Json.getStr?
 if kind=="scattering" then
  let (side,shift) ← exactScatteringRelation (← field j "incident" >>= ratInput) (← field j "scattered" >>= ratInput)
  pure (.array [labelValue side,magnitudeValue shift])
 else if kind=="intensity" then
  pure (ratValue (exactRelativeIntensity (← field j "events" >>= Lean.Json.getNat? >>= count) (← field j "reference" >>= Lean.Json.getNat? >>= count)))
 else
  let rows ← field j "rows" >>= Lean.Json.getArr? >>= fun xs=>xs.toList.mapM recordInput
  pure (.array ((← completeRamanVector rows).map recordValue))
def main : IO Unit := do
 let raw ← IO.FS.readFile "work/raman2025_core_inputs.json"
 let cases ← IO.ofExcept (Lean.Json.parse raw >>= Lean.Json.getArr?)
 for j in cases do
  let out : V := match runCase j with | .ok value => .object [("ok",value)] | .error message => .object [("error",.text message)]
  IO.println (Canonical.render out)
end NMRCases
def main := NMRCases.main
