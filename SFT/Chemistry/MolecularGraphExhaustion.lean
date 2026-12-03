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
theorem selectionRetainsExactly (items : List Nat) (pair : Nat × List Nat)
 (selected : pair ∈ selections items) : List.Perm items (pair.1::pair.2) := by
 induction items generalizing pair with
 | nil=>cases selected
 | cons x xs ih=>
  cases selected with
  | head=>exact List.Perm.refl _
  | tail _ h=>
   obtain ⟨origin,present,equality⟩ := SFT.Foundation.Count.TraceDerivation.memMapPreimage _ _ _ h
   cases equality
   exact (List.Perm.cons x (ih origin present)).trans (List.Perm.swap origin.1 x origin.2)

theorem enumerationRetainsExactly (n : Nat) (items order : List Nat)
 (size : items.length=n) (generated : order ∈ permutationsAt n items) : List.Perm order items := by
 induction n generalizing items order with
 | zero=>
  cases items with
  | nil=>cases generated with
    | head=>exact .nil
    | tail _ h=>cases h
  | cons x xs=>cases size
 | succ n ih=>
  obtain ⟨pair,selected,mapped⟩ := SFT.Foundation.CommonRefinement.memFlatMapOrigin _ _ _ generated
  obtain ⟨suffix,present,equality⟩ := SFT.Foundation.Count.TraceDerivation.memMapPreimage _ _ _ mapped
  cases equality
  have original := selectionRetainsExactly items pair selected
  have lengths := permLength original
  have residualSize : pair.2.length=n := Nat.succ.inj (lengths.symm.trans size)
  exact (List.Perm.cons pair.1 (ih pair.2 suffix residualSize present)).trans original.symm

theorem originalPermutationCensusExact (items order : List Nat) :
 order ∈ permutations items ↔ List.Perm order items :=
 ⟨fun h=>enumerationRetainsExactly items.length items order rfl h,
  fun h=>completeOriginalPermutationCensus items order h⟩

theorem cellInputOrderIndependent (left right order : List Nat)
 (sameOccurrences : List.Perm left right) :
 order ∈ permutations left ↔ order ∈ permutations right :=
 ⟨fun h=>completeOriginalPermutationCensus right order
   ((originalPermutationCensusExact left order).mp h |>.trans sameOccurrences),
  fun h=>completeOriginalPermutationCensus left order
   ((originalPermutationCensusExact right order).mp h |>.trans sameOccurrences.symm)⟩
theorem generatedCellProductExact (cells : List (List Nat)) (order : List Nat) :
 order ∈ cellOrders cells ↔ ∃ parts, PermutedCells cells parts ∧ parts.flatten=order := by
 constructor
 · intro generated
   induction cells generalizing order with
   | nil=>cases generated with
     | head=>exact ⟨[],.nil,rfl⟩
     | tail _ h=>cases h
   | cons cell cells ih=>
    obtain ⟨first,selected,mapped⟩ := SFT.Foundation.CommonRefinement.memFlatMapOrigin _ _ _ generated
    obtain ⟨suffix,present,equality⟩ := SFT.Foundation.Count.TraceDerivation.memMapPreimage _ _ _ mapped
    obtain ⟨parts,retained,flat⟩ := ih suffix present
    refine ⟨first::parts,.cons ((originalPermutationCensusExact cell first).mp selected) retained,?_⟩
    change first++parts.flatten=order
    rw [flat]
    exact equality
 · intro ⟨parts,retained,equality⟩
   cases equality
   exact completeCellProduct cells parts retained

theorem cellProductInputOrderIndependent (left right : List (List Nat)) (order : List Nat)
 (sameCells : PermutedCells left right) :
 order ∈ cellOrders left ↔ order ∈ cellOrders right := by
 induction sameCells generalizing order with
 | nil=>exact Iff.rfl
 | @cons cell other cells others same tail ih=>
  constructor
  · intro generated
    obtain ⟨first,selected,mapped⟩ := SFT.Foundation.CommonRefinement.memFlatMapOrigin _ _ _ generated
    obtain ⟨suffix,present,equality⟩ := SFT.Foundation.Count.TraceDerivation.memMapPreimage _ _ _ mapped
    cases equality
    exact SFT.Foundation.CommonRefinement.memFlatMap _ _ first _
     ((cellInputOrderIndependent cell other first same.symm).mp selected)
     (mappedMember (fun rest=>first++rest) ((ih suffix).mp present))
  · intro generated
    obtain ⟨first,selected,mapped⟩ := SFT.Foundation.CommonRefinement.memFlatMapOrigin _ _ _ generated
    obtain ⟨suffix,present,equality⟩ := SFT.Foundation.Count.TraceDerivation.memMapPreimage _ _ _ mapped
    cases equality
    exact SFT.Foundation.CommonRefinement.memFlatMap _ _ first _
     ((cellInputOrderIndependent cell other first same.symm).mpr selected)
     (mappedMember (fun rest=>first++rest) ((ih suffix).mpr present))

theorem candidateWordSetInputOrderIndependent (graph : MolecularGraphCarrier.Graph)
 (left right : List (List Nat)) (code : Code) (sameCells : PermutedCells left right) :
 code ∈ candidates graph left ↔ code ∈ candidates graph right := by
 constructor
 · intro generated
   obtain ⟨order,present,equality⟩ := SFT.Foundation.Count.TraceDerivation.memMapPreimage _ _ _ generated
   cases equality
   exact mappedMember (wordForOrder graph) ((cellProductInputOrderIndependent left right order sameCells).mp present)
 · intro generated
   obtain ⟨order,present,equality⟩ := SFT.Foundation.Count.TraceDerivation.memMapPreimage _ _ _ generated
   cases equality
   exact mappedMember (wordForOrder graph) ((cellProductInputOrderIndependent left right order sameCells).mpr present)
theorem permutationCountInputOrderIndependent (left right : List (List Nat))
 (sameCells : PermutedCells left right) : permutationCount left=permutationCount right := by
 have counts : ∀ initial,
   left.foldl (fun n cell=>n*factorial cell.length) initial =
   right.foldl (fun n cell=>n*factorial cell.length) initial := by
  intro initial
  induction sameCells generalizing initial with
  | nil=>rfl
  | @cons cell other cells others same tail ih=>
   change cells.foldl (fun n cell=>n*factorial cell.length) (initial*factorial cell.length) =
    others.foldl (fun n cell=>n*factorial cell.length) (initial*factorial other.length)
   rw [permLength same]
   exact ih _
 exact counts 1
end SFT.Chemistry.MolecularGraphExhaustion
