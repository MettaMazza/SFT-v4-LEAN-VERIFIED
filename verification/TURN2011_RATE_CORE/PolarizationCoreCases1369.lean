import SFT.Chemistry.ElectrodeReactionRate
import SFT.Chemistry.OverpotentialPolarization
import Lean
open SFT.Host SFT.Host.Canonical SFT.Physics SFT.Chemistry.DihedralTorsion
open SFT.Physics.CapabilityValues hiding Value
namespace PolarizationCases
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

abbrev E := SFT.Chemistry.ElectrodeReactionRate.ElectrodeEventLedger
abbrev P := SFT.Chemistry.OverpotentialPolarization.PolarizationPoint
def ledgerInput (j : Lean.Json) : Except String E := do
 SFT.Chemistry.ElectrodeReactionRate.makeLedger (← field j "reaction" >>= labelInput) (← field j "interface" >>= labelInput)
  (← field j "condition" >>= labelInput) (← field j "orientation" >>= labelInput)
  (← field j "forward" >>= countInput) (← field j "reverse" >>= countInput) (← field j "intervals" >>= countInput)
def pointInput (j : Lean.Json) : Except String P := do
 SFT.Chemistry.OverpotentialPolarization.makePoint (← field j "electrode" >>= labelInput) (← field j "reference" >>= labelInput)
  (← field j "condition" >>= labelInput) (← field j "ordinal" >>= Lean.Json.getNat? >>= count)
  (← field j "side" >>= labelInput) (← field j "distance" >>= heightInput)
  (← field j "direction" >>= labelInput) (← field j "current" >>= heightInput)
def ledgerValue (r : E) : Value := .object [("reaction",labelValue r.reaction),("interface",labelValue r.interface),
 ("condition",labelValue r.condition),("potential_orientation",labelValue r.potentialOrientation),
 ("forward_events",countValue r.forwardEvents),("reverse_events",countValue r.reverseEvents),("resource_intervals",countValue r.resourceIntervals)]
def rateValue (r : SFT.Chemistry.ElectrodeReactionRate.ElectrodeRate) : Value := .object [("direction",labelValue r.direction),
 ("net_event_rate",heightValue r.netEventRate),("complete_event_rate",ratioValue r.completeEventRate),("ledger",ledgerValue r.ledger)]
def pointValue (p : P) : Value := .object [("electrode",labelValue p.electrode),("reference",labelValue p.reference),
 ("condition",labelValue p.condition),("scan_ordinal",countValue p.scanOrdinal),("potential_side",labelValue p.potentialSide),
 ("potential_distance",heightValue p.potentialDistance),("current_direction",labelValue p.currentDirection),("current_magnitude",heightValue p.currentMagnitude)]
def resultValue : Except String Value → Value
 | .ok v => .object [("ok",v)]
 | .error e => .object [("error",.text e)]
def runCase (j : Lean.Json) : Except String Value := do
 let kind ← field j "kind" >>= Lean.Json.getStr?
 let input ← field j "input"
 if kind=="rate" then pure (rateValue (SFT.Chemistry.ElectrodeReactionRate.electrodeRate (← ledgerInput input)))
 else
  let points ← input.getArr? >>= fun xs=>xs.toList.mapM pointInput
  pure (.array ((← SFT.Chemistry.OverpotentialPolarization.polarizationCurve points).map pointValue))
end PolarizationCases
def main : IO Unit := do
 let input ← IO.FS.readFile "work/polarization1369_core_inputs.json"
 let rows ← IO.ofExcept (Lean.Json.parse input >>= Lean.Json.getArr?)
 for row in rows do IO.println (SFT.Host.Canonical.render (PolarizationCases.resultValue (PolarizationCases.runCase row)))
