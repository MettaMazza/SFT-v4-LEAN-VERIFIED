import SFT.MathematicsTranslation.ComputationSemanticsCommon
import SFT.MathematicsTranslation.SemanticsObservations
namespace SFT.MathematicsTranslation.ComputationSemantics.Entry009
def group := "SEMX"
def slug := "operational-denotational-adequacy"
def observed : Bool := SemanticsObservations.observation 9
def spec : LawSpec where
  claimId := "SFT-COMP-SEMX-OPERATIONAL-DENOTATIONAL-ADEQUACY-009"
  title := "Operational-denotational adequacy"
  statement := "Operational-denotational adequacy holds when every terminating operational trace yields the denotation and every denotational terminal value has a reconstructible operational derivation within the declared language."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-ALGX-COMPLETENESS-031", "SFT-COMP-SEM-OPERATIONAL-DENOTATIONAL-001", "SFT-COMP-SEMX-DENOTATIONAL-COMPOSITION-008"]
  generationRule := "Generate the complete eight-axis SEMX-009 product before observation access."
  grammarBoundary := "Every positive finite SEMX-009 term, context, judgment, execution, proof and registered translation boundary."
  dimensions := dimensions "operational-denotational-adequacy"
  exactResult := "SEMX-009 uniquely retains operational-denotational-adequacy, complete semantic custody, root forcing, post-registry execution and no extra rule."
  laws := ["Operational-denotational adequacy holds when every terminating operational trace yields the denotation and every denotational terminal value has a reconstructible operational derivation within the declared language.", "operational_denotational_adequacy"]
  inductionBase := "The least program contains one well-formed term, one declared judgment or transition and one retained observation."
  inductionStep := "Adding one constructor, binder, context, transition, type rule or compiler step preserves prior judgments and generates every new lawful relation exactly once."
  boundaryExclusions := ["no axiom, imported language semantics or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden environment, unbound name, selected evaluation path or trusted opaque compiler", "no software-development process or implementation benchmark substitutes for program science", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-program-execution","operational_denotational_adequacy",observed⟩, ⟨"complete-semantics-census","Every declared term, binder, trace, judgment, proof and translation is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns operational-denotational adequacy and forbids omission or duplicate ownership."
  derivation := "Operational-denotational adequacy holds when every terminating operational trace yields the denotation and every denotational terminal value has a reconstructible operational derivation within the declared language."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact program execution and reject four adverse controls."
  limitations := "The claim closes the declared mathematical language; engineering implementations remain downstream."
  correspondenceTerms := ["operational-denotational adequacy"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ComputationSemantics.Entry009
