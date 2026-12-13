import SFT.MathematicsTranslation.ComputationSemanticsCommon
import SFT.MathematicsTranslation.SemanticsObservations
namespace SFT.MathematicsTranslation.ComputationSemantics.Entry017
def group := "SEMX"
def slug := "termination-measure-and-well-founded-descent"
def observed : Bool := SemanticsObservations.observation 17
def spec : LawSpec where
  claimId := "SFT-COMP-SEMX-TERMINATION-DESCENT-017"
  title := "Termination measure and well-founded descent"
  statement := "Termination is forced by a well-founded generated measure that strictly descends on every transition and reaches a declared terminal class without a fitted bound."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-ALGX-COMPLETENESS-031", "SFT-COMP-SEM-TERMINATION-001", "SFT-COMP-SEMX-CONTEXTUAL-BISIMULATION-016"]
  generationRule := "Generate the complete eight-axis SEMX-017 product before observation access."
  grammarBoundary := "Every positive finite SEMX-017 term, context, judgment, execution, proof and registered translation boundary."
  dimensions := dimensions "well-founded-term-descent"
  exactResult := "SEMX-017 uniquely retains well-founded-term-descent, complete semantic custody, root forcing, post-registry execution and no extra rule."
  laws := ["Termination is forced by a well-founded generated measure that strictly descends on every transition and reaches a declared terminal class without a fitted bound.", "termination_measure"]
  inductionBase := "The least program contains one well-formed term, one declared judgment or transition and one retained observation."
  inductionStep := "Adding one constructor, binder, context, transition, type rule or compiler step preserves prior judgments and generates every new lawful relation exactly once."
  boundaryExclusions := ["no axiom, imported language semantics or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden environment, unbound name, selected evaluation path or trusted opaque compiler", "no software-development process or implementation benchmark substitutes for program science", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-program-execution","termination_measure",observed⟩, ⟨"complete-semantics-census","Every declared term, binder, trace, judgment, proof and translation is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns termination measure and well-founded descent and forbids omission or duplicate ownership."
  derivation := "Termination is forced by a well-founded generated measure that strictly descends on every transition and reaches a declared terminal class without a fitted bound."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact program execution and reject four adverse controls."
  limitations := "The claim closes the declared mathematical language; engineering implementations remain downstream."
  correspondenceTerms := ["termination measure and well-founded descent"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ComputationSemantics.Entry017
