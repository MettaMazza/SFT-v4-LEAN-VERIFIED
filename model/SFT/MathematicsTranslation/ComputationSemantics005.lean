import SFT.MathematicsTranslation.ComputationSemanticsCommon
import SFT.MathematicsTranslation.SemanticsObservations
namespace SFT.MathematicsTranslation.ComputationSemantics.Entry005
def group := "SEMX"
def slug := "small-step-operational-evaluation"
def observed : Bool := SemanticsObservations.observation 5
def spec : LawSpec where
  claimId := "SFT-COMP-SEMX-SMALL-STEP-005"
  title := "Small-step operational evaluation"
  statement := "Small-step semantics is the source-bound relation selecting the unique declared evaluation context and one lawful redex contraction while retaining every intermediate term."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-ALGX-COMPLETENESS-031", "SFT-COMP-SEM-EVALUATION-001", "SFT-COMP-SEMX-CAPTURE-AVOIDING-SUBSTITUTION-004"]
  generationRule := "Generate the complete eight-axis SEMX-005 product before observation access."
  grammarBoundary := "Every positive finite SEMX-005 term, context, judgment, execution, proof and registered translation boundary."
  dimensions := dimensions "one-step-contextual-reduction"
  exactResult := "SEMX-005 uniquely retains one-step-contextual-reduction, complete semantic custody, root forcing, post-registry execution and no extra rule."
  laws := ["Small-step semantics is the source-bound relation selecting the unique declared evaluation context and one lawful redex contraction while retaining every intermediate term.", "small_step"]
  inductionBase := "The least program contains one well-formed term, one declared judgment or transition and one retained observation."
  inductionStep := "Adding one constructor, binder, context, transition, type rule or compiler step preserves prior judgments and generates every new lawful relation exactly once."
  boundaryExclusions := ["no axiom, imported language semantics or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden environment, unbound name, selected evaluation path or trusted opaque compiler", "no software-development process or implementation benchmark substitutes for program science", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-program-execution","small_step",observed⟩, ⟨"complete-semantics-census","Every declared term, binder, trace, judgment, proof and translation is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns small-step operational evaluation and forbids omission or duplicate ownership."
  derivation := "Small-step semantics is the source-bound relation selecting the unique declared evaluation context and one lawful redex contraction while retaining every intermediate term."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact program execution and reject four adverse controls."
  limitations := "The claim closes the declared mathematical language; engineering implementations remain downstream."
  correspondenceTerms := ["small-step operational evaluation"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ComputationSemantics.Entry005
