import SFT.Chemistry.MolecularGraphEnumeration
import Init.Data.List.Perm
namespace SFT.Chemistry.MolecularGraphExhaustion
open MolecularGraphEnumeration
private theorem mappedMember {α β : Type} (f : α → β) {a : α} {xs : List α}
 (h : a ∈ xs) : f a ∈ xs.map f := by
 induction xs with
 | nil=>cases h
 | cons x xs ih=>cases h with
   | head=>exact List.Mem.head _
   | tail _ h=>exact List.Mem.tail _ (ih h)
private theorem permMember {a : Nat} {xs ys : List Nat} (p : List.Perm xs ys)
 (h : a ∈ xs) : a ∈ ys := by
 induction p with
 | nil=>exact h
 | cons x p ih=>cases h with
   | head=>exact List.Mem.head _
   | tail _ h=>exact List.Mem.tail _ (ih h)
 | swap x y rest=>cases h with
   | head=>exact List.Mem.tail _ (List.Mem.head _)
   | tail _ h=>cases h with
     | head=>exact List.Mem.head _
     | tail _ h=>exact List.Mem.tail _ (List.Mem.tail _ h)
 | trans p q ih jq=>exact jq (ih h)
private theorem permLength {xs ys : List Nat} (p : List.Perm xs ys) : xs.length=ys.length := by
 induction p with
 | nil=>rfl
 | cons x p ih=>exact congrArg Nat.succ ih
 | swap=>rfl
 | trans p q ih jq=>exact ih.trans jq
private theorem cancelOccurrence {a : Nat} {l₁ l₂ r₁ r₂ : List Nat} :
 List.Perm (l₁ ++ a::r₁) (l₂ ++ a::r₂) → List.Perm (l₁++r₁) (l₂++r₂) := by
 suffices ∀ s₁ s₂ (_ : List.Perm s₁ s₂) {l₁ l₂ r₁ r₂},
   l₁ ++ a::r₁=s₁ → l₂ ++ a::r₂=s₂ → List.Perm (l₁++r₁) (l₂++r₂) from (this _ _ · rfl rfl)
 intro s₁ s₂ p
 induction p using List.Perm.recOnSwap' with intro l₁ l₂ r₁ r₂ e₁ e₂
 | nil=>cases l₁ <;> cases e₁
 | cons x p ih=>
  cases l₁ <;> cases l₂ <;> dsimp at e₁ e₂ <;> injections <;> subst_vars
  · exact p
  · exact p.trans List.perm_middle
  · exact List.perm_middle.symm.trans p
  · exact (ih rfl rfl).cons _
 | swap' x y p ih=>
  obtain _ | ⟨y,_ | ⟨z,l₁⟩⟩ := l₁
   <;> obtain _ | ⟨u,_ | ⟨v,l₂⟩⟩ := l₂
   <;> dsimp at e₁ e₂ <;> injections <;> subst_vars
   <;> try exact p.cons _
  · exact (p.trans List.perm_middle).cons u
  · exact ((p.trans List.perm_middle).cons _).trans (List.Perm.swap _ _ _)
  · exact (List.perm_middle.symm.trans p).cons y
  · exact (List.Perm.swap _ _ _).trans ((List.perm_middle.symm.trans p).cons u)
  · exact (ih rfl rfl).swap' _ _
 | trans p q ih jq=>
  subst e₁ e₂
  obtain ⟨l₂,r₂,e⟩ := List.append_of_mem (permMember p (SFT.Foundation.Count.TraceDerivation.memAppendRight a _ _ (List.Mem.head _)))
  subst e
  exact (ih rfl rfl).trans (jq rfl rfl)
private theorem cancelHead {a : Nat} {xs ys : List Nat} (p : List.Perm (a::xs) (a::ys)) : List.Perm xs ys :=
 cancelOccurrence (l₁:=[]) (l₂:=[]) p

-- Every occurrence selected by itertools.permutations has its original
-- residual carrier; conversely every permutation is present in that census.
theorem selectionForMember (a : Nat) (items : List Nat) (member : a ∈ items) :
 ∃ rest, (a,rest) ∈ selections items ∧ List.Perm items (a::rest) := by
 induction items with
 | nil=>cases member
 | cons x xs ih=>
  cases member with
  | head=>exact ⟨xs,List.Mem.head _,List.Perm.refl _⟩
  | tail _ h=>
   obtain ⟨rest,present,permuted⟩ := ih h
   refine ⟨x::rest,List.Mem.tail _ ?_,?_⟩
   · exact mappedMember (fun pair : Nat × List Nat => (pair.1,x::pair.2)) present
   · exact (List.Perm.cons x permuted).trans (List.Perm.swap a x rest)

theorem everyPermutation (order items : List Nat) (equivalent : List.Perm order items) :
 order ∈ permutationsAt order.length items := by
 induction order generalizing items with
 | nil=>exact List.Mem.head _
 | cons a rest ih=>
  have present : a ∈ items := permMember equivalent (List.Mem.head _)
  obtain ⟨remaining,selected,reconstruction⟩ := selectionForMember a items present
  have residual : List.Perm rest remaining := cancelHead (equivalent.trans reconstruction)
  have recursive := ih remaining residual
  exact SFT.Foundation.CommonRefinement.memFlatMap _ _ (a,remaining) _ selected
   (mappedMember (List.cons a) recursive)

theorem completeOriginalPermutationCensus (items order : List Nat)
 (equivalent : List.Perm order items) : order ∈ permutations items := by
 unfold permutations
 rw [← permLength equivalent]
 exact everyPermutation order items equivalent
inductive PermutedCells : List (List Nat) → List (List Nat) → Prop where
 | nil : PermutedCells [] []
 | cons {cell order : List Nat} {cells orders : List (List Nat)} :
   List.Perm order cell → PermutedCells cells orders → PermutedCells (cell::cells) (order::orders)
theorem completeCellProduct (cells orders : List (List Nat))
 (permuted : PermutedCells cells orders) :
 orders.flatten ∈ cellOrders cells := by
 induction permuted with
 | nil=>exact List.Mem.head _
 | @cons cell order cells orders h tail ih=>
  exact SFT.Foundation.CommonRefinement.memFlatMap _ _ order _
   (completeOriginalPermutationCensus cell order h)
   (mappedMember (fun suffix => order++suffix) ih)
end SFT.Chemistry.MolecularGraphExhaustion
