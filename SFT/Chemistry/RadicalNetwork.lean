import SFT.Chemistry.AdditionTransform
namespace SFT.Chemistry.RadicalNetwork
open SFT.Host SFT.Physics.CapabilityValues
open AdditionCarrier (Bond)
open DihedralTorsion (equalLabel distinctAtoms)
open NucleophilicCarrier (contains)
inductive Presence (α : Type) where
 | emptyOne
 | rows (values : List α)
def Presence.values {α : Type} : Presence α → List α
 | .emptyOne => []
 | .rows xs => xs
structure ActiveRadical where
 heldSupport : HeldLabel
 owner : HeldLabel
structure ClosedRadicalPair where
 first : HeldLabel
 second : HeldLabel
 endpoints : List HeldLabel
structure State where
 identity : HeldLabel
 atoms : List HeldLabel
 bonds : List Bond
 active : Presence ActiveRadical
 closed : Presence ClosedRadicalPair
def radicalSupport (label : String) := heldLabel "radical-held-support" label
def activeRadical (heldSupport owner : HeldLabel) : Except String ActiveRadical := do
 if !Text.equal heldSupport.family "radical-held-support" || !Text.equal owner.family "addition-atom-occurrence" then
  throw "active radical requires one held support at one retained atom"
 return ⟨heldSupport,owner⟩
def closedRadicalPair (first second : HeldLabel) (endpoints : List HeldLabel) : Except String ClosedRadicalPair := do
 if equalLabel first second || [first,second].any (fun h => !Text.equal h.family "radical-held-support") then
  throw "closed radical pair requires two distinct held supports"
 let endpoints := endpoints.foldl (fun xs h => if contains xs h then xs else xs ++ [h]) []
 if endpoints.length != 2 || endpoints.any (fun h => !Text.equal h.family "addition-atom-occurrence") then
  throw "closed radical pair requires two retained endpoints"
 return ⟨first,second,endpoints⟩
def radicalSupports (s : State) : List HeldLabel :=
 let labels := s.active.values.map ActiveRadical.heldSupport ++ s.closed.values.flatMap (fun p => [p.first,p.second])
 labels.foldl (fun xs h => if contains xs h then xs else xs ++ [h]) []
def state (identity : HeldLabel) (atoms : List HeldLabel) (bonds : List Bond)
 (active : Presence ActiveRadical) (closed : Presence ClosedRadicalPair) : Except String State := do
 if !Text.equal identity.family "radical-network-state" || atoms.isEmpty || !distinctAtoms atoms then
  throw "radical network requires one exact state and distinct retained atoms"
 if atoms.any (fun h => !Text.equal h.family "addition-atom-occurrence") then
  throw "radical network contains an invalid atom occurrence"
 if bonds.any (fun b => !contains atoms b.left || !contains atoms b.right) then
  throw "radical-network bond leaves the complete carrier"
 match active with
 | .rows xs => if xs.isEmpty then throw "structural active-site absence must be EmptyOne" else pure ()
 | .emptyOne => pure ()
 match closed with
 | .rows xs => if xs.isEmpty then throw "structural closed-pair absence must be EmptyOne" else pure ()
 | .emptyOne => pure ()
 if active.values.any (fun a => !contains atoms a.owner) ||
    closed.values.any (fun p => p.endpoints.any (fun a => !contains atoms a)) then
  throw "radical support leaves the complete carrier"
 let labels := active.values.map ActiveRadical.heldSupport ++ closed.values.flatMap (fun p => [p.first,p.second])
 if !distinctAtoms labels then throw "each radical held support must occur exactly once"
 return ⟨identity,atoms,bonds,active,closed⟩
def Presence.isEmptyOne {α : Type} : Presence α → Bool
 | .emptyOne => true
 | .rows _ => false
def sameList {α : Type} (eq : α → α → Bool) (xs ys : List α) : Bool :=
 xs.length == ys.length && (xs.zip ys).all (fun (x,y) => eq x y)
def sameState (a b : State) : Bool :=
 equalLabel a.identity b.identity && AdditionTransform.sameLabels a.atoms b.atoms &&
 sameList AdditionCarrier.sameBond a.bonds b.bonds &&
 a.active.isEmptyOne == b.active.isEmptyOne && a.closed.isEmptyOne == b.closed.isEmptyOne &&
 sameList (fun x y => equalLabel x.heldSupport y.heldSupport && equalLabel x.owner y.owner) a.active.values b.active.values &&
 sameList (fun x y => equalLabel x.first y.first && equalLabel x.second y.second && AdditionTransform.sameSupport x.endpoints y.endpoints) a.closed.values b.closed.values
-- Python dictionaries retain first key order and the last value for each key.
def dictionary {α : Type} (key : α → HeldLabel) (xs : List α) : List α :=
 let keys := xs.foldl (fun ks x => if contains ks (key x) then ks else ks ++ [key x]) []
 keys.filterMap (fun k => xs.reverse.find? (fun x => equalLabel (key x) k))
structure RadicalStep where
 kind : HeldLabel
 source : State
 terminal : State
 retainedRadicalSupports : List HeldLabel
