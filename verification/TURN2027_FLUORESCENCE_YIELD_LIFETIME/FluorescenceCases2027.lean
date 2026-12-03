import SFT.Chemistry.FluorescenceYieldLifetime
import Lean
open SFT.Host SFT.Host.Canonical SFT.Physics.CapabilityValues SFT.Chemistry.NMRChemicalShift SFT.Chemistry.FluorescenceYieldLifetime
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
def outcomeInput (j : Lean.Json) : Except String Outcome := do
 if j==.null then pure .emptyOne else
  match j with
  | .obj _=>pure (.otherEmptyOne (← j.getObjValAs? String "identity"))
  | .num _=>pure (.count (← j.getNat? >>= count))
  | .arr _ | .str _ | .bool _ | .null=>throw "unsupported source outcome input"
def outcomeValue (x : Outcome) : V :=
 match x with
 | .count n=>.object [("value",.integer n.value)]
 | .emptyOne=>.object [("identity",.text "empty-One")]
 | .otherEmptyOne s=>.object [("identity",.text s)]
def recordInput (j : Lean.Json) : Except String ChannelRecord := do
 SFT.Chemistry.FluorescenceYieldLifetime.makeRecord (← field j "carrier" >>= labelInput) (← field j "initial" >>= labelInput)
  (← field j "final" >>= labelInput) (← field j "channel" >>= labelInput) (← field j "emitted" >>= magnitudeInput)
  (← field j "outcome" >>= outcomeInput) (← field j "excitation" >>= Lean.Json.getNat? >>= count)
  (← field j "lifetime" >>= magnitudeInput) (← field j "condition" >>= labelInput) (← field j "position" >>= Lean.Json.getNat? >>= count)
def recordValue (r : ChannelRecord) : V := .object [
 ("molecular_carrier",labelValue r.molecularCarrier),("initial_state",labelValue r.initialState),("final_state",labelValue r.finalState),
 ("channel",labelValue r.channel),("emitted_resource",magnitudeValue r.emittedResource),("outcome_count",outcomeValue r.outcomeCount),
 ("excitation_count",.object [("value",.integer r.excitationCount.value)]),("lifetime",magnitudeValue r.lifetime),
 ("condition",labelValue r.condition),("position",.object [("value",.integer r.position.value)])]
def runCase (j : Lean.Json) : Except String V := do
 let rows ← field j "rows" >>= Lean.Json.getArr? >>= fun xs=>xs.toList.mapM recordInput
 let result ← completePartition rows
 let yields ← result.mapM exactYield
 pure (.object [("rows",.array (result.map recordValue)),("yields",.array (yields.map magnitudeValue))])
def main : IO Unit := do
 let raw ← IO.FS.readFile "work/fluorescence2027_core_inputs.json"
 let cases ← IO.ofExcept (Lean.Json.parse raw >>= Lean.Json.getArr?)
 for j in cases do
  let out : V := match runCase j with | .ok value => .object [("ok",value)] | .error message => .object [("error",.text message)]
  IO.println (Canonical.render out)
end NMRCases
def main := NMRCases.main
