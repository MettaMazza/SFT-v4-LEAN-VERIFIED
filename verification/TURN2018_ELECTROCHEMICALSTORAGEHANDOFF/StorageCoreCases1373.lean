import SFT.Chemistry.ElectrochemicalStorageHandoff
import Lean
open SFT.Host SFT.Host.Canonical SFT.Physics SFT.Chemistry.DihedralTorsion
open SFT.Physics.CapabilityValues hiding Value
namespace StorageCases
def field (j : Lean.Json) (k : String) := j.getObjVal? k
def labelInput (j : Lean.Json) : Except String HeldLabel := do
 let xs ← j.getArr?
 heldLabel (← xs[0]!.getStr?) (← xs[1]!.getStr?)
def countInput (j : Lean.Json) : Except String SFT.Chemistry.DihedralTorsion.CountInput := do
 if j==.null then pure .other else pure (.count (← count (← j.getNat?)))
def ratioInput (j : Lean.Json) : Except String Ratio := do
 let xs ← j.getArr?
 pure ⟨← count (← xs[0]!.getNat?),← count (← xs[1]!.getNat?)⟩
def heightInput (j : Lean.Json) : Except String Height := do
 if j==.null then pure .emptyOne else
  match j.getObjValAs? String "identity" with
  | .ok identityLabel => pure (.otherEmptyOne identityLabel)
  | .error _ => pure (.ratio (← ratioInput j))
def labelValue (l : HeldLabel) : Value := .object [("family",.text l.family),("label",.text l.label)]
def countValue (n : PositiveCount) : Value := .object [("value",.integer n.value)]
def ratioValue (r : Ratio) : Value := .object [("numerator",countValue r.numerator),("denominator",countValue r.denominator)]
def heightValue : Height → Value
 | .emptyOne=>.object [("identity",.text "empty-One")]
 | .otherEmptyOne s=>.object [("identity",.text s)]
 | .ratio r=>ratioValue r
 | .invalid=>.null

abbrev C := SFT.Chemistry.ElectrochemicalStorageHandoff.OwnedStorageCoordinate
def coordinateInput (j : Lean.Json) : Except String C := do
 SFT.Chemistry.ElectrochemicalStorageHandoff.makeCoordinate (← field j "coordinate" >>= labelInput)
  (← field j "owner" >>= labelInput) (← field j "claim" >>= labelInput) (← field j "ordinal" >>= Lean.Json.getNat? >>= count)
def coordinateValue (c : C) : Value := .object [("coordinate",labelValue c.coordinate),("owner",labelValue c.owner),
 ("source_claim",labelValue c.sourceClaim),("ordinal",countValue c.ordinal)]
def runCase (j : Lean.Json) : Except String Value := do
 let rows ← j.getArr? >>= fun xs=>xs.toList.mapM coordinateInput
 let result ← SFT.Chemistry.ElectrochemicalStorageHandoff.storageHandoff rows
 pure (.object [("chemistry",coordinateValue result.chemistry),("materials",coordinateValue result.materials),("engineering",coordinateValue result.engineering)])
def resultValue : Except String Value → Value
 | .ok v=>.object [("ok",v)]
 | .error e=>.object [("error",.text e)]
end StorageCases
def main : IO Unit := do
 let raw ← IO.FS.readFile "work/storage1373_core_inputs.json"
 let rows ← IO.ofExcept (Lean.Json.parse raw >>= Lean.Json.getArr?)
 for row in rows do IO.println (SFT.Host.Canonical.render (StorageCases.resultValue (StorageCases.runCase row)))
