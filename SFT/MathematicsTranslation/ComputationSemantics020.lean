import SFT.MathematicsTranslation.ComputationSemanticsCommon
import SFT.MathematicsTranslation.SemanticsObservations
namespace SFT.MathematicsTranslation.ComputationSemantics.Entry020
def group := "SEMX"
def slug := "formal-specification-and-refinement-ordering"
def observed : Bool := SemanticsObservations.observation 20
def spec : LawSpec where
  claimId := "SFT-COMP-SEMX-SPECIFICATION-REFINEMENT-020"
  title := "Formal specification and refinement ordering"
  statement := "A specification is a complete input-output-trace relation; refinement is inclusion of observable behaviors with every implementation result and trace permitted by the source specification."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-ALGX-COMPLETENESS-031", "SFT-COMP-SEM-SPECIFICATION-001", "SFT-COMP-SEMX-ASSERTION-INVARIANT-019"]
  generationRule := "Generate the complete eight-axis SEMX-020 product before observation access."
  grammarBoundary := "Every positive finite SEMX-020 term, context, judgment, execution, proof and registered translation boundary."
  dimensions := dimensions "behavior-subset-refinement-order"
  exactResult := "SEMX-020 uniquely retains behavior-subset-refinement-order, complete semantic custody, root forcing, post-registry execution and no extra rule."
  laws := ["A specification is a complete input-output-trace relation; refinement is inclusion of observable behaviors with every implementation result and trace permitted by the source specification.", "specification_refinement"]
  inductionBase := "The least program contains one well-formed term, one declared judgment or transition and one retained observation."
  inductionStep := "Adding one constructor, binder, context, transition, type rule or compiler step preserves prior judgments and generates every new lawful relation exactly once."
  boundaryExclusions := ["no axiom, imported language semantics or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden environment, unbound name, selected evaluation path or trusted opaque compiler", "no software-development process or implementation benchmark substitutes for program science", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-program-execution","specification_refinement",observed⟩, ⟨"complete-semantics-census","Every declared term, binder, trace, judgment, proof and translation is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns formal specification and refinement ordering and forbids omission or duplicate ownership."
  derivation := "A specification is a complete input-output-trace relation; refinement is inclusion of observable behaviors with every implementation result and trace permitted by the source specification."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact program execution and reject four adverse controls."
  limitations := "The claim closes the declared mathematical language; engineering implementations remain downstream."
  correspondenceTerms := ["formal specification and refinement ordering"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ComputationSemantics.Entry020
