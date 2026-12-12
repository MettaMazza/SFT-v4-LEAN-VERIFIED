import SFT.MathematicsTranslation.ComputationSemanticsCommon
import SFT.MathematicsTranslation.SemanticsObservations
namespace SFT.MathematicsTranslation.ComputationSemantics.Entry010
def group := "SEMX"
def slug := "full-abstraction-correspondence-boundary"
def observed : Bool := SemanticsObservations.observation 10
def spec : LawSpec where
  claimId := "SFT-COMP-SEMX-FULL-ABSTRACTION-BOUNDARY-010"
  title := "Full-abstraction correspondence boundary"
  statement := "Full abstraction is admitted only for a complete registered context grammar: two terms are equivalent exactly when their denotations agree precisely when every generated context produces the same observation."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-ALGX-COMPLETENESS-031", "SFT-COMP-SEM-PROGRAM-EQUIVALENCE-001", "SFT-COMP-SEMX-OPERATIONAL-DENOTATIONAL-ADEQUACY-009"]
  generationRule := "Generate the complete eight-axis SEMX-010 product before observation access."
  grammarBoundary := "Every positive finite SEMX-010 term, context, judgment, execution, proof and registered translation boundary."
  dimensions := dimensions "declared-context-full-abstraction"
  exactResult := "SEMX-010 uniquely retains declared-context-full-abstraction, complete semantic custody, root forcing, post-registry execution and no extra rule."
  laws := ["Full abstraction is admitted only for a complete registered context grammar: two terms are equivalent exactly when their denotations agree precisely when every generated context produces the same observation.", "full_abstraction_boundary"]
  inductionBase := "The least program contains one well-formed term, one declared judgment or transition and one retained observation."
  inductionStep := "Adding one constructor, binder, context, transition, type rule or compiler step preserves prior judgments and generates every new lawful relation exactly once."
  boundaryExclusions := ["no axiom, imported language semantics or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden environment, unbound name, selected evaluation path or trusted opaque compiler", "no software-development process or implementation benchmark substitutes for program science", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-program-execution","full_abstraction_boundary",observed⟩, ⟨"complete-semantics-census","Every declared term, binder, trace, judgment, proof and translation is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns full-abstraction correspondence boundary and forbids omission or duplicate ownership."
  derivation := "Full abstraction is admitted only for a complete registered context grammar: two terms are equivalent exactly when their denotations agree precisely when every generated context produces the same observation."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact program execution and reject four adverse controls."
  limitations := "The claim closes the declared mathematical language; engineering implementations remain downstream."
  correspondenceTerms := ["full-abstraction correspondence boundary"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ComputationSemantics.Entry010
