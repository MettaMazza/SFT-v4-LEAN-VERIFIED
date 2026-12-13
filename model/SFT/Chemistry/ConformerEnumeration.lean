import SFT.Chemistry.MolecularGraphCarrier
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.ConformerEnumeration
open MolecularGraphCarrier SFT.Physics.CapabilityValues
-- Exact original HeldLabel objects; no numerical or angular replacement.
def fibreA : HeldLabel := ⟨"fold-fibre","fibre-a",by decide,by decide⟩
def fibreB : HeldLabel := ⟨"fold-fibre","fibre-b",by decide,by decide⟩
def sameEndpoints (left right : Bond) : Bool :=
 let a:=endpoints left
 let b:=endpoints right
 a.1==b.1 && a.2==b.2
def distinctRotors : List Bond → Bool
 | []=>true
 | first::rest=>!(rest.any (sameEndpoints first)) && distinctRotors rest
def conformerWords : Nat → List (List HeldLabel)
 | 0=>[[]]
 | n+1=>(conformerWords n).map (List.cons fibreA) ++ (conformerWords n).map (List.cons fibreB)
def enumerateConformerWords (rotors : List Bond) : Except String (List (List HeldLabel)) :=
 if !distinctRotors rotors then .error "rotor support contains duplicates"
 else .ok (conformerWords rotors.length)
inductive FibreWord : Nat → List HeldLabel → Prop where
 | nil : FibreWord 0 []
 | a {n word} : FibreWord n word → FibreWord (n+1) (fibreA::word)
 | b {n word} : FibreWord n word → FibreWord (n+1) (fibreB::word)
private theorem mapped {α β : Type} (f : α → β) {x : α} {xs : List α}
 (h : x∈xs) : f x∈xs.map f := by
 induction xs with
 | nil=>cases h
 | cons a xs ih=>cases h with
   | head=>exact List.Mem.head _
   | tail _ h=>exact List.Mem.tail _ (ih h)
private theorem appendOrigin (xs ys : List α) (x : α) (h : x∈xs++ys) : x∈xs ∨ x∈ys := by
 induction xs with
 | nil=>exact Or.inr h
 | cons a xs ih=>cases h with
   | head=>exact Or.inl (List.Mem.head _)
   | tail _ h=>cases ih h with
     | inl h=>exact Or.inl (List.Mem.tail _ h)
     | inr h=>exact Or.inr h
theorem censusSound (n : Nat) (word : List HeldLabel) (held : word∈conformerWords n) : FibreWord n word := by
 induction n generalizing word with
 | zero=>cases held with
   | head=>exact .nil
   | tail _ h=>cases h
 | succ n ih=>cases appendOrigin _ _ word held with
   | inl h=>
    obtain ⟨rest,member,same⟩ := SFT.Foundation.Count.TraceDerivation.memMapPreimage _ _ _ h
    cases same
    exact .a (ih rest member)
   | inr h=>
    obtain ⟨rest,member,same⟩ := SFT.Foundation.Count.TraceDerivation.memMapPreimage _ _ _ h
    cases same
    exact .b (ih rest member)
theorem censusComplete (n : Nat) (word : List HeldLabel) (admitted : FibreWord n word) : word∈conformerWords n := by
 induction admitted with
 | nil=>exact List.Mem.head _
 | a h ih=>exact SFT.Foundation.Count.TraceDerivation.memAppendLeft _ _ _ (mapped _ ih)
 | b h ih=>exact SFT.Foundation.Count.TraceDerivation.memAppendRight _ _ _ (mapped _ ih)
theorem censusExact (n : Nat) (word : List HeldLabel) : word∈conformerWords n ↔ FibreWord n word :=
 ⟨censusSound n word,censusComplete n word⟩
theorem wordLength (n : Nat) (word : List HeldLabel) (h : FibreWord n word) : word.length=n := by
 induction h with
 | nil=>rfl
 | a h ih=>exact congrArg Nat.succ ih
 | b h ih=>exact congrArg Nat.succ ih
private theorem appendLength (xs ys : List α) : (xs++ys).length=xs.length+ys.length := by
 induction xs with
 | nil=>change ys.length=0+ys.length; rw [Nat.zero_add]
 | cons x xs ih=>change (xs++ys).length+1=(xs.length+1)+ys.length
                 rw [ih,Nat.succ_add]
theorem wordCount (n : Nat) : (conformerWords n).length=2^n := by
 induction n with
 | zero=>rfl
 | succ n ih=>
  rw [conformerWords,appendLength,SFT.Foundation.CommonRefinement.mapLength,SFT.Foundation.CommonRefinement.mapLength,ih,Nat.pow_succ]
  rw [Nat.mul_succ,Nat.mul_succ,Nat.mul_zero,Nat.zero_add]
theorem acceptedCensus (rotors : List Bond) (admitted : distinctRotors rotors=true) :
 enumerateConformerWords rotors=.ok (conformerWords rotors.length) := by
 unfold enumerateConformerWords
 rw [admitted]; rfl
theorem duplicatesRejected (rotors : List Bond) (duplicate : distinctRotors rotors=false) :
 enumerateConformerWords rotors=.error "rotor support contains duplicates" := by
 unfold enumerateConformerWords
 rw [duplicate]; rfl
theorem emptyRotorCensus : enumerateConformerWords []=.ok [[]] := rfl
end SFT.Chemistry.ConformerEnumeration
