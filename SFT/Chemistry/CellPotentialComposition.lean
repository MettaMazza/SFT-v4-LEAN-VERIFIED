import SFT.Chemistry.ElectrodePotential
namespace SFT.Chemistry.CellPotentialComposition
open SFT.Host SFT.Physics SFT.Physics.CapabilityValues SFT.Foundation.ExactOperations SFT.Chemistry.DihedralTorsion SFT.Chemistry.ElectrodePotential
structure CellPotentialComposition where
 sourceHalfCell : HeldLabel
 terminalHalfCell : HeldLabel
 reactionPath : HeldLabel
 orientation : HeldLabel
 separation : Height
 reference : HeldLabel
 condition : HeldLabel
def coordinate (relation : ElectrodePotentialRelation) : Except String (String×PositiveFraction) := do
 let direction := relation.orientation.label
 if Text.equal direction "coincident-with-reference" then
  if !equalHeight relation.separation .emptyOne then throw "coincident potential must carry structural EmptyOne"
  pure ("coincident",normalizePositive 1 1 (by decide) (by decide))
 else
  match relation.separation with
  | .ratio r=>pure (direction,fraction r)
  | .emptyOne | .otherEmptyOne _ | .invalid=>throw "directed potential requires positive exact separation"
def composeCellPotential (source terminal : ElectrodePotentialRelation) (path : HeldLabel) : Except String CellPotentialComposition := do
 if !equalLabel source.reference terminal.reference || !equalLabel source.condition terminal.condition then throw "cell composition requires common reference and condition"
 if equalLabel source.subject terminal.subject then throw "cell requires two distinct half-cell carriers"
 if !Text.equal path.family "cell-reaction-path" then throw "cell reaction path is missing"
 let (sd,sm) ← coordinate source
 let (td,tm) ← coordinate terminal
 let (direction,separation) ← if Text.equal sd td && sm.numerator*tm.denominator==tm.numerator*sm.denominator then
   pure ("cell-coincident",Height.emptyOne)
  else if Text.equal sd "coincident" then pure ("toward-terminal-half-cell",Height.ratio (rawRatio tm))
  else if Text.equal td "coincident" then pure ("toward-source-half-cell",Height.ratio (rawRatio sm))
  else if !Text.equal sd td then
   pure (if Text.equal td "subject-above-reference" then "toward-terminal-half-cell" else "toward-source-half-cell",Height.ratio (rawRatio (AlphaRatio.add sm tm)))
  else if rising : sm.numerator*tm.denominator<tm.numerator*sm.denominator then
   pure ("toward-terminal-half-cell",Height.ratio (rawRatio (LeptonTake.heldRemainder tm sm rising)))
  else if falling : tm.numerator*sm.denominator<sm.numerator*tm.denominator then
   pure ("toward-source-half-cell",Height.ratio (rawRatio (LeptonTake.heldRemainder sm tm falling)))
  else pure ("cell-coincident",Height.emptyOne)
 pure ⟨source.subject,terminal.subject,path,← heldLabel "cell-potential-orientation" direction,separation,source.reference,source.condition⟩
def reverseCell (cell : CellPotentialComposition) : Except String CellPotentialComposition := do
 let direction ← if Text.equal cell.orientation.label "toward-terminal-half-cell" then pure "toward-source-half-cell"
  else if Text.equal cell.orientation.label "toward-source-half-cell" then pure "toward-terminal-half-cell"
  else if Text.equal cell.orientation.label "cell-coincident" then pure "cell-coincident"
  else throw (Text.intercalate "" ["'",cell.orientation.label,"'"])
 pure ⟨cell.terminalHalfCell,cell.sourceHalfCell,← heldLabel "cell-reaction-path" (Text.append cell.reactionPath.label "-reverse"),
  ← heldLabel "cell-potential-orientation" direction,cell.separation,cell.reference,cell.condition⟩
def exampleRelation (name direction : String) (n : Nat) : Except String ElectrodePotentialRelation := do
 let separation ← if Text.equal direction "coincident-with-reference" then pure Height.emptyOne else pure (.ratio ⟨← count n,← count 1⟩)
 pure ⟨← heldLabel "electrode-potential-orientation" direction,separation,← heldLabel "half-reaction-identity" name,
  ← heldLabel "half-reaction-identity" "reference",← heldLabel "electrochemical-condition" "standard"⟩
def witnesses : Except String (List Bool) := do
 let path ← heldLabel "cell-reaction-path" "forward"
 let opposed ← composeCellPotential (← exampleRelation "low" "subject-below-reference" 2) (← exampleRelation "high" "subject-above-reference" 3) path
 let aligned ← composeCellPotential (← exampleRelation "first" "subject-above-reference" 2) (← exampleRelation "second" "subject-above-reference" 5) path
 let coincident ← composeCellPotential (← exampleRelation "first" "subject-above-reference" 2) (← exampleRelation "second" "subject-above-reference" 2) path
 let reversed ← reverseCell opposed
 let sameSeparation := fun h n=>match h with | Height.ratio r=>let f:=fraction r;f.numerator==n*f.denominator | .emptyOne | .otherEmptyOne _ | .invalid=>false
 pure [sameSeparation opposed.separation 5,sameSeparation aligned.separation 3,equalLabel aligned.reactionPath path,
  equalHeight coincident.separation .emptyOne,equalLabel reversed.sourceHalfCell opposed.terminalHalfCell && equalLabel reversed.terminalHalfCell opposed.sourceHalfCell,
  Text.equal reversed.orientation.label "toward-source-half-cell",equalHeight reversed.separation opposed.separation]
theorem originalSevenWitnesses : witnesses=.ok [true,true,true,true,true,true,true] := rfl
end SFT.Chemistry.CellPotentialComposition
