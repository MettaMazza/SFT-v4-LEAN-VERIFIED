import SFT.Chemistry.MolecularGraphFiniteRefinement
namespace SFT.Chemistry.MolecularGraphFiniteWord
open MolecularGraphCarrier MolecularGraphEnumeration MolecularGraphRelabelling MolecularGraphExhaustion
open MolecularGraphRefinement MolecularGraphFiniteRefinement MolecularGraphCanonical
private theorem permMember (xs ys : List α) (perm : List.Perm xs ys) (x : α) (member : x∈xs) : x∈ys := by
 induction perm with
 | nil=>cases member
 | cons a h ih=>cases member with
   | head=>exact List.Mem.head _
   | tail _ ht=>exact List.Mem.tail a (ih ht)
 | swap a b rest=>cases member with
   | head=>exact List.Mem.tail a (List.Mem.head _)
   | tail _ ht=>cases ht with
     | head=>exact List.Mem.head _
     | tail _ hr=>exact List.Mem.tail a (List.Mem.tail b hr)
 | trans h j ih ij=>exact ij (ih member)
private theorem appendOrigin (xs ys : List α) (x : α) (h : x∈xs++ys) : x∈xs ∨ x∈ys := by
 induction xs with
 | nil=>exact Or.inr h
 | cons a xs ih=>cases h with
   | head=>exact Or.inl (List.Mem.head _)
   | tail _ ht=>cases ih ht with
     | inl hx=>exact Or.inl (List.Mem.tail a hx)
     | inr hy=>exact Or.inr hy
private theorem partsWithin (graph : Graph) (cells parts : List (List Nat))
 (held : PermutedCells cells parts) (within : CellsWithin graph cells)
 (p : Nat) (member : p∈parts.flatten) : p∈positions graph := by
 induction held with
 | nil=>cases member
 | @cons cell order cells orders perm rest ih=>
  cases appendOrigin order orders.flatten p member with
  | inl h=>exact within cell (List.Mem.head _) p (permMember order cell perm p h)
  | inr h=>exact ih (fun c hc=>within c (List.Mem.tail cell hc)) h

theorem generatedOrderWithin (graph : Graph) (cells : List (List Nat)) (within : CellsWithin graph cells)
 (order : List Nat) (generated : order∈cellOrders cells) (p : Nat) (member : p∈order) : p∈positions graph := by
 obtain ⟨parts,held,eq⟩ := (generatedCellProductExact cells order).mp generated
 rw [←eq] at member
 exact partsWithin graph cells parts held within p member
private theorem mapCompose (f : α → β) (g : β → γ) (xs : List α) :
 (xs.map f).map g=xs.map (fun x=>g (f x)) := by
 induction xs with
 | nil=>rfl
 | cons x xs ih=>exact congrArg (List.cons (g (f x))) ih
private theorem mapsEqualOn (f g : α → β) (xs : List α) (held : ∀x,x∈xs→f x=g x) :
 xs.map f=xs.map g := by
 induction xs with
 | nil=>rfl
 | cons x xs ih=>
  rw [List.map_cons,List.map_cons,held x (List.Mem.head _)]
  exact congrArg (List.cons (g x)) (ih (fun y hy=>held y (List.Mem.tail x hy)))

theorem finiteWordRenaming (before after : Graph) (rename : Nat → Nat)
 (injective : ∀a b,rename a=rename b→a=b) (order : List Nat)
 (atomsHeld : ∀p,p∈positions before→labelAt after (rename p)=labelAt before p)
 (bondsHeld : BondsRenamed rename before.bonds after.bonds)
 (within : ∀p,p∈order→p∈positions before) :
 wordForOrder after (order.map rename)=wordForOrder before order := by
 have atoms : (order.map rename).map (labelAt after)=order.map (labelAt before) := by
  rw [mapCompose]
  exact mapsEqualOn _ _ order (fun p hp=>atomsHeld p (within p hp))
 have bonds := bondListRenaming rename injective order before.bonds after.bonds bondsHeld
 unfold wordForOrder
 change Code.mk ((order.map rename).map (labelAt after)) (sortBonds (after.bonds.map (wordBond (order.map rename))))=
  Code.mk (order.map (labelAt before)) (sortBonds (before.bonds.map (wordBond order)))
 rw [atoms,bonds]

theorem finiteCandidatesRenaming (before after : Graph) (rename : Nat → Nat)
 (injective : ∀a b,rename a=rename b→a=b) (cells : List (List Nat))
 (atomsHeld : ∀p,p∈positions before→labelAt after (rename p)=labelAt before p)
 (bondsHeld : BondsRenamed rename before.bonds after.bonds) (within : CellsWithin before cells) :
 candidates after (cells.map (List.map rename))=candidates before cells := by
 unfold candidates
 rw [cellProductRenaming,mapCompose]
 apply mapsEqualOn
 intro order generated
 exact finiteWordRenaming before after rename injective order atomsHeld bondsHeld
  (generatedOrderWithin before cells within order generated)

theorem finiteEnumerationRenaming (before after : Graph) (rename : Nat → Nat)
 (injective : ∀a b,rename a=rename b→a=b) (cells transformedCells : List (List Nat))
 (limit : SFT.Physics.CapabilityValues.PositiveCount)
 (atomsHeld : ∀p,p∈positions before→labelAt after (rename p)=labelAt before p)
 (bondsHeld : BondsRenamed rename before.bonds after.bonds) (within : CellsWithin before cells)
 (cellsHeld : PermutedCells (cells.map (List.map rename)) transformedCells) :
 enumerateCode after transformedCells limit=enumerateCode before cells limit := by
 have first := (MolecularGraphMinimum.originalEnumerationInputOrderIndependent after _ _ limit cellsHeld).symm
 apply first.trans
 unfold enumerateCode
 rw [permutationCountRenaming,finiteCandidatesRenaming before after rename injective cells atomsHeld bondsHeld within]

theorem returnedCanonicalWordCorrespondence (before after : Graph) (rename : Nat → Nat)
 (injective : ∀a b,rename a=rename b→a=b)
 (bondsHeld : BondsRenamed rename before.bonds after.bonds) (endpoints : EndpointsHeld before)
 (atomsHeld : ∀p,p∈positions before→labelAt after (rename p)=labelAt before p)
 (domainHeld : List.Perm (positions after) ((positions before).map rename))
 (steps : Nat) (partition : List (List Nat)) (limit : SFT.Physics.CapabilityValues.PositiveCount)
 (returned : runSteps before steps .initial=.finished partition) :
 canonicalGraphCodeAt after steps limit=canonicalGraphCodeAt before steps limit := by
 obtain ⟨newCells,afterReturned,cellsHeld⟩ := returnedCellsCorrespondence before after rename injective bondsHeld endpoints atomsHeld domainHeld steps partition returned
 rw [returnedCodeUsesOriginalEnumeration before steps partition limit returned,
  returnedCodeUsesOriginalEnumeration after steps newCells limit afterReturned]
 exact congrArg some (finiteEnumerationRenaming before after rename injective partition newCells limit atomsHeld bondsHeld
  (returnedCellsWithin before steps partition returned) cellsHeld)
end SFT.Chemistry.MolecularGraphFiniteWord
