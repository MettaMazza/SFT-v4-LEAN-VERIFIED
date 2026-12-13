import SFT.MathematicsTranslation.ComputationSemanticsCommon
import SFT.MathematicsTranslation.SemanticsObservations
namespace SFT.MathematicsTranslation.ComputationSemantics.Entry003
def group := "SEMX"
def slug := "alpha-equivalence-and-lawful-renaming"
def observed : Bool := SemanticsObservations.observation 3
def spec : LawSpec where
  claimId := "SFT-COMP-SEMX-ALPHA-RENAMING-003"
  title := "Alpha-equivalence and lawful renaming"
  statement := "Alpha-equivalence is the bijective renaming of a binder and exactly its bound occurrences to a fresh label; free names, constructor structure and evaluation remain unchanged."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-ALGX-COMPLETENESS-031", "SFT-COMP-SEM-BINDING-SUBSTITUTION-001", "SFT-COMP-SEMX-FREE-BOUND-SCOPE-002"]
  generationRule := "Generate the complete eight-axis SEMX-003 product before observation access."
  grammarBoundary := "Every positive finite SEMX-003 term, context, judgment, execution, proof and registered translation boundary."
  dimensions := dimensions "alpha-renaming-equivalence"
  exactResult := "SEMX-003 uniquely retains alpha-renaming-equivalence, complete semantic custody, root forcing, post-registry execution and no extra rule."
  laws := ["Alpha-equivalence is the bijective renaming of a binder and exactly its bound occurrences to a fresh label; free names, constructor structure and evaluation remain unchanged.", "alpha_equivalence"]
  inductionBase := "The least program contains one well-formed term, one declared judgment or transition and one retained observation."
  inductionStep := "Adding one constructor, binder, context, transition, type rule or compiler step preserves prior judgments and generates every new lawful relation exactly once."
  boundaryExclusions := ["no axiom, imported language semantics or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden environment, unbound name, selected evaluation path or trusted opaque compiler", "no software-development process or implementation benchmark substitutes for program science", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-program-execution","alpha_equivalence",observed⟩, ⟨"complete-semantics-census","Every declared term, binder, trace, judgment, proof and translation is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns alpha-equivalence and lawful renaming and forbids omission or duplicate ownership."
  derivation := "Alpha-equivalence is the bijective renaming of a binder and exactly its bound occurrences to a fresh label; free names, constructor structure and evaluation remain unchanged."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact program execution and reject four adverse controls."
  limitations := "The claim closes the declared mathematical language; engineering implementations remain downstream."
  correspondenceTerms := ["alpha-equivalence and lawful renaming"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ComputationSemantics.Entry003
