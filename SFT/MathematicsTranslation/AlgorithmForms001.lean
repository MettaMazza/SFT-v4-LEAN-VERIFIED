import SFT.MathematicsTranslation.AlgorithmFormsCommon
import SFT.MathematicsTranslation.AlgorithmObservations
namespace SFT.MathematicsTranslation.AlgorithmForms.Entry001
def group := "ALGX"
def slug := "algorithm-specification,-invariant-and-termination-certificate"
def observed : Bool := AlgorithmObservations.observation 1
def spec : LawSpec where
  claimId := "SFT-COMP-ALGX-SPECIFICATION-INVARIANT-001"
  title := "Algorithm specification, invariant and termination certificate"
  statement := "An algorithm is a total source-bound transition process over a complete mathematical input organization; correctness retains its invariant at every step, termination retains a finite descent certificate, and the terminal result satisfies the registered specification."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-CPLXX-COMPLETENESS-033", "SFT-COMP-ALG-SEARCH-ORDER-001"]
  generationRule := "Generate the complete eight-axis ALGX-001 product before observation access."
  grammarBoundary := "Every positive finite ALGX-001 input organization, operational trace, invariant, exact result and registered successor boundary."
  dimensions := dimensions "invariant-trace-termination-certificate"
  exactResult := "ALGX-001 uniquely retains invariant-trace-termination-certificate, complete correctness custody, root forcing, post-registry execution and no extra rule."
  laws := ["An algorithm is a total source-bound transition process over a complete mathematical input organization; correctness retains its invariant at every step, termination retains a finite descent certificate, and the terminal result satisfies the registered specification.", "algorithm_certificate"]
  inductionBase := "The least algorithm has one canonical input, one lawful operation and one retained result witness."
  inductionStep := "Adding one input item, relation row, transition or subproblem preserves prior invariants and generates every new lawful case exactly once."
  boundaryExclusions := ["no axiom, imported algorithm theorem answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden branch, sampled input support, unregistered oracle or stochastic cause", "no library implementation or favorable benchmark substitutes for the mathematical algorithm", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-algorithm-execution","algorithm_certificate",observed⟩, ⟨"complete-algorithm-census","Every declared input, trace, invariant, result and guarantee is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns algorithm specification, invariant and termination certificate and forbids omission or duplicate ownership."
  derivation := "An algorithm is a total source-bound transition process over a complete mathematical input organization; correctness retains its invariant at every step, termination retains a finite descent certificate, and the terminal result satisfies the registered specification."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact execution and reject four adverse controls."
  limitations := "The claim closes the declared mathematical algorithm; software and hardware implementations remain downstream."
  correspondenceTerms := ["algorithm specification, invariant and termination certificate"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.AlgorithmForms.Entry001
