import SFT.MathematicsTranslation.AlgorithmFormsCommon
import SFT.MathematicsTranslation.AlgorithmObservations
namespace SFT.MathematicsTranslation.AlgorithmForms.Entry007
def group := "ALGX"
def slug := "exact-rational-part-arithmetic-algorithms"
def observed : Bool := AlgorithmObservations.observation 7
def spec : LawSpec where
  claimId := "SFT-COMP-ALGX-RATIONAL-ARITHMETIC-007"
  title := "Exact rational-part arithmetic algorithms"
  statement := "Rational-part arithmetic uses exact common refinement for addition and complete product refinement for multiplication; every result remains a finite part of a generated whole with canonical reduction."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-CPLXX-COMPLETENESS-033", "SFT-COMP-ALG-ARITHMETIC-001", "SFT-COMP-ALGX-GCD-MODULAR-006"]
  generationRule := "Generate the complete eight-axis ALGX-007 product before observation access."
  grammarBoundary := "Every positive finite ALGX-007 input organization, operational trace, invariant, exact result and registered successor boundary."
  dimensions := dimensions "exact-common-refinement-rational-arithmetic"
  exactResult := "ALGX-007 uniquely retains exact-common-refinement-rational-arithmetic, complete correctness custody, root forcing, post-registry execution and no extra rule."
  laws := ["Rational-part arithmetic uses exact common refinement for addition and complete product refinement for multiplication; every result remains a finite part of a generated whole with canonical reduction.", "rational_arithmetic"]
  inductionBase := "The least algorithm has one canonical input, one lawful operation and one retained result witness."
  inductionStep := "Adding one input item, relation row, transition or subproblem preserves prior invariants and generates every new lawful case exactly once."
  boundaryExclusions := ["no axiom, imported algorithm theorem answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden branch, sampled input support, unregistered oracle or stochastic cause", "no library implementation or favorable benchmark substitutes for the mathematical algorithm", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-algorithm-execution","rational_arithmetic",observed⟩, ⟨"complete-algorithm-census","Every declared input, trace, invariant, result and guarantee is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns exact rational-part arithmetic algorithms and forbids omission or duplicate ownership."
  derivation := "Rational-part arithmetic uses exact common refinement for addition and complete product refinement for multiplication; every result remains a finite part of a generated whole with canonical reduction."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact execution and reject four adverse controls."
  limitations := "The claim closes the declared mathematical algorithm; software and hardware implementations remain downstream."
  correspondenceTerms := ["exact rational-part arithmetic algorithms"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.AlgorithmForms.Entry007
