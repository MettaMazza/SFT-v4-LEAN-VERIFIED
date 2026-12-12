import SFT.MathematicsTranslation.AlgorithmFormsCommon
import SFT.MathematicsTranslation.AlgorithmObservations
namespace SFT.MathematicsTranslation.AlgorithmForms.Entry013
def group := "ALGX"
def slug := "spanning-tree-and-connectivity-algorithms"
def observed : Bool := AlgorithmObservations.observation 13
def spec : LawSpec where
  claimId := "SFT-COMP-ALGX-SPANNING-CONNECTIVITY-013"
  title := "Spanning-tree and connectivity algorithms"
  statement := "A spanning tree is a cycle-free edge subset reaching every vertex in the declared connected component; its predecessor edge for each nonroot vertex supplies the exact connectivity witness."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-CPLXX-COMPLETENESS-033", "SFT-COMP-ALG-TREES-GRAPHS-001", "SFT-COMP-ALGX-SHORTEST-PATH-012"]
  generationRule := "Generate the complete eight-axis ALGX-013 product before observation access."
  grammarBoundary := "Every positive finite ALGX-013 input organization, operational trace, invariant, exact result and registered successor boundary."
  dimensions := dimensions "cycle-free-connectivity-witness"
  exactResult := "ALGX-013 uniquely retains cycle-free-connectivity-witness, complete correctness custody, root forcing, post-registry execution and no extra rule."
  laws := ["A spanning tree is a cycle-free edge subset reaching every vertex in the declared connected component; its predecessor edge for each nonroot vertex supplies the exact connectivity witness.", "spanning_tree"]
  inductionBase := "The least algorithm has one canonical input, one lawful operation and one retained result witness."
  inductionStep := "Adding one input item, relation row, transition or subproblem preserves prior invariants and generates every new lawful case exactly once."
  boundaryExclusions := ["no axiom, imported algorithm theorem answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden branch, sampled input support, unregistered oracle or stochastic cause", "no library implementation or favorable benchmark substitutes for the mathematical algorithm", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-algorithm-execution","spanning_tree",observed⟩, ⟨"complete-algorithm-census","Every declared input, trace, invariant, result and guarantee is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns spanning-tree and connectivity algorithms and forbids omission or duplicate ownership."
  derivation := "A spanning tree is a cycle-free edge subset reaching every vertex in the declared connected component; its predecessor edge for each nonroot vertex supplies the exact connectivity witness."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact execution and reject four adverse controls."
  limitations := "The claim closes the declared mathematical algorithm; software and hardware implementations remain downstream."
  correspondenceTerms := ["spanning-tree and connectivity algorithms"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.AlgorithmForms.Entry013
