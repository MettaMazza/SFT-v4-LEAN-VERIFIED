import SFT.MathematicsTranslation.ComputationSemanticsCommon
import SFT.MathematicsTranslation.SemanticsObservations
namespace SFT.MathematicsTranslation.ComputationSemantics.Entry016
def group := "SEMX"
def slug := "contextual-equivalence-and-bisimulation"
def observed : Bool := SemanticsObservations.observation 16
def spec : LawSpec where
  claimId := "SFT-COMP-SEMX-CONTEXTUAL-BISIMULATION-016"
  title := "Contextual equivalence and bisimulation"
  statement := "Contextual equivalence requires identical observations in every generated context, while bisimulation additionally retains a matching successor relation after every lawful step."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-ALGX-COMPLETENESS-031", "SFT-COMP-SEM-PROGRAM-EQUIVALENCE-001", "SFT-COMP-SEMX-STATE-EFFECT-EXCEPTION-015"]
  generationRule := "Generate the complete eight-axis SEMX-016 product before observation access."
  grammarBoundary := "Every positive finite SEMX-016 term, context, judgment, execution, proof and registered translation boundary."
  dimensions := dimensions "all-context-observation-equivalence"
  exactResult := "SEMX-016 uniquely retains all-context-observation-equivalence, complete semantic custody, root forcing, post-registry execution and no extra rule."
  laws := ["Contextual equivalence requires identical observations in every generated context, while bisimulation additionally retains a matching successor relation after every lawful step.", "contextual_equivalence"]
  inductionBase := "The least program contains one well-formed term, one declared judgment or transition and one retained observation."
  inductionStep := "Adding one constructor, binder, context, transition, type rule or compiler step preserves prior judgments and generates every new lawful relation exactly once."
  boundaryExclusions := ["no axiom, imported language semantics or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden environment, unbound name, selected evaluation path or trusted opaque compiler", "no software-development process or implementation benchmark substitutes for program science", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-program-execution","contextual_equivalence",observed⟩, ⟨"complete-semantics-census","Every declared term, binder, trace, judgment, proof and translation is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns contextual equivalence and bisimulation and forbids omission or duplicate ownership."
  derivation := "Contextual equivalence requires identical observations in every generated context, while bisimulation additionally retains a matching successor relation after every lawful step."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact program execution and reject four adverse controls."
  limitations := "The claim closes the declared mathematical language; engineering implementations remain downstream."
  correspondenceTerms := ["contextual equivalence and bisimulation"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ComputationSemantics.Entry016
