import SFT.Chemistry.DihedralTorsion
set_option maxRecDepth 30000
set_option maxHeartbeats 100000000
namespace SFT.Chemistry.HalfReactionOrientation
open SFT.Host SFT.Physics.CapabilityValues SFT.Chemistry.DihedralTorsion
structure ElectrochemicalSpecies where
 identity : HeldLabel
 phase : HeldLabel
 multiplicity : PositiveCount
def makeSpecies (identity phase : HeldLabel) (multiplicity : PositiveCount) : Except String ElectrochemicalSpecies :=
 if !Text.equal identity.family "half-reaction-species" || !Text.equal phase.family "chemical-phase" then
  .error "half-reaction species requires exact identity phase and positive multiplicity"
 else .ok ⟨identity,phase,multiplicity⟩
structure HalfReaction where
 identity : HeldLabel
 source : List ElectrochemicalSpecies
 terminal : List ElectrochemicalSpecies
 transferCarriers : List HeldLabel
 orientation : HeldLabel
 reference : HeldLabel
def makeHalfReaction (identity : HeldLabel) (source terminal : List ElectrochemicalSpecies)
 (carriers : List HeldLabel) (orientation reference : HeldLabel) : Except String HalfReaction := do
 if !Text.equal identity.family "half-reaction-identity" || source.isEmpty || terminal.isEmpty || carriers.isEmpty then
  throw "half-reaction requires complete positive source terminal and transfer support"
 if !distinctAtoms carriers || !(carriers.all fun c=>Text.equal c.family "electron-carrier") then
  throw "every transferred carrier must remain unique and held"
 if !Text.equal orientation.family "transfer-orientation" || !(Text.equal orientation.label "source-to-terminal" || Text.equal orientation.label "terminal-to-source") then
  throw "transfer direction is a held orientation"
 if !Text.equal reference.family "half-cell-reference" then throw "half-reaction reference is missing"
 pure ⟨identity,source,terminal,carriers,orientation,reference⟩
def transferCount (h : HalfReaction) : Except String PositiveCount := count h.transferCarriers.length
def inverse (h : HalfReaction) : Except String HalfReaction := do
 let identity ← heldLabel "half-reaction-identity" (Text.append h.identity.label "-inverse")
 let direction := if Text.equal h.orientation.label "source-to-terminal" then "terminal-to-source" else "source-to-terminal"
 let orientation ← heldLabel "transfer-orientation" direction
 makeHalfReaction identity h.terminal h.source h.transferCarriers orientation h.reference

def heldValue (h : HeldLabel) : Canonical.Value := .object [("family",.text h.family),("label",.text h.label)]
def countValue (n : PositiveCount) : Canonical.Value := .object [("value",.integer n.value)]
def speciesValue (s : ElectrochemicalSpecies) : Canonical.Value := .object [
 ("identity",heldValue s.identity),("phase",heldValue s.phase),("multiplicity",countValue s.multiplicity)]
def reactionValue (h : HalfReaction) : Canonical.Value := .object [
 ("identity",heldValue h.identity),("source",.array (h.source.map speciesValue)),
 ("terminal",.array (h.terminal.map speciesValue)),("transfer_carriers",.array (h.transferCarriers.map fun x=>heldValue x)),
 ("orientation",heldValue h.orientation),("reference",heldValue h.reference)]
def exampleSpecies (label phase : String) : Except String ElectrochemicalSpecies := do
 makeSpecies (← heldLabel "half-reaction-species" label) (← heldLabel "chemical-phase" phase) (← count 1)
def exampleReaction : Except String HalfReaction := do
 makeHalfReaction (← heldLabel "half-reaction-identity" "h") [← exampleSpecies "oxidized" "aqueous"]
  [← exampleSpecies "reduced" "solid"] [← heldLabel "electron-carrier" "e1"]
  (← heldLabel "transfer-orientation" "source-to-terminal") (← heldLabel "half-cell-reference" "reference")
def witnesses : Except String (List Bool) := do
 let h ← exampleReaction
 let i ← inverse h
 let n ← transferCount h
 let duplicateRejected := match h.transferCarriers with
  | []=>false
  | first::_=>match makeHalfReaction h.identity h.source h.terminal [first,first] h.orientation h.reference with
   | .error _=>true
   | .ok _=>false
 pure [Text.equal h.identity.family "half-reaction-identity",h.source.length==1,h.terminal.length==1,
  (h.source++h.terminal).all (fun s=>Text.equal s.phase.family "chemical-phase"),n.value==1,
  Text.equal h.orientation.label "source-to-terminal",
  Text.equal (Canonical.render (.array (i.source.map speciesValue))) (Canonical.render (.array (h.terminal.map speciesValue))) &&
   Text.equal (Canonical.render (.array (i.terminal.map speciesValue))) (Canonical.render (.array (h.source.map speciesValue))),
  equalLabels i.transferCarriers h.transferCarriers,duplicateRejected,
  Text.equal (Canonical.render (reactionValue h)) (Canonical.render (reactionValue h))]
theorem originalTenWitnesses : witnesses = .ok [true,true,true,true,true,true,true,true,true,true] := by rfl
end SFT.Chemistry.HalfReactionOrientation
