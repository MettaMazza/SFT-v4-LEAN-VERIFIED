import SFT.Chemistry.ConstitutionalIsomer
import SFT.Chemistry.MolecularGraphRefinement
namespace SFT.Chemistry.ConstitutionalIsomerCensus
open ConstitutionalIsomer MolecularGraphCarrier MolecularGraphEnumeration
private theorem mapped {α β : Type} (f : α → β) {x : α} {xs : List α}
 (h : x∈xs) : f x∈xs.map f := by
 induction xs with
 | nil=>cases h
 | cons a xs ih=>cases h with
   | head=>exact List.Mem.head _
   | tail _ h=>exact List.Mem.tail _ (ih h)
private theorem rangeMember (n i : Nat) (h : i<n) : i∈List.range n := by
 induction n generalizing i with
 | zero=>exact False.elim (Nat.not_lt_zero _ h)
 | succ n ih=>
  rw [SFT.Host.SHA256Chunks.rangeShift]
  cases i with
  | zero=>exact List.Mem.head _
  | succ i=>exact List.Mem.tail 0 (mapped Nat.succ (ih i (Nat.lt_of_succ_lt_succ h)))
private theorem rangeBound (n i : Nat) (h : i∈List.range n) : i<n := by
 induction n generalizing i with
 | zero=>cases h
 | succ n ih=>
  rw [SFT.Host.SHA256Chunks.rangeShift] at h
  cases h with
  | head=>exact Nat.zero_lt_succ n
  | tail _ ht=>
   obtain ⟨j,hj,eq⟩ := SFT.Foundation.Count.TraceDerivation.memMapPreimage _ _ _ ht
   cases eq
   exact Nat.succ_lt_succ (ih j hj)
private theorem positivePower (n : Nat) : 0<2^n := by
 induction n with
 | zero=>exact Nat.zero_lt_succ 0
 | succ n ih=>rw [Nat.pow_succ]; exact Nat.mul_pos ih (Nat.zero_lt_succ 1)
-- Every and only the source's positive masks below 2^|edges| are enumerated.
theorem maskCensusExact (edgeCount mask : Nat) :
 mask∈masks edgeCount ↔ 0<mask ∧ mask<2^edgeCount := by
 have positive := positivePower edgeCount
 generalize eq : 2^edgeCount = bound at positive ⊢
 cases bound with
 | zero=>exact False.elim (Nat.not_lt_zero _ positive)
 | succ bound=>
  unfold masks
  rw [eq,SFT.Host.SHA256Chunks.rangeShift]
  change mask ∈ (List.range bound).map Nat.succ ↔ _
  constructor
  · intro h
    obtain ⟨i,hi,same⟩ := SFT.Foundation.Count.TraceDerivation.memMapPreimage _ _ _ h
    cases same
    exact ⟨Nat.zero_lt_succ _,Nat.succ_lt_succ (rangeBound _ _ hi)⟩
  · intro h
    cases mask with
    | zero=>exact False.elim (Nat.not_lt_zero _ h.1)
    | succ i=>exact mapped Nat.succ (rangeMember _ _ (Nat.lt_of_succ_lt_succ h.2))

-- An accepted mask satisfies precisely the original constructor guards.
theorem candidateGuardSound (elements : List String) (edges : List Edge) (mask : Nat) (graph : Graph)
 (accepted : candidate elements edges mask=.ok (some graph)) :
 (selectedEdges edges mask).length=elements.length-1 ∧
 valenceAdmitted elements (selectedEdges edges mask)=true ∧
 graphForEdges elements (selectedEdges edges mask)=.ok graph ∧ connected graph=true := by
 unfold candidate at accepted
 dsimp only at accepted
 split at accepted
 · cases accepted
 · rename_i edgeGuard
   have edgeCount : (selectedEdges edges mask).length=elements.length-1 := by
    by_cases equal : (selectedEdges edges mask).length=elements.length-1
    · exact equal
    · apply False.elim
      apply edgeGuard
      change (!decide ((selectedEdges edges mask).length=elements.length-1))=true
      rw [decide_eq_false equal]; rfl
   split at accepted
   · cases accepted
   · rename_i valenceGuard
     have valence : valenceAdmitted elements (selectedEdges edges mask)=true := by
      cases h : valenceAdmitted elements (selectedEdges edges mask) with
      | false=>exact False.elim (valenceGuard (by rw [h]; rfl))
      | true=>rfl
     cases built : graphForEdges elements (selectedEdges edges mask) with
     | error error=>rw [built] at accepted; cases accepted
     | ok made=>
      rw [built] at accepted
      dsimp only [Bind.bind,Except.bind] at accepted
      split at accepted
      · rename_i connectedMade
        cases accepted
        exact ⟨edgeCount,valence,rfl,connectedMade⟩
      · cases accepted

theorem candidateGuardComplete (elements : List String) (edges : List Edge) (mask : Nat) (graph : Graph)
 (count : (selectedEdges edges mask).length=elements.length-1)
 (valence : valenceAdmitted elements (selectedEdges edges mask)=true)
 (built : graphForEdges elements (selectedEdges edges mask)=.ok graph)
 (joined : connected graph=true) : candidate elements edges mask=.ok (some graph) := by
 unfold candidate
 dsimp only
 have same : ((selectedEdges edges mask).length != elements.length-1)=false := by
  change (!decide ((selectedEdges edges mask).length=elements.length-1))=false
  rw [decide_eq_true count]; rfl
 rw [same,valence,built]
 dsimp only [Bool.not_true,Bool.false_eq_true,ite_false,Bind.bind,Except.bind]
 rw [joined]; rfl
end SFT.Chemistry.ConstitutionalIsomerCensus
