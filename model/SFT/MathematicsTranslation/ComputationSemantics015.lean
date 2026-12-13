import SFT.MathematicsTranslation.ComputationSemanticsCommon
import SFT.MathematicsTranslation.SemanticsObservations
namespace SFT.MathematicsTranslation.ComputationSemantics.Entry015
def group := "SEMX"
def slug := "state,-effect-and-exception-semantics"
def observed : Bool := SemanticsObservations.observation 15
def spec : LawSpec where
  claimId := "SFT-COMP-SEMX-STATE-EFFECT-EXCEPTION-015"
  title := "State, effect and exception semantics"
  statement := "State, effects and exceptions are retained operational records: state reads and writes preserve store provenance, effects remain ordered, and an exception terminates only its declared continuation."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-ALGX-COMPLETENESS-031", "SFT-COMP-SEM-EVALUATION-001", "SFT-COMP-SEMX-DEPENDENT-EVIDENCE-014"]
  generationRule := "Generate the complete eight-axis SEMX-015 product before observation access."
  grammarBoundary := "Every positive finite SEMX-015 term, context, judgment, execution, proof and registered translation boundary."
  dimensions := dimensions "state-effect-exception-trace"
  exactResult := "SEMX-015 uniquely retains state-effect-exception-trace, complete semantic custody, root forcing, post-registry execution and no extra rule."
  laws := ["State, effects and exceptions are retained operational records: state reads and writes preserve store provenance, effects remain ordered, and an exception terminates only its declared continuation.", "state_effect_exception"]
  inductionBase := "The least program contains one well-formed term, one declared judgment or transition and one retained observation."
  inductionStep := "Adding one constructor, binder, context, transition, type rule or compiler step preserves prior judgments and generates every new lawful relation exactly once."
  boundaryExclusions := ["no axiom, imported language semantics or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden environment, unbound name, selected evaluation path or trusted opaque compiler", "no software-development process or implementation benchmark substitutes for program science", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-program-execution","state_effect_exception",observed⟩, ⟨"complete-semantics-census","Every declared term, binder, trace, judgment, proof and translation is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns state, effect and exception semantics and forbids omission or duplicate ownership."
  derivation := "State, effects and exceptions are retained operational records: state reads and writes preserve store provenance, effects remain ordered, and an exception terminates only its declared continuation."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact program execution and reject four adverse controls."
  limitations := "The claim closes the declared mathematical language; engineering implementations remain downstream."
  correspondenceTerms := ["state, effect and exception semantics"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ComputationSemantics.Entry015
