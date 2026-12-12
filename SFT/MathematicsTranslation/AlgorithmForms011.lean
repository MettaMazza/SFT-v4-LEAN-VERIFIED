import SFT.MathematicsTranslation.AlgorithmFormsCommon
import SFT.MathematicsTranslation.AlgorithmObservations
namespace SFT.MathematicsTranslation.AlgorithmForms.Entry011
def group := "ALGX"
def slug := "graph-traversal-and-reachability"
def observed : Bool := AlgorithmObservations.observation 11
def spec : LawSpec where
  claimId := "SFT-COMP-ALGX-GRAPH-REACHABILITY-011"
  title := "Graph traversal and reachability"
  statement := "Graph reachability is the least successor closure of a declared source under complete adjacency; traversal retains frontier order, predecessor witnesses and every reached vertex exactly once."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-CPLXX-COMPLETENESS-033", "SFT-COMP-ALG-TREES-GRAPHS-001", "SFT-COMP-ALGX-TREE-ORGANIZATION-010"]
  generationRule := "Generate the complete eight-axis ALGX-011 product before observation access."
  grammarBoundary := "Every positive finite ALGX-011 input organization, operational trace, invariant, exact result and registered successor boundary."
  dimensions := dimensions "frontier-complete-reachability"
  exactResult := "ALGX-011 uniquely retains frontier-complete-reachability, complete correctness custody, root forcing, post-registry execution and no extra rule."
  laws := ["Graph reachability is the least successor closure of a declared source under complete adjacency; traversal retains frontier order, predecessor witnesses and every reached vertex exactly once.", "graph_reachability"]
  inductionBase := "The least algorithm has one canonical input, one lawful operation and one retained result witness."
  inductionStep := "Adding one input item, relation row, transition or subproblem preserves prior invariants and generates every new lawful case exactly once."
  boundaryExclusions := ["no axiom, imported algorithm theorem answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden branch, sampled input support, unregistered oracle or stochastic cause", "no library implementation or favorable benchmark substitutes for the mathematical algorithm", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-algorithm-execution","graph_reachability",observed⟩, ⟨"complete-algorithm-census","Every declared input, trace, invariant, result and guarantee is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns graph traversal and reachability and forbids omission or duplicate ownership."
  derivation := "Graph reachability is the least successor closure of a declared source under complete adjacency; traversal retains frontier order, predecessor witnesses and every reached vertex exactly once."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact execution and reject four adverse controls."
  limitations := "The claim closes the declared mathematical algorithm; software and hardware implementations remain downstream."
  correspondenceTerms := ["graph traversal and reachability"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.AlgorithmForms.Entry011
