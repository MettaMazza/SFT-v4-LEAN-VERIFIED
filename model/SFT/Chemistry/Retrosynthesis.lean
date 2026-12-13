import SFT.Chemistry.ProtectingGroup
namespace SFT.Chemistry.Retrosynthesis
open SFT.Host SFT.Physics.CapabilityValues
open DihedralTorsion (equalLabel distinctAtoms)
open ProtectingGroup (sameCarrier)
set_option genInjectivity false in
inductive SynthesisTree where
 | terminal (carrier : List HeldLabel)
 | branch (carrier : List HeldLabel) (left right : SynthesisTree)

theorem _root_.SFT.Chemistry.Retrosynthesis.SynthesisTree.terminal.inj : ∀ {carrier carrier_1 : List SFT.Physics.CapabilityValues.HeldLabel},
  SFT.Chemistry.Retrosynthesis.SynthesisTree.terminal carrier =
      SFT.Chemistry.Retrosynthesis.SynthesisTree.terminal carrier_1 →
    carrier = carrier_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.Retrosynthesis.SynthesisTree.terminal.inj_iff : ∀ (carrier carrier_1 : List SFT.Physics.CapabilityValues.HeldLabel),
  SFT.Chemistry.Retrosynthesis.SynthesisTree.terminal carrier =
      SFT.Chemistry.Retrosynthesis.SynthesisTree.terminal carrier_1 ↔
    carrier = carrier_1 := by
  intros
  constructor
  · exact SFT.Chemistry.Retrosynthesis.SynthesisTree.terminal.inj
  · rintro rfl
    rfl

theorem _root_.SFT.Chemistry.Retrosynthesis.SynthesisTree.branch.inj : ∀ {carrier : List SFT.Physics.CapabilityValues.HeldLabel} {left right : SFT.Chemistry.Retrosynthesis.SynthesisTree}
  {carrier_1 : List SFT.Physics.CapabilityValues.HeldLabel}
  {left_1 right_1 : SFT.Chemistry.Retrosynthesis.SynthesisTree},
  SFT.Chemistry.Retrosynthesis.SynthesisTree.branch carrier left right =
      SFT.Chemistry.Retrosynthesis.SynthesisTree.branch carrier_1 left_1 right_1 →
    carrier = carrier_1 ∧ left = left_1 ∧ right = right_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.Retrosynthesis.SynthesisTree.branch.inj_iff : ∀ (carrier : List SFT.Physics.CapabilityValues.HeldLabel) (left right : SFT.Chemistry.Retrosynthesis.SynthesisTree)
  (carrier_1 : List SFT.Physics.CapabilityValues.HeldLabel)
  (left_1 right_1 : SFT.Chemistry.Retrosynthesis.SynthesisTree),
  SFT.Chemistry.Retrosynthesis.SynthesisTree.branch carrier left right =
      SFT.Chemistry.Retrosynthesis.SynthesisTree.branch carrier_1 left_1 right_1 ↔
    carrier = carrier_1 ∧ left = left_1 ∧ right = right_1 := by
  intros
  constructor
  · exact SFT.Chemistry.Retrosynthesis.SynthesisTree.branch.inj
  · rintro ⟨rfl, rfl, rfl⟩
    rfl
def carrier : SynthesisTree → List HeldLabel
 | .terminal xs | .branch xs _ _ => xs
def left : SynthesisTree → Option SynthesisTree
 | .terminal _ => none
 | .branch _ l _ => some l
def right : SynthesisTree → Option SynthesisTree
 | .terminal _ => none
 | .branch _ _ r => some r
def synthesisTree (xs : List HeldLabel) (l r : Option SynthesisTree) : Except String SynthesisTree := do
 if xs.isEmpty || xs.any (fun x => !Text.equal x.family "synthesis-carrier-occurrence") || !distinctAtoms xs then
  throw "synthesis node requires a positive complete distinct carrier"
 match l,r with
 | none,none =>
  if xs.length != 1 then throw "only one-occurrence carriers are terminal"
  return .terminal xs
 | some l,some r =>
  if !sameCarrier (carrier l ++ carrier r) xs then throw "forward composition must exactly reconstruct the parent"
  return .branch xs l r
 | none,some _ | some _,none => throw "decomposition requires both positive parts"
