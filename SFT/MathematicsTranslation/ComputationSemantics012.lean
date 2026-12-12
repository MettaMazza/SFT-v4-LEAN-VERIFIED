import SFT.MathematicsTranslation.ComputationSemanticsCommon
import SFT.MathematicsTranslation.SemanticsObservations
namespace SFT.MathematicsTranslation.ComputationSemantics.Entry012
def group := "SEMX"
def slug := "type-checking-and-type-inference-correspondence"
def observed : Bool := SemanticsObservations.observation 12
def spec : LawSpec where
  claimId := "SFT-COMP-SEMX-TYPE-INFERENCE-012"
  title := "Type checking and type inference correspondence"
  statement := "Type checking verifies a supplied type judgment, while inference generates the unique type or all retained alternatives from syntax-directed rules; unresolved or conflicting constraints halt."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-ALGX-COMPLETENESS-031", "SFT-COMP-SEM-TYPE-001", "SFT-COMP-SEMX-TYPE-RULES-011"]
  generationRule := "Generate the complete eight-axis SEMX-012 product before observation access."
  grammarBoundary := "Every positive finite SEMX-012 term, context, judgment, execution, proof and registered translation boundary."
  dimensions := dimensions "syntax-directed-type-judgment"
  exactResult := "SEMX-012 uniquely retains syntax-directed-type-judgment, complete semantic custody, root forcing, post-registry execution and no extra rule."
  laws := ["Type checking verifies a supplied type judgment, while inference generates the unique type or all retained alternatives from syntax-directed rules; unresolved or conflicting constraints halt.", "type_inference"]
  inductionBase := "The least program contains one well-formed term, one declared judgment or transition and one retained observation."
  inductionStep := "Adding one constructor, binder, context, transition, type rule or compiler step preserves prior judgments and generates every new lawful relation exactly once."
  boundaryExclusions := ["no axiom, imported language semantics or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden environment, unbound name, selected evaluation path or trusted opaque compiler", "no software-development process or implementation benchmark substitutes for program science", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-program-execution","type_inference",observed⟩, ⟨"complete-semantics-census","Every declared term, binder, trace, judgment, proof and translation is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns type checking and type inference correspondence and forbids omission or duplicate ownership."
  derivation := "Type checking verifies a supplied type judgment, while inference generates the unique type or all retained alternatives from syntax-directed rules; unresolved or conflicting constraints halt."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact program execution and reject four adverse controls."
  limitations := "The claim closes the declared mathematical language; engineering implementations remain downstream."
  correspondenceTerms := ["type checking and type inference correspondence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ComputationSemantics.Entry012
