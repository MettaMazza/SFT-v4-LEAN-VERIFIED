import SFT.MathematicsTranslation.AlgorithmFormsCommon
import SFT.MathematicsTranslation.AlgorithmObservations
namespace SFT.MathematicsTranslation.AlgorithmForms.Entry012
def group := "ALGX"
def slug := "shortest-path-and-path-composition-algorithms"
def observed : Bool := AlgorithmObservations.observation 12
def spec : LawSpec where
  claimId := "SFT-COMP-ALGX-SHORTEST-PATH-012"
  title := "Shortest-path and path-composition algorithms"
  statement := "Shortest-path computation composes exact nonnegative edge parts, retains the least discovered cost and reconstructible path for every reached vertex, and rejects any unregistered signed or hidden edge value."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-CPLXX-COMPLETENESS-033", "SFT-COMP-ALG-TREES-GRAPHS-001", "SFT-COMP-ALGX-GRAPH-REACHABILITY-011"]
  generationRule := "Generate the complete eight-axis ALGX-012 product before observation access."
  grammarBoundary := "Every positive finite ALGX-012 input organization, operational trace, invariant, exact result and registered successor boundary."
  dimensions := dimensions "path-composition-least-cost-ledger"
  exactResult := "ALGX-012 uniquely retains path-composition-least-cost-ledger, complete correctness custody, root forcing, post-registry execution and no extra rule."
  laws := ["Shortest-path computation composes exact nonnegative edge parts, retains the least discovered cost and reconstructible path for every reached vertex, and rejects any unregistered signed or hidden edge value.", "shortest_path"]
  inductionBase := "The least algorithm has one canonical input, one lawful operation and one retained result witness."
  inductionStep := "Adding one input item, relation row, transition or subproblem preserves prior invariants and generates every new lawful case exactly once."
  boundaryExclusions := ["no axiom, imported algorithm theorem answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden branch, sampled input support, unregistered oracle or stochastic cause", "no library implementation or favorable benchmark substitutes for the mathematical algorithm", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-algorithm-execution","shortest_path",observed⟩, ⟨"complete-algorithm-census","Every declared input, trace, invariant, result and guarantee is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns shortest-path and path-composition algorithms and forbids omission or duplicate ownership."
  derivation := "Shortest-path computation composes exact nonnegative edge parts, retains the least discovered cost and reconstructible path for every reached vertex, and rejects any unregistered signed or hidden edge value."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact execution and reject four adverse controls."
  limitations := "The claim closes the declared mathematical algorithm; software and hardware implementations remain downstream."
  correspondenceTerms := ["shortest-path and path-composition algorithms"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.AlgorithmForms.Entry012
