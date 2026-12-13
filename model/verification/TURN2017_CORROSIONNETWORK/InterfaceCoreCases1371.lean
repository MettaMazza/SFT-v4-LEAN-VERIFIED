import SFT.Chemistry.DoubleLayerOrganization
import SFT.Chemistry.CorrosionNetwork
import Lean
open SFT.Host SFT.Host.Canonical SFT.Physics SFT.Chemistry.DihedralTorsion
open SFT.Physics.CapabilityValues hiding Value
namespace InterfaceCases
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
 if j==.null then pure .emptyOne else if j==.str "invalid" then pure .invalid else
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

abbrev L := SFT.Chemistry.DoubleLayerOrganization.InterfaceLayer
abbrev P := SFT.Chemistry.CorrosionNetwork.CorrosionPath
def layerInput (j : Lean.Json) : Except String L := do
 SFT.Chemistry.DoubleLayerOrganization.makeLayer (← field j "interface" >>= labelInput) (← field j "electrolyte" >>= labelInput)
  (← field j "side" >>= labelInput) (← field j "rank" >>= Lean.Json.getNat? >>= count)
  (← field j "carrier" >>= labelInput) (← field j "count" >>= Lean.Json.getNat? >>= count)
def pathInput (j : Lean.Json) : Except String P := do
 SFT.Chemistry.CorrosionNetwork.makePath (← field j "material" >>= labelInput) (← field j "environment" >>= labelInput)
  (← field j "reaction" >>= labelInput) (← field j "direction" >>= labelInput)
  (← field j "events" >>= Lean.Json.getNat? >>= count) (← field j "intervals" >>= Lean.Json.getNat? >>= count)
def layerValue (p : L) : Value := .object [("interface",labelValue p.interface),("electrolyte",labelValue p.electrolyte),
 ("side",labelValue p.side),("spatial_rank",countValue p.spatialRank),("carrier_identity",labelValue p.carrierIdentity),("carrier_count",countValue p.carrierCount)]
def layersValue (r : SFT.Chemistry.DoubleLayerOrganization.DoubleLayerResult) : Value := .object [
 ("layers",.array (r.layers.map layerValue)),("potential_separation",heightValue r.potentialSeparation),("capacitance",heightValue r.capacitance)]
def pathValue (p : P) : Value := .object [("material",labelValue p.material),("environment",labelValue p.environment),
 ("reaction",labelValue p.reaction),("direction",labelValue p.direction),("events",countValue p.events),("resource_intervals",countValue p.resourceIntervals)]
def networkValue (r : SFT.Chemistry.CorrosionNetwork.CorrosionNetworkResult) : Value := .object [
 ("anodic",pathValue r.anodic),("cathodic",pathValue r.cathodic),("synchronized_rate",ratioValue r.synchronizedRate),
 ("excess_orientation",labelValue r.excessOrientation),("excess_rate",heightValue r.excessRate)]
def resultValue : Except String Value → Value
 | .ok v=>.object [("ok",v)]
 | .error e=>.object [("error",.text e)]
def runCase (j : Lean.Json) : Except String Value := do
 let kind ← field j "kind" >>= Lean.Json.getStr?
 let input ← field j "input"
 if kind=="layer" then
  let layers ← field input "layers" >>= Lean.Json.getArr? >>= fun xs=>xs.toList.mapM layerInput
  let potential ← field input "potential" >>= heightInput
  pure (layersValue (← SFT.Chemistry.DoubleLayerOrganization.doubleLayer layers potential))
 else
  let xs ← input.getArr?
  pure (networkValue (← SFT.Chemistry.CorrosionNetwork.corrosionNetwork (← pathInput xs[0]!) (← pathInput xs[1]!)))
end InterfaceCases
def main : IO Unit := do
 let raw ← IO.FS.readFile "work/interface1371_core_inputs.json"
 let rows ← IO.ofExcept (Lean.Json.parse raw >>= Lean.Json.getArr?)
 for row in rows do IO.println (SFT.Host.Canonical.render (InterfaceCases.resultValue (InterfaceCases.runCase row)))
