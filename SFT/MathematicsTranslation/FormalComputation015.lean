import SFT.MathematicsTranslation.FormalComputationCommon
import SFT.MathematicsTranslation.FormalMachineOperations
namespace SFT.MathematicsTranslation.FormalComputation.Entry015
def group := "FORMX"
def slug := "lambda-reduction,-capture-avoidance-and-normal-forms"
def observed : Bool := FormalMachineOperations.observe 15
def spec : LawSpec where
  claimId := "SFT-COMP-FORMX-LAMBDA-CAPTURE-NORMAL-015"
  title := "Lambda reduction, capture avoidance and normal forms"
  statement := "Lambda-like substitution replaces only free occurrences, renames a conflicting binder before descent and retains alpha-equivalent structure; normality is absence of a registered reduction redex."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-FORM-LAMBDA-CALCULUS-001", "SFT-COMP-FORMX-PRIMITIVE-RECURSION-MINIMIZATION-014"]
  generationRule := "Generate the complete eight-axis FORMX-015 product before observation access."
  grammarBoundary := "Every positive finite FORMX-015 configuration, relation, trace, composition and registered successor boundary."
  dimensions := dimensions "capture-avoiding-bound-substitution"
  exactResult := "FORMX-015 uniquely retains capture-avoiding-bound-substitution, complete execution custody, root forcing, post-registry observation and no extra rule."
  laws := ["Lambda-like substitution replaces only free occurrences, renames a conflicting binder before descent and retains alpha-equivalent structure; normality is absence of a registered reduction redex.", "capture_avoiding_lambda_substitution"]
  inductionBase := "The least process contains one canonical configuration and one retained source-bound operation or terminal classification."
  inductionStep := "Adding one generated state, symbol, rule, gate, process or description preserves prior traces and generates every new lawful relation exactly once."
  boundaryExclusions := ["no axiom, imported machine model, theorem answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden transition, selected branch, omitted parse, unregistered oracle or stochastic cause", "no failed route retires an obligation or changes the protected engine or verification authority"]
  witnesses := [⟨"exact-execution","capture_avoiding_lambda_substitution",observed⟩, ⟨"complete-formal-census","Every declared state, transition, trace, parse, gate and model translation is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns lambda reduction, capture avoidance and normal forms and forbids omission or duplicate ownership."
  derivation := "Lambda-like substitution replaces only free occurrences, renames a conflicting binder before descent and retains alpha-equivalent structure; normality is absence of a registered reduction redex."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact execution and reject four adverse controls."
  limitations := "The claim closes the declared positive finite formal-computation grammar; physical realization and quantum dynamics remain with their owning branches."
  correspondenceTerms := ["lambda reduction, capture avoidance and normal forms"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.FormalComputation.Entry015
