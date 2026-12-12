import SFT.MathematicsTranslation.AlgorithmFormsCommon
import SFT.MathematicsTranslation.AlgorithmObservations
namespace SFT.MathematicsTranslation.AlgorithmForms.Entry019
def group := "ALGX"
def slug := "convex-hull-and-spatial-order-algorithms"
def observed : Bool := AlgorithmObservations.observation 19
def spec : LawSpec where
  claimId := "SFT-COMP-ALGX-CONVEX-HULL-019"
  title := "Convex-hull and spatial-order algorithms"
  statement := "A convex boundary consists exactly of directed point pairs whose remaining generated support lies on at most one held side; spatial ordering retains every boundary tie and interior exclusion witness."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-CPLXX-COMPLETENESS-033", "SFT-COMP-ALG-ALGEBRAIC-GEOMETRIC-001", "SFT-COMP-ALGX-GEOMETRIC-ORIENTATION-018"]
  generationRule := "Generate the complete eight-axis ALGX-019 product before observation access."
  grammarBoundary := "Every positive finite ALGX-019 input organization, operational trace, invariant, exact result and registered successor boundary."
  dimensions := dimensions "supporting-edge-spatial-boundary"
  exactResult := "ALGX-019 uniquely retains supporting-edge-spatial-boundary, complete correctness custody, root forcing, post-registry execution and no extra rule."
  laws := ["A convex boundary consists exactly of directed point pairs whose remaining generated support lies on at most one held side; spatial ordering retains every boundary tie and interior exclusion witness.", "convex_hull"]
  inductionBase := "The least algorithm has one canonical input, one lawful operation and one retained result witness."
  inductionStep := "Adding one input item, relation row, transition or subproblem preserves prior invariants and generates every new lawful case exactly once."
  boundaryExclusions := ["no axiom, imported algorithm theorem answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden branch, sampled input support, unregistered oracle or stochastic cause", "no library implementation or favorable benchmark substitutes for the mathematical algorithm", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-algorithm-execution","convex_hull",observed⟩, ⟨"complete-algorithm-census","Every declared input, trace, invariant, result and guarantee is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns convex-hull and spatial-order algorithms and forbids omission or duplicate ownership."
  derivation := "A convex boundary consists exactly of directed point pairs whose remaining generated support lies on at most one held side; spatial ordering retains every boundary tie and interior exclusion witness."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact execution and reject four adverse controls."
  limitations := "The claim closes the declared mathematical algorithm; software and hardware implementations remain downstream."
  correspondenceTerms := ["convex-hull and spatial-order algorithms"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.AlgorithmForms.Entry019
