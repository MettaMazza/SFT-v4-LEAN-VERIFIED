import SFT.Chemistry.MolecularGraphRefinementOrder
namespace SFT.Chemistry.ChemicalSubstructure
open MolecularGraphCarrier MolecularGraphEnumeration MolecularGraphRefinement MolecularGraphWordOrder
-- computational_chemistry_laws_v1.py:159–181, pinned V3.
abbrev Witness := List (Nat × Nat)
abbrev BondTable := List ((Nat × Nat) × (Nat × String))
def samePair (a b : Nat × Nat) : Bool := a.1 == b.1 && a.2 == b.2
-- Last assignment wins, as in the original dictionary comprehension.
def bondTable : List Bond → BondTable
 | [] => []
 | bond::rest =>
  let tail := bondTable rest
  if tail.any (fun row => samePair (endpoints bond) row.1) then tail
  else (endpoints bond,(bond.order.value,bond.orientation))::tail
def atomCandidates (query target : Graph) (q : Nat) : List Nat :=
 (positions target).filter fun t =>
  stringListLE (labelAt query q) (labelAt target t) &&
  stringListLE (labelAt target t) (labelAt query q)
def candidateRows (query target : Graph) : List (List Nat) :=
 (positions query).map (atomCandidates query target)
def imageProduct : List (List Nat) → List (List Nat)
 | [] => [[]]
 | row::rest => row.flatMap fun image => (imageProduct rest).map (List.cons image)
def distinctImages : List Nat → Bool
 | [] => true
 | image::rest => !(rest.any fun other => image == other) && distinctImages rest
def imageAt (mapping : Witness) (q : Nat) : Nat :=
 ((mapping.find? fun pair => pair.1 == q).map Prod.snd).getD 0
def bondPreserved (target : BondTable) (mapping : Witness)
 (row : (Nat × Nat) × (Nat × String)) : Bool :=
 let left := imageAt mapping row.1.1
 let right := imageAt mapping row.1.2
 match target.find? (fun held => samePair held.1 (min left right,max left right)) with
 | none => false
 | some held => held.2.1 == row.2.1 && SFT.Host.Text.equal held.2.2 row.2.2
def acceptedImages (query target : Graph) (images : List Nat) : Bool :=
 distinctImages images &&
 (bondTable query.bonds).all (bondPreserved (bondTable target.bonds) ((positions query).zip images))
def rawWitnesses (query target : Graph) : List Witness :=
 ((imageProduct (candidateRows query target)).filter (acceptedImages query target)).map
  (fun images => (positions query).zip images)
def witnessLE : Witness → Witness → Bool :=
 lex (pairLex (fun a b : Nat => a ≤ b) (fun a b : Nat => a ≤ b))
def subgraphEmbeddings (query target : Graph) : List Witness :=
 if query.atoms.length > target.atoms.length then []
 else sortedRows witnessLE (distinctRows witnessLE (rawWitnesses query target))

-- Complete Cartesian census, not a first-hit search.
inductive ChosenImages : List (List Nat) → List Nat → Prop where
 | nil : ChosenImages [] []
 | cons {row rows image images} : image ∈ row → ChosenImages rows images →
   ChosenImages (row::rows) (image::images)
private theorem mapped {α β : Type} (f : α → β) {x : α} {xs : List α}
 (h : x∈xs) : f x ∈ xs.map f := by
 induction xs with
 | nil => cases h
 | cons a xs ih => cases h with
   | head => exact List.Mem.head _
   | tail _ h => exact List.Mem.tail _ (ih h)
private theorem flatMember {α β : Type} (f : α → List β) {x : α} {xs : List α} {y : β}
 (hx : x∈xs) (hy : y∈f x) : y∈xs.flatMap f := by
 induction xs with
 | nil => cases hx
 | cons a xs ih => cases hx with
   | head => exact SFT.Foundation.Count.TraceDerivation.memAppendLeft _ _ _ hy
   | tail _ h => exact SFT.Foundation.Count.TraceDerivation.memAppendRight _ _ _ (ih h)
theorem imageProductSound (rows : List (List Nat)) (images : List Nat)
 (h : images∈imageProduct rows) : ChosenImages rows images := by
 induction rows generalizing images with
 | nil => cases h with
   | head => exact .nil
   | tail _ h => cases h
 | cons row rows ih =>
  obtain ⟨image,inRow,present⟩ := SFT.Foundation.CommonRefinement.memFlatMapOrigin _ _ _ h
  obtain ⟨suffix,inProduct,equal⟩ := SFT.Foundation.Count.TraceDerivation.memMapPreimage _ _ _ present
  cases equal
  exact .cons inRow (ih suffix inProduct)
theorem imageProductComplete (rows : List (List Nat)) (images : List Nat)
 (h : ChosenImages rows images) : images∈imageProduct rows := by
 induction h with
 | nil => exact List.Mem.head _
 | cons held chosen ih => exact flatMember _ held (mapped _ ih)
theorem imageProductExact (rows : List (List Nat)) (images : List Nat) :
 images∈imageProduct rows ↔ ChosenImages rows images :=
 ⟨imageProductSound rows images,imageProductComplete rows images⟩
theorem chosenSupport (rows : List (List Nat)) (images : List Nat)
 (h : ChosenImages rows images) : images.length=rows.length := by
 induction h with
 | nil => rfl
 | cons _ _ ih => exact congrArg Nat.succ ih
theorem largerQueryReturnsEmpty (query target : Graph)
 (h : query.atoms.length > target.atoms.length) : subgraphEmbeddings query target=[] := by
 unfold subgraphEmbeddings
 rw [if_pos h]
theorem witnessOrder : OrderFacts witnessLE :=
 listOrder _ (pairOrder _ _ natOrder natOrder)
end SFT.Chemistry.ChemicalSubstructure
