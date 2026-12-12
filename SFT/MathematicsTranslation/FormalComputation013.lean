import SFT.MathematicsTranslation.FormalComputationCommon
namespace SFT.MathematicsTranslation.FormalComputation.Entry013
def group := "FORMX"
def slug := "recursive-composition-and-finite-iteration"
def observed : Bool := observation 13
def spec : LawSpec where
  claimId := "SFT-COMP-FORMX-RECURSIVE-COMPOSITION-013"
  title := "Recursive composition and finite iteration"
  statement := "A recursive computation retains one base value and one source-bound successor action; composition substitutes complete output traces and finite iteration applies the action once per generated control label."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-FORM-RECURSIVE-FUNCTION-001", "SFT-COMP-FORMX-REWRITE-CONFLUENCE-012"]
  generationRule := "Generate the complete eight-axis FORMX-013 product before observation access."
  grammarBoundary := "Every positive finite FORMX-013 configuration, relation, trace, composition and registered successor boundary."
  dimensions := dimensions "base-successor-recursive-composition"
  exactResult := "FORMX-013 uniquely retains base-successor-recursive-composition, complete execution custody, root forcing, post-registry observation and no extra rule."
  laws := ["A recursive computation retains one base value and one source-bound successor action; composition substitutes complete output traces and finite iteration applies the action once per generated control label.", "recursive_composition_iteration"]
  inductionBase := "The least process contains one canonical configuration and one retained source-bound operation or terminal classification."
  inductionStep := "Adding one generated state, symbol, rule, gate, process or description preserves prior traces and generates every new lawful relation exactly once."
  boundaryExclusions := ["no axiom, imported machine model, theorem answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden transition, selected branch, omitted parse, unregistered oracle or stochastic cause", "no failed route retires an obligation or changes the protected engine or verification authority"]
  witnesses := [⟨"exact-execution","recursive_composition_iteration",observed⟩, ⟨"complete-formal-census","Every declared state, transition, trace, parse, gate and model translation is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns recursive composition and finite iteration and forbids omission or duplicate ownership."
  derivation := "A recursive computation retains one base value and one source-bound successor action; composition substitutes complete output traces and finite iteration applies the action once per generated control label."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact execution and reject four adverse controls."
  limitations := "The claim closes the declared positive finite formal-computation grammar; physical realization and quantum dynamics remain with their owning branches."
  correspondenceTerms := ["recursive composition and finite iteration"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.FormalComputation.Entry013
