import SFT.MathematicsTranslation.AlgorithmFormsCommon
import SFT.MathematicsTranslation.AlgorithmObservations
namespace SFT.MathematicsTranslation.AlgorithmForms.Entry021
def group := "ALGX"
def slug := "greedy-choice-admissibility-boundary"
def observed : Bool := AlgorithmObservations.observation 21
def spec : LawSpec where
  claimId := "SFT-COMP-ALGX-GREEDY-BOUNDARY-021"
  title := "Greedy-choice admissibility boundary"
  statement := "A greedy choice is admissible only when a complete exchange certificate transforms every optimum into one containing the chosen element without worsening the exact objective; otherwise the greedy route remains unclosed."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-CPLXX-COMPLETENESS-033", "SFT-COMP-ALG-OPTIMIZATION-001", "SFT-COMP-ALGX-DYNAMIC-PROGRAMMING-020"]
  generationRule := "Generate the complete eight-axis ALGX-021 product before observation access."
  grammarBoundary := "Every positive finite ALGX-021 input organization, operational trace, invariant, exact result and registered successor boundary."
  dimensions := dimensions "exchange-certified-greedy-choice"
  exactResult := "ALGX-021 uniquely retains exchange-certified-greedy-choice, complete correctness custody, root forcing, post-registry execution and no extra rule."
  laws := ["A greedy choice is admissible only when a complete exchange certificate transforms every optimum into one containing the chosen element without worsening the exact objective; otherwise the greedy route remains unclosed.", "greedy_boundary"]
  inductionBase := "The least algorithm has one canonical input, one lawful operation and one retained result witness."
  inductionStep := "Adding one input item, relation row, transition or subproblem preserves prior invariants and generates every new lawful case exactly once."
  boundaryExclusions := ["no axiom, imported algorithm theorem answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden branch, sampled input support, unregistered oracle or stochastic cause", "no library implementation or favorable benchmark substitutes for the mathematical algorithm", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-algorithm-execution","greedy_boundary",observed⟩, ⟨"complete-algorithm-census","Every declared input, trace, invariant, result and guarantee is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns greedy-choice admissibility boundary and forbids omission or duplicate ownership."
  derivation := "A greedy choice is admissible only when a complete exchange certificate transforms every optimum into one containing the chosen element without worsening the exact objective; otherwise the greedy route remains unclosed."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact execution and reject four adverse controls."
  limitations := "The claim closes the declared mathematical algorithm; software and hardware implementations remain downstream."
  correspondenceTerms := ["greedy-choice admissibility boundary"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.AlgorithmForms.Entry021
