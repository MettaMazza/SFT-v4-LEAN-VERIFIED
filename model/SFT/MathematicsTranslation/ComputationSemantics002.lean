import SFT.MathematicsTranslation.ComputationSemanticsCommon
import SFT.MathematicsTranslation.SemanticsObservations
namespace SFT.MathematicsTranslation.ComputationSemantics.Entry002
def group := "SEMX"
def slug := "free,-bound-and-scoped-name-distinction"
def observed : Bool := SemanticsObservations.observation 2
def spec : LawSpec where
  claimId := "SFT-COMP-SEMX-FREE-BOUND-SCOPE-002"
  title := "Free, bound and scoped-name distinction"
  statement := "A name occurrence is bound only by its nearest retained binder path, free when no such path exists, and ill scoped when a closed program contains it without a binder record."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-ALGX-COMPLETENESS-031", "SFT-COMP-SEM-BINDING-SUBSTITUTION-001", "SFT-COMP-SEMX-AST-WELL-FORMED-001"]
  generationRule := "Generate the complete eight-axis SEMX-002 product before observation access."
  grammarBoundary := "Every positive finite SEMX-002 term, context, judgment, execution, proof and registered translation boundary."
  dimensions := dimensions "free-bound-scope-ledger"
  exactResult := "SEMX-002 uniquely retains free-bound-scope-ledger, complete semantic custody, root forcing, post-registry execution and no extra rule."
  laws := ["A name occurrence is bound only by its nearest retained binder path, free when no such path exists, and ill scoped when a closed program contains it without a binder record.", "free_bound_scope"]
  inductionBase := "The least program contains one well-formed term, one declared judgment or transition and one retained observation."
  inductionStep := "Adding one constructor, binder, context, transition, type rule or compiler step preserves prior judgments and generates every new lawful relation exactly once."
  boundaryExclusions := ["no axiom, imported language semantics or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden environment, unbound name, selected evaluation path or trusted opaque compiler", "no software-development process or implementation benchmark substitutes for program science", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-program-execution","free_bound_scope",observed⟩, ⟨"complete-semantics-census","Every declared term, binder, trace, judgment, proof and translation is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns free, bound and scoped-name distinction and forbids omission or duplicate ownership."
  derivation := "A name occurrence is bound only by its nearest retained binder path, free when no such path exists, and ill scoped when a closed program contains it without a binder record."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact program execution and reject four adverse controls."
  limitations := "The claim closes the declared mathematical language; engineering implementations remain downstream."
  correspondenceTerms := ["free, bound and scoped-name distinction"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ComputationSemantics.Entry002
