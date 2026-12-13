import SFT.Chemistry.AdditionTransform
import SFT.Chemistry.MolecularGraphEnumeration
namespace SFT.Chemistry.Pericyclic
open SFT.Host SFT.Physics.CapabilityValues AdditionCarrier AdditionGraph
open AdditionTransform (sameLabels sameSupport)
open DihedralTorsion (equalLabel distinctAtoms)
open NucleophilicCarrier (contains sameEdge)
abbrev Edge := HeldLabel × HeldLabel
set_option genInjectivity false in
structure FaceAssignment where
 firstFace : HeldLabel
 secondFace : HeldLabel
 relativeClass : HeldLabel

theorem FaceAssignment.mk.inj {x0 x1 x2 y0 y1 y2} (h : FaceAssignment.mk x0 x1 x2 = FaceAssignment.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem FaceAssignment.mk.inj_iff {x0 x1 x2 y0 y1 y2} : FaceAssignment.mk x0 x1 x2 = FaceAssignment.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact FaceAssignment.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

set_option genInjectivity false in
structure Result where
 reactionIdentity : HeldLabel
 source : State
 terminal : State
 cycleAtoms : List HeldLabel
 cycleEdges : List Edge
 participatingSupports : List HeldLabel
 participatingSupportCount : PositiveCount
 faceAssignments : List FaceAssignment
 relativeOrientationClasses : List HeldLabel
 complementPairs : List (FaceAssignment × FaceAssignment)

theorem Result.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9} (h : Result.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 = Result.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Result.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9} : Result.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 = Result.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 := by
  constructor
  · exact Result.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    cases h7
    cases h8
    cases h9
    rfl

def bondIncidence (s : State) (h : HeldLabel) : Except String Edge :=
 match AdditionTransform.bondBySupport s h with
 | none => .error (Text.append "KeyError: " h.label)
 | some b => .ok (endpoints b)
def cycleEdges (atoms : List HeldLabel) : List Edge := atoms.zip (atoms.tail ++ atoms.take 1)
def completeFaceAssignments : Except String (List FaceAssignment) := do
 let labels := [← heldLabel "fold-fibre" "first", ← heldLabel "fold-fibre" "second"]
 let rows ← labels.mapM fun first => labels.mapM fun second => do
  let relation := if equalLabel first second then "retained" else "opposed"
  return (⟨first,second,← heldLabel "relative-orientation" relation⟩ : FaceAssignment)
 return rows.flatten
def relativeClasses (rows : List FaceAssignment) : List HeldLabel :=
 rows.foldl (fun acc row => if contains acc row.relativeClass then acc else acc ++ [row.relativeClass]) []
def sameFace (a b : FaceAssignment) : Bool :=
 equalLabel a.firstFace b.firstFace && equalLabel a.secondFace b.secondFace && equalLabel a.relativeClass b.relativeClass
def sameFaces (xs ys : List FaceAssignment) : Bool := xs.length == ys.length && (xs.zip ys).all (fun (a,b) => sameFace a b)
def sameEdgeSet (xs ys : List Edge) : Bool := xs.all (fun e => ys.any (sameEdge e)) && ys.all (fun e => xs.any (sameEdge e))
def transform (reactionIdentity : HeldLabel) (source terminal : State) (cycleAtoms : List HeldLabel) : Except String Result := do
 if !Text.equal reactionIdentity.family "registered-reaction" then throw "pericyclic transition requires one registered reaction identity"
 if !sameLabels source.atoms terminal.atoms then throw "every atom occurrence must remain in exact source order"
 if !sameSupport (supports source) (supports terminal) then throw "every held support occurrence must remain exactly once"
 if cycleAtoms.length < 4 then throw "the least closed transition cycle requires four atom occurrences"
 if !distinctAtoms cycleAtoms then throw "a transition-cycle occurrence cannot be repeated"
 if cycleAtoms.any (fun a => !contains source.atoms a) then throw "the transition cycle must use retained source occurrences"
 let edges := cycleEdges cycleAtoms
 let endpointUnion := (source.bonds ++ terminal.bonds).map endpoints
 if edges.any (fun e => !(endpointUnion.any (sameEdge e))) then throw "every transition-cycle edge must occur in a complete endpoint trace"
 let moved ← (supports source).filterM fun h => do return !sameEdge (← bondIncidence source h) (← bondIncidence terminal h)
 let moved := sortLabels moved
 if moved.isEmpty then throw "a pericyclic transition requires a positive moved-support family"
 let leavesCycle ← moved.anyM fun h => do
  let sourceIncidence ← bondIncidence source h
  if !(edges.any (sameEdge sourceIncidence)) then return true
  let toward ← bondIncidence terminal h
  return !(edges.any (sameEdge toward))
 if leavesCycle then throw "every moved support must remain inside the closed transition cycle"
 let assignments ← completeFaceAssignments
 let relative := relativeClasses assignments
 let indexed := fun n => match MolecularGraphEnumeration.atIndex assignments n with
  | some row => Except.ok row
  | none => Except.error "tuple index out of range"
 let first ← indexed 0
 let fourth ← indexed 3
 let second ← indexed 1
 let third ← indexed 2
 let complements := [(first,fourth),(second,third)]
 if assignments.length != 4 || relative.length != 2 then throw "the two Fold fibres must exhaust four assignments and two relative classes"
 return ⟨reactionIdentity,source,terminal,cycleAtoms,edges,moved,← count moved.length,assignments,relative,complements⟩
def exactReverse (result : Result) : Except String Bool := do
 let reverse ← transform result.reactionIdentity result.terminal result.source result.cycleAtoms.reverse
 return sameLabels reverse.participatingSupports result.participatingSupports &&
  sameFaces reverse.faceAssignments result.faceAssignments &&
  sameLabels reverse.relativeOrientationClasses result.relativeOrientationClasses &&
  sameEdgeSet reverse.cycleEdges result.cycleEdges
def extendUnchanged (result : Result) (anchor freshAtom freshSupport : HeldLabel) : Except String Bool := do
 if !contains result.source.atoms anchor || contains result.source.atoms freshAtom then
  throw "successor requires one retained anchor and one fresh occurrence"
 let extension ← bond anchor freshAtom freshSupport
 let source ← state (← heldLabel "addition-state" (Text.append result.source.identity.label "-successor"))
  (result.source.atoms ++ [freshAtom]) (result.source.bonds ++ [extension]) result.source.freeSupports
 let terminal ← state (← heldLabel "addition-state" (Text.append result.terminal.identity.label "-successor"))
  (result.terminal.atoms ++ [freshAtom]) (result.terminal.bonds ++ [extension]) result.terminal.freeSupports
 let extended ← transform result.reactionIdentity source terminal result.cycleAtoms
 let sourcePrefix := source.bonds.take (source.bonds.length-1)
 let terminalPrefix := terminal.bonds.take (terminal.bonds.length-1)
 return sameLabels extended.participatingSupports result.participatingSupports &&
  sameFaces extended.faceAssignments result.faceAssignments &&
  sourcePrefix.length == result.source.bonds.length && (sourcePrefix.zip result.source.bonds).all (fun (a,b) => sameBond a b) &&
  terminalPrefix.length == result.terminal.bonds.length && (terminalPrefix.zip result.terminal.bonds).all (fun (a,b) => sameBond a b)
end SFT.Chemistry.Pericyclic
