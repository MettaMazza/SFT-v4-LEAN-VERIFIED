import SFT.Chemistry.MolecularGraphWordOrder
import SFT.Chemistry.MolecularGraphExhaustion
namespace SFT.Chemistry.MolecularGraphMinimum
open MolecularGraphEnumeration MolecularGraphWordOrder MolecularGraphExhaustion
-- The source's actual comparison and fold, with no supplied order assumptions.
def choose (a b : Code) : Code := if codeLE a b then a else b

theorem chosenBelowLeft (a b : Code) : codeLE (choose a b) a=true := by
 unfold choose
 split
 · exact codeOrder.reflexive a
 · rename_i notAB
   cases codeOrder.total a b with
   | inl h=>exact False.elim (notAB h)
   | inr h=>exact h
theorem chosenBelowRight (a b : Code) : codeLE (choose a b) b=true := by
 unfold choose
 split
 · assumption
 · exact codeOrder.reflexive b

theorem minimumFoldMember (rest : List Code) (best : Code) : rest.foldl choose best ∈ best::rest := by
 induction rest generalizing best with
 | nil=>exact List.Mem.head _
 | cons next rest ih=>
  change rest.foldl choose (choose best next) ∈ best::next::rest
  unfold choose
  split
  · have lift : ∀ value : Code,value∈best::rest → value∈best::next::rest := by
     intro value h
     cases h with
     | head=>exact List.Mem.head _
     | tail _ h=>exact List.Mem.tail _ (List.Mem.tail _ h)
    exact lift _ (ih best)
  · exact List.Mem.tail _ (ih next)

theorem minimumFoldBounds (rest : List Code) (best : Code) :
 codeLE (rest.foldl choose best) best=true ∧
 ∀ candidate, candidate∈rest → codeLE (rest.foldl choose best) candidate=true := by
 induction rest generalizing best with
 | nil=>exact ⟨codeOrder.reflexive best,fun _ h=>nomatch h⟩
 | cons next rest ih=>
  have bounds := ih (choose best next)
  refine ⟨codeOrder.transitive _ _ _ bounds.1 (chosenBelowLeft best next),?_⟩
  intro candidate member
  cases member with
  | head=>exact codeOrder.transitive _ _ _ bounds.1 (chosenBelowRight best next)
  | tail _ h=>exact bounds.2 candidate h

theorem leastIsGeneratedMinimum (words : List Code) (word : Code) (returned : least words=some word) :
 word∈words ∧ ∀ candidate,candidate∈words → codeLE word candidate=true := by
 cases words with
 | nil=>cases returned
 | cons first rest=>
  have same : rest.foldl choose first=word := Option.some.inj returned
  cases same
  refine ⟨minimumFoldMember rest first,?_⟩
  intro candidate member
  have bounds := minimumFoldBounds rest first
  cases member with
  | head=>exact bounds.1
  | tail _ h=>exact bounds.2 candidate h

theorem leastIndependentOfCandidateOrder (left right : List Code)
 (sameWords : ∀ word, word∈left ↔ word∈right) : least left=least right := by
 cases left with
 | nil=>cases right with
   | nil=>rfl
   | cons first rest=>
    have bad := (sameWords first).mpr (List.Mem.head _)
    cases bad
 | cons first rest=>cases right with
   | nil=>
    have bad := (sameWords first).mp (List.Mem.head _)
    cases bad
   | cons other tail=>
    have a := leastIsGeneratedMinimum (first::rest) (rest.foldl choose first) rfl
    have b := leastIsGeneratedMinimum (other::tail) (tail.foldl choose other) rfl
    have ab := a.2 _ ((sameWords _).mpr b.1)
    have ba := b.2 _ ((sameWords _).mp a.1)
    exact congrArg some (codeOrder.antisymmetric _ _ ab ba)

theorem leastWordInputOrderIndependent (graph : MolecularGraphCarrier.Graph)
 (left right : List (List Nat)) (sameCells : PermutedCells left right) :
 least (candidates graph left)=least (candidates graph right) :=
 leastIndependentOfCandidateOrder _ _
  (fun code=>candidateWordSetInputOrderIndependent graph left right code sameCells)
theorem originalEnumerationInputOrderIndependent (graph : MolecularGraphCarrier.Graph)
 (left right : List (List Nat)) (limit : SFT.Physics.CapabilityValues.PositiveCount)
 (sameCells : PermutedCells left right) :
 enumerateCode graph left limit=enumerateCode graph right limit := by
 unfold enumerateCode
 rw [permutationCountInputOrderIndependent left right sameCells,
  leastWordInputOrderIndependent graph left right sameCells]
end SFT.Chemistry.MolecularGraphMinimum
