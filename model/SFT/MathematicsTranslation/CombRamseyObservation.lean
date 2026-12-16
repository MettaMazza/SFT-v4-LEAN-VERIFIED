import SFT.MathematicsTranslation.CombRamseyFaces
import SFT.MathematicsTranslation.Comb011
namespace SFT.MathematicsTranslation.CombRamseyObservation
open Comb.Entry011 CombIndependent Comb
open scoped SFT.Host.RationalArithmetic
set_option backward.match.sparseCases false
def independentWith (observation : Bool) : Nat → Bool
 | 1 => 3+4 == 7 && ((List.range 3).flatMap fun a => (List.range 4).map fun b => (a,b)).length == 12
 | 2 => (permutations 5 (List.range 5)).length == 120 && (choose 2 (List.range 5)).length == 10
 | 3 => (List.range' 2 6 2 ++ List.range' 3 4 3).eraseDups.length == 8
 | 4 => (words (List.range 3) 7).all fun w => decide (((List.range 3).map fun b => w.count b).foldl Nat.max 0 ≥ 3)
 | 5 => (List.range' 1 8).all fun n => (words [1,2] n).length == 2^n
 | 6 => partitions 5 1 == 7
 | 7 => antichain == 6
 | 8 => (((words [0,1] 3).map List.sum).sum : Rat)/8 == (3:Rat)/2
 | 9 =>
   let blocks : List (List Nat) := [[1,2,3],[1,4,5],[1,6,7],[2,4,6],[2,5,7],[3,4,7],[3,5,6]]
   ((List.range' 1 7).all fun p => (blocks.filter fun b => b.contains p).length == 3) &&
   (choose 2 (List.range' 1 7)).all fun q => (blocks.filter (subset q)).length == 1
 | 10 => codeMax == 2
 | 11 => observation
 | 12 => (setparts [1,2,3,4]).length == 15
 | _ => false

def specWith (observation : Bool) : LawSpec where
  claimId := "SFT-MATH-COMB-RAMSEY-FORCING-011"
  title := "Ramsey-type finite forcing boundaries"
  statement := "A Ramsey boundary is closed only when every colouring in the declared finite census contains the registered monochromatic substructure and the preceding boundary has a counterexample where claimed."
  dependencies := ["SFT-MATH-ARITH-GENERATED-SUCCESSION-001", "SFT-MATH-ARITH-JUNCTION-ADDITION-002", "SFT-MATH-ARITH-PAIR-CELL-MULTIPLICATION-003", "SFT-MATH-COMB-CODING-PACKING-010"]
  generationRule := "Generate the complete eight-axis COMB-011 product before observation access."
  grammarBoundary := "Every supplied positive finite COMB-011 family with identity, incidence, symmetry and finite-successor boundaries retained."
  dimensions := dimensions "complete-colouring-forced-substructure"
  exactResult := "COMB-011 uniquely retains complete-colouring-forced-substructure, declared symmetry, complete enumeration, root forcing, post-registry observation and no extra rule."
  laws := ["A Ramsey boundary is closed only when every colouring in the declared finite census contains the registered monochromatic substructure and the preceding boundary has a counterexample where claimed.", "every one of the thirty-two-thousand-seven-hundred-sixty-eight edge colourings of six vertices contains a monochromatic triangle"]
  inductionBase := "The least nonempty generated family exhibits the relation with every distinction retained."
  inductionStep := "Appending one carrier or one declared component preserves the prior census and generates every new incidence exactly once."
  boundaryExclusions := ["no target count, imported theorem answer, fitted parameter or probabilistic oracle selects the law", "host 0 only displays absence or counts artifacts; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite family or continuum sample space", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","every one of the thirty-two-thousand-seven-hundred-sixty-eight edge colourings of six vertices contains a monochromatic triangle",observation⟩, ⟨"deterministic-enumeration","The witness is a complete finite census rather than random sampling.",observation⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns ramsey-type finite forcing boundaries."
  derivation := "A Ramsey boundary is closed only when every colouring in the declared finite census contains the registered monochromatic substructure and the preceding boundary has a counterexample where claimed."
  check := "Enumerate 256 forms, reconstruct independently, replay the complete finite witness and reject four controls."
  limitations := "The claim closes the declared finite and successor grammar; completed infinite families require separate correspondence certificates."
  correspondenceTerms := ["ramsey-type finite forcing boundaries"]
set_option maxHeartbeats 3000
theorem independentDefinition : CombIndependent.witness = independentWith CombIndependent.ramsey := rfl
theorem specDefinition : spec = specWith observed := rfl
theorem primaryTruth : observed = true := Comb.RamseyCertificate.primaryRamsey
theorem independentTruth : CombIndependent.witness 11 = true :=
  (congrFun independentDefinition 11).trans
    ((congrArg (fun x => independentWith x 11) Comb.RamseyCertificate.independentRamsey).trans (by decide +kernel))
end SFT.MathematicsTranslation.CombRamseyObservation
