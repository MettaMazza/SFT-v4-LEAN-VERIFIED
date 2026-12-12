import SFT.MathematicsTranslation.FormalComputationCommon
namespace SFT.MathematicsTranslation.FormalComputation.Entry008
def group := "FORMX"
def slug := "automaton-product,-quotient-and-minimization"
def observed : Bool := observation 8
def spec : LawSpec where
  claimId := "SFT-COMP-FORMX-AUTOMATON-PRODUCT-QUOTIENT-008"
  title := "Automaton product, quotient and minimization"
  statement := "Automaton product retains both component states; quotienting merges exactly states with identical complete future observations, and minimization is the least such observation-preserving quotient."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-FORM-AUTOMATON-001", "SFT-COMP-FORMX-PARSE-RECOGNIZE-GENERATE-007"]
  generationRule := "Generate the complete eight-axis FORMX-008 product before observation access."
  grammarBoundary := "Every positive finite FORMX-008 configuration, relation, trace, composition and registered successor boundary."
  dimensions := dimensions "observation-equivalent-state-quotient"
  exactResult := "FORMX-008 uniquely retains observation-equivalent-state-quotient, complete execution custody, root forcing, post-registry observation and no extra rule."
  laws := ["Automaton product retains both component states; quotienting merges exactly states with identical complete future observations, and minimization is the least such observation-preserving quotient.", "automaton_product_and_quotient"]
  inductionBase := "The least process contains one canonical configuration and one retained source-bound operation or terminal classification."
  inductionStep := "Adding one generated state, symbol, rule, gate, process or description preserves prior traces and generates every new lawful relation exactly once."
  boundaryExclusions := ["no axiom, imported machine model, theorem answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden transition, selected branch, omitted parse, unregistered oracle or stochastic cause", "no failed route retires an obligation or changes the protected engine or verification authority"]
  witnesses := [⟨"exact-execution","automaton_product_and_quotient",observed⟩, ⟨"complete-formal-census","Every declared state, transition, trace, parse, gate and model translation is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns automaton product, quotient and minimization and forbids omission or duplicate ownership."
  derivation := "Automaton product retains both component states; quotienting merges exactly states with identical complete future observations, and minimization is the least such observation-preserving quotient."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact execution and reject four adverse controls."
  limitations := "The claim closes the declared positive finite formal-computation grammar; physical realization and quantum dynamics remain with their owning branches."
  correspondenceTerms := ["automaton product, quotient and minimization"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.FormalComputation.Entry008
