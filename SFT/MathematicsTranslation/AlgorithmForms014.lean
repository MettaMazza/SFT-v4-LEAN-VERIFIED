import SFT.MathematicsTranslation.AlgorithmFormsCommon
import SFT.MathematicsTranslation.AlgorithmObservations
namespace SFT.MathematicsTranslation.AlgorithmForms.Entry014
def group := "ALGX"
def slug := "network-flow-and-cut-algorithms"
def observed : Bool := AlgorithmObservations.observation 14
def spec : LawSpec where
  claimId := "SFT-COMP-ALGX-FLOW-CUT-014"
  title := "Network flow and cut algorithms"
  statement := "A network flow retains per-edge capacity and transported parts, conserves every internal carrier, and is maximal only when an exact source-sink cut with equal capacity is independently reconstructed."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-CPLXX-COMPLETENESS-033", "SFT-COMP-ALG-TREES-GRAPHS-001", "SFT-COMP-ALGX-SPANNING-CONNECTIVITY-013"]
  generationRule := "Generate the complete eight-axis ALGX-014 product before observation access."
  grammarBoundary := "Every positive finite ALGX-014 input organization, operational trace, invariant, exact result and registered successor boundary."
  dimensions := dimensions "flow-conservation-cut-equality"
  exactResult := "ALGX-014 uniquely retains flow-conservation-cut-equality, complete correctness custody, root forcing, post-registry execution and no extra rule."
  laws := ["A network flow retains per-edge capacity and transported parts, conserves every internal carrier, and is maximal only when an exact source-sink cut with equal capacity is independently reconstructed.", "flow_cut"]
  inductionBase := "The least algorithm has one canonical input, one lawful operation and one retained result witness."
  inductionStep := "Adding one input item, relation row, transition or subproblem preserves prior invariants and generates every new lawful case exactly once."
  boundaryExclusions := ["no axiom, imported algorithm theorem answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden branch, sampled input support, unregistered oracle or stochastic cause", "no library implementation or favorable benchmark substitutes for the mathematical algorithm", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-algorithm-execution","flow_cut",observed⟩, ⟨"complete-algorithm-census","Every declared input, trace, invariant, result and guarantee is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns network flow and cut algorithms and forbids omission or duplicate ownership."
  derivation := "A network flow retains per-edge capacity and transported parts, conserves every internal carrier, and is maximal only when an exact source-sink cut with equal capacity is independently reconstructed."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact execution and reject four adverse controls."
  limitations := "The claim closes the declared mathematical algorithm; software and hardware implementations remain downstream."
  correspondenceTerms := ["network flow and cut algorithms"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.AlgorithmForms.Entry014
