import SFT.Chemistry.ChemicalSubstructure
namespace SFT.Chemistry.ChemicalSubstructureExhaustion
open ChemicalSubstructure MolecularGraphCarrier MolecularGraphRefinement MolecularGraphWordOrder
private theorem bothTrue {a b : Bool} (h : (a && b)=true) : a=true ∧ b=true := by
 cases a <;> cases b <;> cases h
 exact ⟨rfl,rfl⟩
private theorem filtered (p : α → Bool) (xs : List α) (x : α) :
 x∈xs.filter p ↔ x∈xs ∧ p x=true := by
 induction xs with
 | nil => constructor <;> intro h
          · cases h
          · cases h.1
 | cons a xs ih =>
  cases kept : p a with
  | true =>
    rw [List.filter,kept]
    constructor
    · intro h; cases h with
      | head => exact ⟨List.Mem.head _,kept⟩
      | tail _ h => have h := ih.mp h; exact ⟨List.Mem.tail _ h.1,h.2⟩
    · intro h; cases h.1 with
      | head => exact List.Mem.head _
      | tail _ h' => exact List.Mem.tail _ (ih.mpr ⟨h',h.2⟩)
  | false =>
    rw [List.filter,kept]
    constructor
    · intro h; have h := ih.mp h; exact ⟨List.Mem.tail _ h.1,h.2⟩
    · intro h; cases h.1 with
      | head => have impossible := kept.symm.trans h.2; cases impossible
      | tail _ h' => exact ih.mpr ⟨h',h.2⟩
private theorem inserted (le : α → α → Bool) (a x : α) (xs : List α) :
 x∈insertRow le a xs ↔ x∈a::xs := by
 induction xs with
 | nil => exact ⟨id,id⟩
 | cons b xs ih =>
  rw [insertRow]
  split
  · exact ⟨id,id⟩
  · constructor
    · intro h; cases h with
      | head => exact List.Mem.tail _ (List.Mem.head _)
      | tail _ h => cases ih.mp h with
        | head => exact List.Mem.head _
        | tail _ h => exact List.Mem.tail _ (List.Mem.tail _ h)
    · intro h; cases h with
      | head => exact List.Mem.tail _ (ih.mpr (List.Mem.head _))
      | tail _ h => cases h with
        | head => exact List.Mem.head _
        | tail _ h => exact List.Mem.tail _ (ih.mpr (List.Mem.tail _ h))
private theorem sorted (le : α → α → Bool) (xs : List α) (x : α) :
 x∈sortedRows le xs ↔ x∈xs := by
 induction xs with
 | nil => exact ⟨id,id⟩
 | cons a xs ih =>
  constructor
  · intro h; cases (inserted le a x _).mp h with
    | head => exact List.Mem.head _
    | tail _ h => exact List.Mem.tail _ (ih.mp h)
  · intro h; apply (inserted le a x _).mpr
    cases h with
    | head => exact List.Mem.head _
    | tail _ h => exact List.Mem.tail _ (ih.mpr h)
private theorem anyOrigin (p : α → Bool) (xs : List α) (h : xs.any p=true) :
 ∃ x,x∈xs ∧ p x=true := by
 induction xs with
 | nil => cases h
 | cons a xs ih =>
  change (p a || xs.any p)=true at h
  cases ha : p a with
  | true => exact ⟨a,List.Mem.head _,ha⟩
  | false => rw [ha] at h
             obtain ⟨x,hx,hp⟩ := ih h
             exact ⟨x,List.Mem.tail _ hx,hp⟩
private theorem distinct (le : α → α → Bool) (laws : OrderFacts le) (xs : List α) (x : α) :
 x∈distinctRows le xs ↔ x∈xs := by
 induction xs with
 | nil => exact ⟨id,id⟩
 | cons a xs ih =>
  rw [distinctRows]
  split
  · rename_i repeated
    obtain ⟨b,hb,eq⟩ := anyOrigin _ xs repeated
    have ab := bothTrue eq
    have same := laws.antisymmetric a b ab.1 ab.2
    constructor
    · intro h; exact List.Mem.tail _ (ih.mp h)
    · intro h; apply ih.mpr
      cases h with
      | head => exact same.symm ▸ hb
      | tail _ h => exact h
  · constructor
    · intro h; cases h with
      | head => exact List.Mem.head _
      | tail _ h => exact List.Mem.tail _ (ih.mp h)
    · intro h; cases h with
      | head => exact List.Mem.head _
      | tail _ h => exact List.Mem.tail _ (ih.mpr h)
