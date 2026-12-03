import SFT.Chemistry.ChemicalAlgorithmCorrespondence
namespace SFT.Chemistry.ChemicalAlgorithmPermutation
open ChemicalAlgorithmCorrespondence MolecularGraphCarrier MolecularGraphRefinement
open SFT.Physics.CapabilityValues
theorem naturalListEqualSound (xs ys : List Nat) (equal : naturalListEqual xs ys=true) : xs=ys := by
 induction xs generalizing ys with
 | nil=>cases ys with
   | nil=>rfl
   | cons b rest=>cases equal
 | cons a rest ih=>
  cases ys with
  | nil=>cases equal
  | cons b tail=>
   have first : (a==b)=true := by
    cases h:a==b with
    | true=>rfl
    | false=>rw [naturalListEqual,h] at equal; cases equal
   have same:=Nat.eq_of_beq_eq_true first
   have remainder : naturalListEqual rest tail=true := by
    change ((a==b)&&naturalListEqual rest tail)=true at equal
    rw [first] at equal; exact equal
   cases same
   cases ih tail remainder
   rfl
theorem naturalListEqualReflexive (xs : List Nat) : naturalListEqual xs xs=true := by
 induction xs with
 | nil=>rfl
 | cons a rest ih=>
  have same : (a==a)=true := Nat.rec (motive:=fun n=>(n==n)=true) rfl (fun _ proof=>proof) a
  rw [naturalListEqual,same,ih]; rfl
theorem permutationGuardExact (graph : Graph) (permutation : List PositiveCount) :
 permutationAdmitted graph permutation=true ↔
 sortedRows (fun a b=>a≤b) (permutation.map PositiveCount.value)=
 (List.range graph.atoms.length).map (fun n=>n+1) := by
 constructor
 · exact naturalListEqualSound _ _
 · intro same
   unfold permutationAdmitted
   rw [same]; exact naturalListEqualReflexive _
end SFT.Chemistry.ChemicalAlgorithmPermutation
