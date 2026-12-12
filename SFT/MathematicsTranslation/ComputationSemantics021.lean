import SFT.MathematicsTranslation.ComputationSemanticsCommon
import SFT.MathematicsTranslation.SemanticsObservations
namespace SFT.MathematicsTranslation.ComputationSemantics.Entry021
def group := "SEMX"
def slug := "program-transformation-and-optimization-correctness"
def observed : Bool := SemanticsObservations.observation 21
def spec : LawSpec where
  claimId := "SFT-COMP-SEMX-PROGRAM-TRANSFORMATION-021"
  title := "Program transformation and optimization correctness"
  statement := "Program transformation is correct only when the transformed term preserves the declared observation for every generated input and retains a simulation or equivalence certificate."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-ALGX-COMPLETENESS-031", "SFT-COMP-SEM-TRANSFORMATION-001", "SFT-COMP-SEMX-SPECIFICATION-REFINEMENT-020"]
  generationRule := "Generate the complete eight-axis SEMX-021 product before observation access."
  grammarBoundary := "Every positive finite SEMX-021 term, context, judgment, execution, proof and registered translation boundary."
  dimensions := dimensions "semantics-preserving-transformation"
  exactResult := "SEMX-021 uniquely retains semantics-preserving-transformation, complete semantic custody, root forcing, post-registry execution and no extra rule."
  laws := ["Program transformation is correct only when the transformed term preserves the declared observation for every generated input and retains a simulation or equivalence certificate.", "program_transformation"]
  inductionBase := "The least program contains one well-formed term, one declared judgment or transition and one retained observation."
  inductionStep := "Adding one constructor, binder, context, transition, type rule or compiler step preserves prior judgments and generates every new lawful relation exactly once."
  boundaryExclusions := ["no axiom, imported language semantics or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden environment, unbound name, selected evaluation path or trusted opaque compiler", "no software-development process or implementation benchmark substitutes for program science", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-program-execution","program_transformation",observed⟩, ⟨"complete-semantics-census","Every declared term, binder, trace, judgment, proof and translation is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns program transformation and optimization correctness and forbids omission or duplicate ownership."
  derivation := "Program transformation is correct only when the transformed term preserves the declared observation for every generated input and retains a simulation or equivalence certificate."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact program execution and reject four adverse controls."
  limitations := "The claim closes the declared mathematical language; engineering implementations remain downstream."
  correspondenceTerms := ["program transformation and optimization correctness"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ComputationSemantics.Entry021
