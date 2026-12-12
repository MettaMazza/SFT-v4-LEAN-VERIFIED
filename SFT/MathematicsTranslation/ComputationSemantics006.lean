import SFT.MathematicsTranslation.ComputationSemanticsCommon
import SFT.MathematicsTranslation.SemanticsObservations
namespace SFT.MathematicsTranslation.ComputationSemantics.Entry006
def group := "SEMX"
def slug := "big-step-operational-evaluation"
def observed : Bool := SemanticsObservations.observation 6
def spec : LawSpec where
  claimId := "SFT-COMP-SEMX-BIG-STEP-006"
  title := "Big-step operational evaluation"
  statement := "Big-step semantics is the complete derivation from one program and environment to its terminal value, with every premise result retained in the derivation tree."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-ALGX-COMPLETENESS-031", "SFT-COMP-SEM-EVALUATION-001", "SFT-COMP-SEMX-SMALL-STEP-005"]
  generationRule := "Generate the complete eight-axis SEMX-006 product before observation access."
  grammarBoundary := "Every positive finite SEMX-006 term, context, judgment, execution, proof and registered translation boundary."
  dimensions := dimensions "whole-derivation-evaluation"
  exactResult := "SEMX-006 uniquely retains whole-derivation-evaluation, complete semantic custody, root forcing, post-registry execution and no extra rule."
  laws := ["Big-step semantics is the complete derivation from one program and environment to its terminal value, with every premise result retained in the derivation tree.", "big_step"]
  inductionBase := "The least program contains one well-formed term, one declared judgment or transition and one retained observation."
  inductionStep := "Adding one constructor, binder, context, transition, type rule or compiler step preserves prior judgments and generates every new lawful relation exactly once."
  boundaryExclusions := ["no axiom, imported language semantics or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden environment, unbound name, selected evaluation path or trusted opaque compiler", "no software-development process or implementation benchmark substitutes for program science", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-program-execution","big_step",observed⟩, ⟨"complete-semantics-census","Every declared term, binder, trace, judgment, proof and translation is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns big-step operational evaluation and forbids omission or duplicate ownership."
  derivation := "Big-step semantics is the complete derivation from one program and environment to its terminal value, with every premise result retained in the derivation tree."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact program execution and reject four adverse controls."
  limitations := "The claim closes the declared mathematical language; engineering implementations remain downstream."
  correspondenceTerms := ["big-step operational evaluation"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ComputationSemantics.Entry006