def pairMatches (pair : ClosedRadicalPair) (rows : List ActiveRadical) : Bool :=
 let active := dictionary ActiveRadical.heldSupport rows
 AdditionTransform.sameSupport (active.map ActiveRadical.heldSupport) [pair.first,pair.second] &&
 AdditionTransform.sameSupport (active.map ActiveRadical.owner) pair.endpoints
def forcedInitiation (source terminal : State) : Except String RadicalStep := do
 if !AdditionTransform.sameLabels source.atoms terminal.atoms ||
    !sameList AdditionCarrier.sameBond source.bonds terminal.bonds ||
    !AdditionTransform.sameSupport (radicalSupports source) (radicalSupports terminal) then
  throw "initiation must retain every atom, bond and radical support"
 if !source.active.isEmptyOne || source.closed.isEmptyOne || source.closed.values.length != 1 then
  throw "initiation source requires one closed pair and structural active absence"
 if terminal.active.isEmptyOne || terminal.active.values.length != 2 || !terminal.closed.isEmptyOne then
  throw "initiation terminal requires two active supports and structural pair absence"
 if !(source.closed.values.any (fun p => pairMatches p terminal.active.values)) then
  throw "initiation must open the retained pair at its exact endpoints"
 let kind ← heldLabel "radical-step" "initiation"
 return ⟨kind,source,terminal,radicalSupports source⟩
def forcedTermination (source terminal : State) : Except String RadicalStep := do
 if !AdditionTransform.sameLabels source.atoms terminal.atoms ||
    !sameList AdditionCarrier.sameBond source.bonds terminal.bonds ||
    !AdditionTransform.sameSupport (radicalSupports source) (radicalSupports terminal) then
  throw "termination must retain every atom, bond and radical support"
 if source.active.isEmptyOne || source.active.values.length != 2 || !source.closed.isEmptyOne then
  throw "termination source requires exactly two active supports"
 if !terminal.active.isEmptyOne || terminal.closed.isEmptyOne || terminal.closed.values.length != 1 then
  throw "termination must close active support to structural EmptyOne"
 if !(terminal.closed.values.any (fun p => pairMatches p source.active.values)) then
  throw "termination must pair the two exact active supports at their owners"
 let kind ← heldLabel "radical-step" "termination"
 return ⟨kind,source,terminal,radicalSupports source⟩
def forcedPropagation (source terminal : State) : Except String RadicalStep := do
 if !AdditionTransform.sameLabels source.atoms terminal.atoms ||
    !AdditionTransform.sameSupport (radicalSupports source) (radicalSupports terminal) then
  throw "propagation must retain every atom and radical support"
 if source.active.isEmptyOne || terminal.active.isEmptyOne then
  throw "propagation requires retained active support"
 if !source.closed.isEmptyOne || !terminal.closed.isEmptyOne then
  throw "propagation cannot silently close the active support"
 let sa := dictionary ActiveRadical.heldSupport source.active.values
 let ta := dictionary ActiveRadical.heldSupport terminal.active.values
 let movedA := sa.filter (fun a => !(ta.any (fun b => equalLabel a.heldSupport b.heldSupport && equalLabel a.owner b.owner)))
 if !AdditionTransform.sameSupport (sa.map ActiveRadical.heldSupport) (ta.map ActiveRadical.heldSupport) || movedA.length != 1 then
  throw "one propagation step moves exactly one retained active support"
 let sb := dictionary Bond.heldSupport source.bonds
 let tb := dictionary Bond.heldSupport terminal.bonds
 let movedB := sb.filter (fun a => !(tb.any (fun b => equalLabel a.heldSupport b.heldSupport && AdditionCarrier.sameBond a b)))
 if !AdditionTransform.sameSupport (sb.map Bond.heldSupport) (tb.map Bond.heldSupport) || movedB.length != 1 then
  throw "one propagation step relocates exactly one retained bond layer"
 let joins := movedA.any fun a => ta.any fun b =>
  equalLabel a.heldSupport b.heldSupport && movedB.any fun x => tb.any fun y =>
   equalLabel x.heldSupport y.heldSupport && contains [x.left,x.right] b.owner && contains [y.left,y.right] a.owner &&
   (([x.left,x.right].foldl (fun ks h => if contains ks h then ks else ks ++ [h]) []).filter (contains [y.left,y.right])).length == 1
 if !joins then
  throw "propagation must open one monomer layer and join its other endpoint to the prior owner"
 let kind ← heldLabel "radical-step" "propagation"
 return ⟨kind,source,terminal,radicalSupports source⟩
structure ExactRadicalNetwork where
 initiation : RadicalStep
 propagation : List RadicalStep
 propagationCount : PositiveCount
 termination : RadicalStep
