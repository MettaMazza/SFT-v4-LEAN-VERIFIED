import SFT.MathematicsTranslation.FormalComputationCommon
namespace SFT.MathematicsTranslation.FormalComputation.Entry014
def group := "FORMX"
def slug := "primitive-recursion-and-minimization-correspondence"
def observed : Bool := observation 14
def spec : LawSpec where
  claimId := "SFT-COMP-FORMX-PRIMITIVE-RECURSION-MINIMIZATION-014"
  title := "Primitive recursion and minimization correspondence"
  statement := "Primitive recursion is base-plus-successor construction over a generated word; minimization returns the first retained prefix whose terminal label satisfies the declared predicate or an explicit absent-result boundary."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-FORM-RECURSIVE-FUNCTION-001", "SFT-COMP-FORMX-RECURSIVE-COMPOSITION-013"]
  generationRule := "Generate the complete eight-axis FORMX-014 product before observation access."
  grammarBoundary := "Every positive finite FORMX-014 configuration, relation, trace, composition and registered successor boundary."
  dimensions := dimensions "generated-prefix-least-witness"
  exactResult := "FORMX-014 uniquely retains generated-prefix-least-witness, complete execution custody, root forcing, post-registry observation and no extra rule."
  laws := ["Primitive recursion is base-plus-successor construction over a generated word; minimization returns the first retained prefix whose terminal label satisfies the declared predicate or an explicit absent-result boundary.", "primitive_recursion_and_least_witness"]
  inductionBase := "The least process contains one canonical configuration and one retained source-bound operation or terminal classification."
  inductionStep := "Adding one generated state, symbol, rule, gate, process or description preserves prior traces and generates every new lawful relation exactly once."
  boundaryExclusions := ["no axiom, imported machine model, theorem answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden transition, selected branch, omitted parse, unregistered oracle or stochastic cause", "no failed route retires an obligation or changes the protected engine or verification authority"]
  witnesses := [⟨"exact-execution","primitive_recursion_and_least_witness",observed⟩, ⟨"complete-formal-census","Every declared state, transition, trace, parse, gate and model translation is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns primitive recursion and minimization correspondence and forbids omission or duplicate ownership."
  derivation := "Primitive recursion is base-plus-successor construction over a generated word; minimization returns the first retained prefix whose terminal label satisfies the declared predicate or an explicit absent-result boundary."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact execution and reject four adverse controls."
  limitations := "The claim closes the declared positive finite formal-computation grammar; physical realization and quantum dynamics remain with their owning branches."
  correspondenceTerms := ["primitive recursion and minimization correspondence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.FormalComputation.Entry014
