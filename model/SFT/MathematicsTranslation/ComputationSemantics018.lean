import SFT.MathematicsTranslation.ComputationSemanticsCommon
import SFT.MathematicsTranslation.SemanticsObservations
namespace SFT.MathematicsTranslation.ComputationSemantics.Entry018
def group := "SEMX"
def slug := "partial-correctness-and-total-correctness"
def observed : Bool := SemanticsObservations.observation 18
def spec : LawSpec where
  claimId := "SFT-COMP-SEMX-PARTIAL-TOTAL-CORRECTNESS-018"
  title := "Partial correctness and total correctness"
  statement := "Partial correctness requires every terminating trace from a precondition to satisfy the postcondition; total correctness additionally requires the registered termination certificate for every generated input."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-ALGX-COMPLETENESS-031", "SFT-COMP-SEM-CORRECTNESS-001", "SFT-COMP-SEMX-TERMINATION-DESCENT-017"]
  generationRule := "Generate the complete eight-axis SEMX-018 product before observation access."
  grammarBoundary := "Every positive finite SEMX-018 term, context, judgment, execution, proof and registered translation boundary."
  dimensions := dimensions "pre-post-termination-correctness"
  exactResult := "SEMX-018 uniquely retains pre-post-termination-correctness, complete semantic custody, root forcing, post-registry execution and no extra rule."
  laws := ["Partial correctness requires every terminating trace from a precondition to satisfy the postcondition; total correctness additionally requires the registered termination certificate for every generated input.", "partial_total_correctness"]
  inductionBase := "The least program contains one well-formed term, one declared judgment or transition and one retained observation."
  inductionStep := "Adding one constructor, binder, context, transition, type rule or compiler step preserves prior judgments and generates every new lawful relation exactly once."
  boundaryExclusions := ["no axiom, imported language semantics or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden environment, unbound name, selected evaluation path or trusted opaque compiler", "no software-development process or implementation benchmark substitutes for program science", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-program-execution","partial_total_correctness",observed⟩, ⟨"complete-semantics-census","Every declared term, binder, trace, judgment, proof and translation is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns partial correctness and total correctness and forbids omission or duplicate ownership."
  derivation := "Partial correctness requires every terminating trace from a precondition to satisfy the postcondition; total correctness additionally requires the registered termination certificate for every generated input."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact program execution and reject four adverse controls."
  limitations := "The claim closes the declared mathematical language; engineering implementations remain downstream."
  correspondenceTerms := ["partial correctness and total correctness"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ComputationSemantics.Entry018
