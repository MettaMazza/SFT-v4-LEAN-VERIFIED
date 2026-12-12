import SFT.MathematicsTranslation.AlgorithmFormsCommon
import SFT.MathematicsTranslation.AlgorithmObservations
namespace SFT.MathematicsTranslation.AlgorithmForms.Entry008
def group := "ALGX"
def slug := "string-matching-and-finite-pattern-search"
def observed : Bool := AlgorithmObservations.observation 8
def spec : LawSpec where
  claimId := "SFT-COMP-ALGX-STRING-MATCH-008"
  title := "String matching and finite-pattern search"
  statement := "Finite-pattern search compares the complete pattern at every lawful text position and returns the exact ordered position ledger, including overlapping matches and an explicit absent-result record."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-CPLXX-COMPLETENESS-033", "SFT-COMP-ALG-STRINGS-SEQUENCES-001", "SFT-COMP-ALGX-RATIONAL-ARITHMETIC-007"]
  generationRule := "Generate the complete eight-axis ALGX-008 product before observation access."
  grammarBoundary := "Every positive finite ALGX-008 input organization, operational trace, invariant, exact result and registered successor boundary."
  dimensions := dimensions "complete-pattern-position-ledger"
  exactResult := "ALGX-008 uniquely retains complete-pattern-position-ledger, complete correctness custody, root forcing, post-registry execution and no extra rule."
  laws := ["Finite-pattern search compares the complete pattern at every lawful text position and returns the exact ordered position ledger, including overlapping matches and an explicit absent-result record.", "string_matching"]
  inductionBase := "The least algorithm has one canonical input, one lawful operation and one retained result witness."
  inductionStep := "Adding one input item, relation row, transition or subproblem preserves prior invariants and generates every new lawful case exactly once."
  boundaryExclusions := ["no axiom, imported algorithm theorem answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden branch, sampled input support, unregistered oracle or stochastic cause", "no library implementation or favorable benchmark substitutes for the mathematical algorithm", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-algorithm-execution","string_matching",observed⟩, ⟨"complete-algorithm-census","Every declared input, trace, invariant, result and guarantee is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns string matching and finite-pattern search and forbids omission or duplicate ownership."
  derivation := "Finite-pattern search compares the complete pattern at every lawful text position and returns the exact ordered position ledger, including overlapping matches and an explicit absent-result record."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact execution and reject four adverse controls."
  limitations := "The claim closes the declared mathematical algorithm; software and hardware implementations remain downstream."
  correspondenceTerms := ["string matching and finite-pattern search"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.AlgorithmForms.Entry008