def forwardReconstruction : SynthesisTree → List HeldLabel
 | .terminal xs => xs
 | .branch _ l r => forwardReconstruction l ++ forwardReconstruction r
def leafNumber : SynthesisTree → Nat
 | .terminal _ => 1
 | .branch _ l r => leafNumber l + leafNumber r
def leafCount (t : SynthesisTree) := count (leafNumber t)
def sameTree : SynthesisTree → SynthesisTree → Bool
 | .terminal xs,.terminal ys => sameCarrier xs ys
 | .branch xs l r,.branch ys a b => sameCarrier xs ys && sameTree l a && sameTree r b
 | .terminal _,.branch _ _ _ | .branch _ _ _,.terminal _ => false
def distinctTrees : List SynthesisTree → Bool
 | [] => true
 | t::ts => !(ts.any (sameTree t)) && distinctTrees ts
-- Structural recursion uses the input carrier length, never a fixed search depth.
def generateBounded : Nat → List HeldLabel → Except String (List SynthesisTree)
 | 0,_ => .error "retrosynthesis cannot start from numerical or empty carrier"
 | n+1,xs => do
  if xs.isEmpty then throw "retrosynthesis cannot start from numerical or empty carrier"
  if xs.length == 1 then return [← synthesisTree xs none none]
  let groups ← (List.range (xs.length-1)).mapM fun index => do
   let cut := index+1
   let ls ← generateBounded n (xs.take cut)
   let rs ← generateBounded n (xs.drop cut)
   let rows ← ls.mapM fun l => rs.mapM fun r => synthesisTree xs (some l) (some r)
   return rows.flatten
  let rows := groups.flatten
  if !distinctTrees rows then throw "generated synthesis trees duplicated"
  return rows
def generateAllTrees (xs : List HeldLabel) := generateBounded xs.length xs
def exhaustiveReconstruction (xs : List HeldLabel) : Except String (List SynthesisTree) := do
 let trees ← generateAllTrees xs
 if trees.isEmpty || trees.any (fun t => !sameCarrier (forwardReconstruction t) xs) then
  throw "not every decomposition forward-reconstructs the target"
 return trees
def exampleTrees : Except String (List SynthesisTree) := do
 exhaustiveReconstruction (← ["a","b","c","d"].mapM (heldLabel "synthesis-carrier-occurrence"))
def witnesses : Except String (List Bool) := do
 let trees ← exampleTrees
 let first ← match trees.head? with | none => throw "tuple index out of range" | some t => pure t
 let wrong ← synthesisTree [← heldLabel "synthesis-carrier-occurrence" "x"] none none
 let bad := match synthesisTree (carrier first) (left first) (some wrong) with | .error _ => true | .ok _ => false
 let empty := match generateAllTrees [] with | .error _ => true | .ok _ => false
 let cuts := trees.foldl (fun acc t =>
  let n := match left t with | none => 0 | some l => (carrier l).length
  if acc.contains n then acc else n::acc) ([] : List Nat)
 let successor ← exhaustiveReconstruction (← ["a1","b1","c1","d1","e1"].mapM (heldLabel "synthesis-carrier-occurrence"))
 return [trees.length == 5,trees.all (fun t => sameCarrier (carrier t) (carrier first)),cuts.length == 3,
  trees.all (fun t => leafNumber t == 4),
  trees.all (fun t => match t with | .terminal _ => false | .branch xs l r => (carrier l).length < xs.length && (carrier r).length < xs.length),
  trees.all (fun t => sameCarrier (forwardReconstruction t) (carrier t)),distinctTrees trees,bad,empty,successor.length == 14]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 10000000 in
theorem originalTenWitnesses : witnesses = .ok [true,true,true,true,true,true,true,true,true,true] := by rfl
end SFT.Chemistry.Retrosynthesis
