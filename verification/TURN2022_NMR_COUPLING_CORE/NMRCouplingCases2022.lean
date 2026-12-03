import SFT.Chemistry.NMRSpinCoupling
import Lean
open SFT.Host SFT.Host.Canonical SFT.Physics.CapabilityValues SFT.Chemistry.NMRChemicalShift SFT.Chemistry.NMRSpinCoupling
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
def recordInput (j : Lean.Json) : Except String CouplingRecord := do
 SFT.Chemistry.NMRSpinCoupling.makeRecord (← field j "carrier" >>= labelInput) (← field j "first" >>= labelInput)
  (← field j "second" >>= labelInput) (← field j "spin" >>= labelInput)
  (← field j "path" >>= Lean.Json.getNat? >>= count) (← field j "condition" >>= labelInput)
  (← field j "position" >>= Lean.Json.getNat? >>= count)
  (← field j "magnitude" >>= magnitudeInput) (← field j "uncertainty" >>= magnitudeInput)
def recordValue (r : CouplingRecord) : V := .object [
 ("molecular_carrier",labelValue r.molecularCarrier),("first_nucleus_site",labelValue r.firstSite),("second_nucleus_site",labelValue r.secondSite),
 ("spin_relation",labelValue r.spinRelation),("bonding_path",.object [("value",.integer r.bondingPath.value)]),("condition",labelValue r.condition),
 ("position",.object [("value",.integer r.position.value)]),("coupling_magnitude",magnitudeValue r.couplingMagnitude),("uncertainty",magnitudeValue r.uncertainty)]
def runCase (j : Lean.Json) : Except String V := do
 let kind ← field j "kind" >>= Lean.Json.getStr?
 let rows ← field j "rows" >>= Lean.Json.getArr? >>= fun xs=>xs.toList.mapM recordInput
 if kind=="swap" then
  match rows with
  | []=>throw "empty test input"
  | row::_=>pure (.boolean (← siteSwapPreservesCoupling row))
 else pure (.array ((← completeCouplingVector rows).map recordValue))
def main : IO Unit := do
 let raw ← IO.FS.readFile "work/nmrcoupling2022_core_inputs.json"
 let cases ← IO.ofExcept (Lean.Json.parse raw >>= Lean.Json.getArr?)
 for j in cases do
  let out : V := match runCase j with | .ok value => .object [("ok",value)] | .error message => .object [("error",.text message)]
  IO.println (Canonical.render out)
end NMRCases
def main := NMRCases.main
