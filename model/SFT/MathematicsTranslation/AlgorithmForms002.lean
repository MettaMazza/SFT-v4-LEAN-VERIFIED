import SFT.MathematicsTranslation.AlgorithmFormsCommon
import SFT.MathematicsTranslation.AlgorithmObservations
namespace SFT.MathematicsTranslation.AlgorithmForms.Entry002
def group := "ALGX"
def slug := "exact-linear-and-ordered-search"
def observed : Bool := AlgorithmObservations.observation 2
def spec : LawSpec where
  claimId := "SFT-COMP-ALGX-SEARCH-002"
  title := "Exact linear and ordered search"
  statement := "Linear search observes each retained position in order until the target is found or complete support is exhausted; ordered search may close a whole interval only after the comparison relation proves that interval cannot contain the target."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-CPLXX-COMPLETENESS-033", "SFT-COMP-ALG-SEARCH-ORDER-001", "SFT-COMP-ALGX-SPECIFICATION-INVARIANT-001"]
  generationRule := "Generate the complete eight-axis ALGX-002 product before observation access."
  grammarBoundary := "Every positive finite ALGX-002 input organization, operational trace, invariant, exact result and registered successor boundary."
  dimensions := dimensions "complete-search-observation-trace"
  exactResult := "ALGX-002 uniquely retains complete-search-observation-trace, complete correctness custody, root forcing, post-registry execution and no extra rule."
  laws := ["Linear search observes each retained position in order until the target is found or complete support is exhausted; ordered search may close a whole interval only after the comparison relation proves that interval cannot contain the target.", "search"]
  inductionBase := "The least algorithm has one canonical input, one lawful operation and one retained result witness."
  inductionStep := "Adding one input item, relation row, transition or subproblem preserves prior invariants and generates every new lawful case exactly once."
  boundaryExclusions := ["no axiom, imported algorithm theorem answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden branch, sampled input support, unregistered oracle or stochastic cause", "no library implementation or favorable benchmark substitutes for the mathematical algorithm", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-algorithm-execution","search",observed⟩, ⟨"complete-algorithm-census","Every declared input, trace, invariant, result and guarantee is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns exact linear and ordered search and forbids omission or duplicate ownership."
  derivation := "Linear search observes each retained position in order until the target is found or complete support is exhausted; ordered search may close a whole interval only after the comparison relation proves that interval cannot contain the target."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact execution and reject four adverse controls."
  limitations := "The claim closes the declared mathematical algorithm; software and hardware implementations remain downstream."
  correspondenceTerms := ["exact linear and ordered search"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.AlgorithmForms.Entry002