def forcedRadicalNetwork (initiation : RadicalStep) (propagation : List RadicalStep) (termination : RadicalStep) : Except String ExactRadicalNetwork := do
 if !Text.equal initiation.kind.label "initiation" || !Text.equal termination.kind.label "termination" || propagation.isEmpty then
  throw "complete radical network requires initiation, positive propagation and termination"
 let steps := initiation :: propagation ++ [termination]
 if !((steps.zip steps.tail).all (fun (a,b) => sameState a.terminal b.source)) then
  throw "radical network trace must be exact and contiguous"
 if propagation.any (fun s => !Text.equal s.kind.label "propagation") then
  throw "intermediate radical-network steps must be propagation"
 if steps.any (fun s => !AdditionTransform.sameSupport s.retainedRadicalSupports initiation.retainedRadicalSupports) then
  throw "every step must retain the same radical-support identities"
 let n ← count propagation.length
 return ⟨initiation,propagation,n,termination⟩
def exampleNetwork : Except String ExactRadicalNetwork := do
 let i ← AdditionCarrier.atom "rad-i"
 let j ← AdditionCarrier.atom "rad-j"
 let m1 ← AdditionCarrier.atom "rad-m1"
 let m2 ← AdditionCarrier.atom "rad-m2"
 let n1 ← AdditionCarrier.atom "rad-n1"
 let n2 ← AdditionCarrier.atom "rad-n2"
 let bm ← AdditionCarrier.support "rad-base-m"
 let lm ← AdditionCarrier.support "rad-layer-m"
 let bn ← AdditionCarrier.support "rad-base-n"
 let ln ← AdditionCarrier.support "rad-layer-n"
 let first ← radicalSupport "rad-first"
 let second ← radicalSupport "rad-second"
 let atoms := [i,j,m1,m2,n1,n2]
 let b0 ← [AdditionCarrier.bond m1 m2 bm,AdditionCarrier.bond m1 m2 lm,AdditionCarrier.bond n1 n2 bn,AdditionCarrier.bond n1 n2 ln].mapM id
 let b1 ← [AdditionCarrier.bond m1 m2 bm,AdditionCarrier.bond i m1 lm,AdditionCarrier.bond n1 n2 bn,AdditionCarrier.bond n1 n2 ln].mapM id
 let b2 ← [AdditionCarrier.bond m1 m2 bm,AdditionCarrier.bond i m1 lm,AdditionCarrier.bond n1 n2 bn,AdditionCarrier.bond m2 n1 ln].mapM id
 let p0 ← closedRadicalPair first second [i,j]
 let p4 ← closedRadicalPair first second [n2,j]
 let a1 ← [activeRadical first i,activeRadical second j].mapM id
 let a2 ← [activeRadical first m2,activeRadical second j].mapM id
 let a3 ← [activeRadical first n2,activeRadical second j].mapM id
 let s0 ← state (← heldLabel "radical-network-state" "r0") atoms b0 .emptyOne (.rows [p0])
 let s1 ← state (← heldLabel "radical-network-state" "r1") atoms b0 (.rows a1) .emptyOne
 let s2 ← state (← heldLabel "radical-network-state" "r2") atoms b1 (.rows a2) .emptyOne
 let s3 ← state (← heldLabel "radical-network-state" "r3") atoms b2 (.rows a3) .emptyOne
 let s4 ← state (← heldLabel "radical-network-state" "r4") atoms b2 .emptyOne (.rows [p4])
 forcedRadicalNetwork (← forcedInitiation s0 s1) [← forcedPropagation s1 s2,← forcedPropagation s2 s3] (← forcedTermination s3 s4)
def operationalWitnesses : Except String (List (String × Bool)) := do
 let r ← exampleNetwork
 let steps := r.initiation :: r.propagation ++ [r.termination]
 let labels := r.initiation.retainedRadicalSupports
 let omitted := match forcedRadicalNetwork r.initiation [] r.termination with
  | .error _ => true
  | .ok _ => false
 let discontinuous := match forcedRadicalNetwork r.initiation r.propagation.reverse r.termination with
  | .error _ => true
  | .ok _ => false
 return [
  ("complete-carrier", steps.all (fun s => AdditionTransform.sameLabels s.source.atoms s.terminal.atoms)),
  ("support-conservation", labels.length == 2 && steps.all (fun s => AdditionTransform.sameSupport s.retainedRadicalSupports labels)),
  ("initiation", Text.equal r.initiation.kind.label "initiation"),
  ("propagation", r.propagation.all (fun s => Text.equal s.kind.label "propagation")),
  ("positive-recurrence", r.propagationCount.value == 2),
  ("termination", Text.equal r.termination.kind.label "termination"),
  ("EmptyOne", r.termination.terminal.active.isEmptyOne),
  ("contiguous", (r.propagation.head?.map (fun s => sameState r.initiation.terminal s.source)).getD false &&
   (r.propagation.getLast?.map (fun s => sameState s.terminal r.termination.source)).getD false),
  ("omission-control", omitted), ("order-control", discontinuous)]
def witnessesPassed : Bool := match operationalWitnesses with
 | .error _ => false
 | .ok ws => ws.length == 10 && ws.all Prod.snd
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem originalTenWitnessesPass : witnessesPassed = true := by decide
end SFT.Chemistry.RadicalNetwork
