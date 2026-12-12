import SFT.MathematicsTranslation.AlgorithmFormsCommon
import SFT.MathematicsTranslation.AlgorithmObservations
namespace SFT.MathematicsTranslation.AlgorithmForms.Entry020
def group := "ALGX"
def slug := "dynamic-programming-optimal-substructure-law"
def observed : Bool := AlgorithmObservations.observation 20
def spec : LawSpec where
  claimId := "SFT-COMP-ALGX-DYNAMIC-PROGRAMMING-020"
  title := "Dynamic-programming optimal-substructure law"
  statement := "Dynamic programming is forced when subproblems recur with identical canonical identity: each is solved once, every dependency is retained, and the terminal table composes the exact optimal or counting result."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-CPLXX-COMPLETENESS-033", "SFT-COMP-ALG-DYNAMIC-PROGRAMMING-001", "SFT-COMP-ALGX-CONVEX-HULL-019"]
  generationRule := "Generate the complete eight-axis ALGX-020 product before observation access."
  grammarBoundary := "Every positive finite ALGX-020 input organization, operational trace, invariant, exact result and registered successor boundary."
  dimensions := dimensions "overlap-reconciled-subproblem-table"
  exactResult := "ALGX-020 uniquely retains overlap-reconciled-subproblem-table, complete correctness custody, root forcing, post-registry execution and no extra rule."
  laws := ["Dynamic programming is forced when subproblems recur with identical canonical identity: each is solved once, every dependency is retained, and the terminal table composes the exact optimal or counting result.", "dynamic_programming"]
  inductionBase := "The least algorithm has one canonical input, one lawful operation and one retained result witness."
  inductionStep := "Adding one input item, relation row, transition or subproblem preserves prior invariants and generates every new lawful case exactly once."
  boundaryExclusions := ["no axiom, imported algorithm theorem answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden branch, sampled input support, unregistered oracle or stochastic cause", "no library implementation or favorable benchmark substitutes for the mathematical algorithm", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-algorithm-execution","dynamic_programming",observed⟩, ⟨"complete-algorithm-census","Every declared input, trace, invariant, result and guarantee is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns dynamic-programming optimal-substructure law and forbids omission or duplicate ownership."
  derivation := "Dynamic programming is forced when subproblems recur with identical canonical identity: each is solved once, every dependency is retained, and the terminal table composes the exact optimal or counting result."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact execution and reject four adverse controls."
  limitations := "The claim closes the declared mathematical algorithm; software and hardware implementations remain downstream."
  correspondenceTerms := ["dynamic-programming optimal-substructure law"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.AlgorithmForms.Entry020
