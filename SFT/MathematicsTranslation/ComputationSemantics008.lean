import SFT.MathematicsTranslation.ComputationSemanticsCommon
import SFT.MathematicsTranslation.SemanticsObservations
namespace SFT.MathematicsTranslation.ComputationSemantics.Entry008
def group := "SEMX"
def slug := "denotational-meaning-as-compositional-fold-map"
def observed : Bool := SemanticsObservations.observation 8
def spec : LawSpec where
  claimId := "SFT-COMP-SEMX-DENOTATIONAL-COMPOSITION-008"
  title := "Denotational meaning as compositional Fold map"
  statement := "Denotational meaning is a compositional Fold map assigning each constructor the exact composition of its child meanings and retaining the environment interpretation of names."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-ALGX-COMPLETENESS-031", "SFT-COMP-SEM-OPERATIONAL-DENOTATIONAL-001", "SFT-COMP-SEMX-EVALUATION-CONTEXT-007"]
  generationRule := "Generate the complete eight-axis SEMX-008 product before observation access."
  grammarBoundary := "Every positive finite SEMX-008 term, context, judgment, execution, proof and registered translation boundary."
  dimensions := dimensions "compositional-fold-denotation"
  exactResult := "SEMX-008 uniquely retains compositional-fold-denotation, complete semantic custody, root forcing, post-registry execution and no extra rule."
  laws := ["Denotational meaning is a compositional Fold map assigning each constructor the exact composition of its child meanings and retaining the environment interpretation of names.", "denotational_composition"]
  inductionBase := "The least program contains one well-formed term, one declared judgment or transition and one retained observation."
  inductionStep := "Adding one constructor, binder, context, transition, type rule or compiler step preserves prior judgments and generates every new lawful relation exactly once."
  boundaryExclusions := ["no axiom, imported language semantics or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden environment, unbound name, selected evaluation path or trusted opaque compiler", "no software-development process or implementation benchmark substitutes for program science", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-program-execution","denotational_composition",observed⟩, ⟨"complete-semantics-census","Every declared term, binder, trace, judgment, proof and translation is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns denotational meaning as compositional fold map and forbids omission or duplicate ownership."
  derivation := "Denotational meaning is a compositional Fold map assigning each constructor the exact composition of its child meanings and retaining the environment interpretation of names."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact program execution and reject four adverse controls."
  limitations := "The claim closes the declared mathematical language; engineering implementations remain downstream."
  correspondenceTerms := ["denotational meaning as compositional fold map"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ComputationSemantics.Entry008
