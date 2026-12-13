import SFT.MathematicsTranslation.ComputationSemanticsCommon
import SFT.MathematicsTranslation.SemanticsObservations
namespace SFT.MathematicsTranslation.ComputationSemantics.Entry013
def group := "SEMX"
def slug := "polymorphism-and-parametricity-boundary"
def observed : Bool := SemanticsObservations.observation 13
def spec : LawSpec where
  claimId := "SFT-COMP-SEMX-POLYMORPHISM-PARAMETRICITY-013"
  title := "Polymorphism and parametricity boundary"
  statement := "Parametric behavior is forced only when one term acts uniformly over every generated type fibre and cannot inspect an unprovided representation distinction."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-ALGX-COMPLETENESS-031", "SFT-COMP-SEM-TYPE-001", "SFT-COMP-SEMX-TYPE-INFERENCE-012"]
  generationRule := "Generate the complete eight-axis SEMX-013 product before observation access."
  grammarBoundary := "Every positive finite SEMX-013 term, context, judgment, execution, proof and registered translation boundary."
  dimensions := dimensions "representation-independent-parametricity"
  exactResult := "SEMX-013 uniquely retains representation-independent-parametricity, complete semantic custody, root forcing, post-registry execution and no extra rule."
  laws := ["Parametric behavior is forced only when one term acts uniformly over every generated type fibre and cannot inspect an unprovided representation distinction.", "parametric_identity"]
  inductionBase := "The least program contains one well-formed term, one declared judgment or transition and one retained observation."
  inductionStep := "Adding one constructor, binder, context, transition, type rule or compiler step preserves prior judgments and generates every new lawful relation exactly once."
  boundaryExclusions := ["no axiom, imported language semantics or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden environment, unbound name, selected evaluation path or trusted opaque compiler", "no software-development process or implementation benchmark substitutes for program science", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-program-execution","parametric_identity",observed⟩, ⟨"complete-semantics-census","Every declared term, binder, trace, judgment, proof and translation is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns polymorphism and parametricity boundary and forbids omission or duplicate ownership."
  derivation := "Parametric behavior is forced only when one term acts uniformly over every generated type fibre and cannot inspect an unprovided representation distinction."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact program execution and reject four adverse controls."
  limitations := "The claim closes the declared mathematical language; engineering implementations remain downstream."
  correspondenceTerms := ["polymorphism and parametricity boundary"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ComputationSemantics.Entry013
