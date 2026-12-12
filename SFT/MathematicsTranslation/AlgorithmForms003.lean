import SFT.MathematicsTranslation.AlgorithmFormsCommon
import SFT.MathematicsTranslation.AlgorithmObservations
namespace SFT.MathematicsTranslation.AlgorithmForms.Entry003
def group := "ALGX"
def slug := "comparison-sorting-and-permutation-custody"
def observed : Bool := AlgorithmObservations.observation 3
def spec : LawSpec where
  claimId := "SFT-COMP-ALGX-COMPARISON-SORT-003"
  title := "Comparison sorting and permutation custody"
  statement := "Comparison sorting returns a nondecreasing permutation of the complete input multiset; every duplication and original identity is retained, and its comparison trace certifies both order and permutation custody."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-CPLXX-COMPLETENESS-033", "SFT-COMP-ALG-SEARCH-ORDER-001", "SFT-COMP-ALGX-SEARCH-002"]
  generationRule := "Generate the complete eight-axis ALGX-003 product before observation access."
  grammarBoundary := "Every positive finite ALGX-003 input organization, operational trace, invariant, exact result and registered successor boundary."
  dimensions := dimensions "stable-permutation-preserving-order"
  exactResult := "ALGX-003 uniquely retains stable-permutation-preserving-order, complete correctness custody, root forcing, post-registry execution and no extra rule."
  laws := ["Comparison sorting returns a nondecreasing permutation of the complete input multiset; every duplication and original identity is retained, and its comparison trace certifies both order and permutation custody.", "comparison_sort"]
  inductionBase := "The least algorithm has one canonical input, one lawful operation and one retained result witness."
  inductionStep := "Adding one input item, relation row, transition or subproblem preserves prior invariants and generates every new lawful case exactly once."
  boundaryExclusions := ["no axiom, imported algorithm theorem answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden branch, sampled input support, unregistered oracle or stochastic cause", "no library implementation or favorable benchmark substitutes for the mathematical algorithm", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-algorithm-execution","comparison_sort",observed⟩, ⟨"complete-algorithm-census","Every declared input, trace, invariant, result and guarantee is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns comparison sorting and permutation custody and forbids omission or duplicate ownership."
  derivation := "Comparison sorting returns a nondecreasing permutation of the complete input multiset; every duplication and original identity is retained, and its comparison trace certifies both order and permutation custody."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact execution and reject four adverse controls."
  limitations := "The claim closes the declared mathematical algorithm; software and hardware implementations remain downstream."
  correspondenceTerms := ["comparison sorting and permutation custody"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.AlgorithmForms.Entry003
