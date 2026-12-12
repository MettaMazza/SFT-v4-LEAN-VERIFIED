import SFT.MathematicsTranslation.ComputationSemanticsCommon
import SFT.MathematicsTranslation.SemanticsObservations
namespace SFT.MathematicsTranslation.ComputationSemantics.Entry004
def group := "SEMX"
def slug := "capture-avoiding-substitution"
def observed : Bool := SemanticsObservations.observation 4
def spec : LawSpec where
  claimId := "SFT-COMP-SEMX-CAPTURE-AVOIDING-SUBSTITUTION-004"
  title := "Capture-avoiding substitution"
  statement := "Substitution replaces exactly free occurrences and renames any conflicting binder before descent, thereby preserving name identity without capture or silent aliasing."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-ALGX-COMPLETENESS-031", "SFT-COMP-SEM-BINDING-SUBSTITUTION-001", "SFT-COMP-SEMX-ALPHA-RENAMING-003"]
  generationRule := "Generate the complete eight-axis SEMX-004 product before observation access."
  grammarBoundary := "Every positive finite SEMX-004 term, context, judgment, execution, proof and registered translation boundary."
  dimensions := dimensions "capture-avoiding-substitution"
  exactResult := "SEMX-004 uniquely retains capture-avoiding-substitution, complete semantic custody, root forcing, post-registry execution and no extra rule."
  laws := ["Substitution replaces exactly free occurrences and renames any conflicting binder before descent, thereby preserving name identity without capture or silent aliasing.", "capture_avoiding_substitution"]
  inductionBase := "The least program contains one well-formed term, one declared judgment or transition and one retained observation."
  inductionStep := "Adding one constructor, binder, context, transition, type rule or compiler step preserves prior judgments and generates every new lawful relation exactly once."
  boundaryExclusions := ["no axiom, imported language semantics or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden environment, unbound name, selected evaluation path or trusted opaque compiler", "no software-development process or implementation benchmark substitutes for program science", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-program-execution","capture_avoiding_substitution",observed⟩, ⟨"complete-semantics-census","Every declared term, binder, trace, judgment, proof and translation is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns capture-avoiding substitution and forbids omission or duplicate ownership."
  derivation := "Substitution replaces exactly free occurrences and renames any conflicting binder before descent, thereby preserving name identity without capture or silent aliasing."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact program execution and reject four adverse controls."
  limitations := "The claim closes the declared mathematical language; engineering implementations remain downstream."
  correspondenceTerms := ["capture-avoiding substitution"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ComputationSemantics.Entry004
