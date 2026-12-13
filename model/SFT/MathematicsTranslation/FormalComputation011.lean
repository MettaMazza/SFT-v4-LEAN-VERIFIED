import SFT.MathematicsTranslation.FormalComputationCommon
namespace SFT.MathematicsTranslation.FormalComputation.Entry011
def group := "FORMX"
def slug := "rewriting-termination-and-normal-forms"
def observed : Bool := observation 11
def spec : LawSpec where
  claimId := "SFT-COMP-FORMX-REWRITE-NORMAL-FORM-011"
  title := "Rewriting termination and normal forms"
  statement := "A rewrite system terminates on its declared grammar when every lawful step descends a registered finite order; a normal form is exactly a reachable form with no lawful successor."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-FORM-REWRITING-001", "SFT-COMP-FORMX-STORAGE-MACHINE-CORRESPONDENCE-010"]
  generationRule := "Generate the complete eight-axis FORMX-011 product before observation access."
  grammarBoundary := "Every positive finite FORMX-011 configuration, relation, trace, composition and registered successor boundary."
  dimensions := dimensions "well-founded-rewrite-normalization"
  exactResult := "FORMX-011 uniquely retains well-founded-rewrite-normalization, complete execution custody, root forcing, post-registry observation and no extra rule."
  laws := ["A rewrite system terminates on its declared grammar when every lawful step descends a registered finite order; a normal form is exactly a reachable form with no lawful successor.", "rewrite_termination_and_normal_form"]
  inductionBase := "The least process contains one canonical configuration and one retained source-bound operation or terminal classification."
  inductionStep := "Adding one generated state, symbol, rule, gate, process or description preserves prior traces and generates every new lawful relation exactly once."
  boundaryExclusions := ["no axiom, imported machine model, theorem answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden transition, selected branch, omitted parse, unregistered oracle or stochastic cause", "no failed route retires an obligation or changes the protected engine or verification authority"]
  witnesses := [⟨"exact-execution","rewrite_termination_and_normal_form",observed⟩, ⟨"complete-formal-census","Every declared state, transition, trace, parse, gate and model translation is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns rewriting termination and normal forms and forbids omission or duplicate ownership."
  derivation := "A rewrite system terminates on its declared grammar when every lawful step descends a registered finite order; a normal form is exactly a reachable form with no lawful successor."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact execution and reject four adverse controls."
  limitations := "The claim closes the declared positive finite formal-computation grammar; physical realization and quantum dynamics remain with their owning branches."
  correspondenceTerms := ["rewriting termination and normal forms"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.FormalComputation.Entry011
