import SFT.MathematicsTranslation.ComputationSemanticsCommon
import SFT.MathematicsTranslation.SemanticsObservations
namespace SFT.MathematicsTranslation.ComputationSemantics.Entry019
def group := "SEMX"
def slug := "assertion-logic-and-invariant-preservation"
def observed : Bool := SemanticsObservations.observation 19
def spec : LawSpec where
  claimId := "SFT-COMP-SEMX-ASSERTION-INVARIANT-019"
  title := "Assertion logic and invariant preservation"
  statement := "Assertion logic is admissible when each command preserves its declared invariant and the composed proof reconstructs every intermediate assertion from exact state transitions."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-ALGX-COMPLETENESS-031", "SFT-COMP-SEM-CORRECTNESS-001", "SFT-COMP-SEMX-PARTIAL-TOTAL-CORRECTNESS-018"]
  generationRule := "Generate the complete eight-axis SEMX-019 product before observation access."
  grammarBoundary := "Every positive finite SEMX-019 term, context, judgment, execution, proof and registered translation boundary."
  dimensions := dimensions "invariant-preserving-assertion-logic"
  exactResult := "SEMX-019 uniquely retains invariant-preserving-assertion-logic, complete semantic custody, root forcing, post-registry execution and no extra rule."
  laws := ["Assertion logic is admissible when each command preserves its declared invariant and the composed proof reconstructs every intermediate assertion from exact state transitions.", "assertion_invariant"]
  inductionBase := "The least program contains one well-formed term, one declared judgment or transition and one retained observation."
  inductionStep := "Adding one constructor, binder, context, transition, type rule or compiler step preserves prior judgments and generates every new lawful relation exactly once."
  boundaryExclusions := ["no axiom, imported language semantics or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden environment, unbound name, selected evaluation path or trusted opaque compiler", "no software-development process or implementation benchmark substitutes for program science", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-program-execution","assertion_invariant",observed⟩, ⟨"complete-semantics-census","Every declared term, binder, trace, judgment, proof and translation is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns assertion logic and invariant preservation and forbids omission or duplicate ownership."
  derivation := "Assertion logic is admissible when each command preserves its declared invariant and the composed proof reconstructs every intermediate assertion from exact state transitions."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact program execution and reject four adverse controls."
  limitations := "The claim closes the declared mathematical language; engineering implementations remain downstream."
  correspondenceTerms := ["assertion logic and invariant preservation"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ComputationSemantics.Entry019