private theorem mapped {α β : Type} (f : α → β) {x : α} {xs : List α}
 (h : x∈xs) : f x∈xs.map f := by
 induction xs with
 | nil => cases h
 | cons a xs ih => cases h with
   | head => exact List.Mem.head _
   | tail _ h => exact List.Mem.tail _ (ih h)
-- Every output is exactly one accepted image tuple from the complete source
-- census; conversely every such tuple survives sorting and deduplication.
theorem rawWitnessExact (query target : Graph) (witness : Witness) :
 witness∈rawWitnesses query target ↔
 ∃ images,ChosenImages (candidateRows query target) images ∧
 acceptedImages query target images=true ∧ (positions query).zip images=witness := by
 constructor
 · intro h
   obtain ⟨images,held,equal⟩ := SFT.Foundation.Count.TraceDerivation.memMapPreimage _ _ _ h
   have kept := (filtered _ _ images).mp held
   exact ⟨images,imageProductSound _ _ kept.1,kept.2,equal⟩
 · intro ⟨images,chosen,accepted,equal⟩
   cases equal
   exact mapped _ ((filtered _ _ images).mpr ⟨imageProductComplete _ _ chosen,accepted⟩)
theorem completeEmbeddingCensus (query target : Graph) (witness : Witness)
 (fits : ¬ query.atoms.length > target.atoms.length) :
 witness∈subgraphEmbeddings query target ↔
 ∃ images,ChosenImages (candidateRows query target) images ∧
 acceptedImages query target images=true ∧ (positions query).zip images=witness := by
 unfold subgraphEmbeddings
 rw [if_neg fits]
 exact (sorted _ _ _).trans ((distinct _ witnessOrder _ _).trans (rawWitnessExact _ _ _))
theorem acceptedRetainsInjectionAndBonds (query target : Graph) (images : List Nat)
 (accepted : acceptedImages query target images=true) :
 distinctImages images=true ∧
 (bondTable query.bonds).all (bondPreserved (bondTable target.bonds) ((positions query).zip images))=true :=
 bothTrue accepted
theorem candidateRetainsCompleteAtomLabel (query target : Graph) (q t : Nat)
 (held : t∈atomCandidates query target q) :
 t∈positions target ∧ labelAt query q=labelAt target t := by
 have h := (filtered _ _ t).mp held
 have both := bothTrue h.2
 exact ⟨h.1,stringListOrder.antisymmetric _ _ both.1 both.2⟩
private theorem natSelf (n : Nat) : (n == n)=true := by
 induction n with
 | zero => rfl
 | succ n ih => exact ih
private theorem anyHeld (p : α → Bool) (xs : List α) (x : α)
 (member : x∈xs) (held : p x=true) : xs.any p=true := by
 induction xs with
 | nil => cases member
 | cons a xs ih =>
  change (p a || xs.any p)=true
  cases member with
  | head => rw [held]; rfl
  | tail _ member => rw [ih member]; cases p a <;> rfl
private theorem allHeld (p : α → Bool) (xs : List α) (x : α)
 (member : x∈xs) (held : xs.all p=true) : p x=true := by
 induction xs with
 | nil => cases member
 | cons a xs ih =>
  have pair := bothTrue held
  cases member with
  | head => exact pair.1
  | tail _ member => exact ih member pair.2
theorem distinctImagesInjective (images : List Nat)
 (h : distinctImages images=true) : List.Pairwise (fun a b=>a≠b) images := by
 induction images with
 | nil => exact .nil
 | cons a xs ih =>
  have pair := bothTrue h
  apply List.Pairwise.cons
  · intro b member equal
    cases equal
    have seen := anyHeld (fun b=>a==b) xs a member (natSelf a)
    rw [seen] at pair
    cases pair.1
  · exact ih pair.2
theorem everyQueryBondPreserved (query target : Graph) (images : List Nat)
 (accepted : acceptedImages query target images=true)
 (row : (Nat × Nat) × (Nat × String)) (held : row∈bondTable query.bonds) :
 bondPreserved (bondTable target.bonds) ((positions query).zip images) row=true :=
 allHeld _ _ row held (acceptedRetainsInjectionAndBonds query target images accepted).2
end SFT.Chemistry.ChemicalSubstructureExhaustion
