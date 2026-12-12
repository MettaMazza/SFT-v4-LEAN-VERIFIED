import SFT.MathematicsTranslation.FormalComputationCommon
namespace SFT.MathematicsTranslation.FormalComputation.Entry002
def group := "FORMX"
def slug := "partial-and-total-transition-relations"
def observed : Bool := observation 2
def spec : LawSpec where
  claimId := "SFT-COMP-FORMX-PARTIAL-TOTAL-TRANSITION-002"
  title := "Partial and total transition relations"
  statement := "A transition relation is total on its declared domain exactly when every generated source has a retained image; an absent row is a partial boundary and multiple rows retain branching rather than selecting one."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-FORM-STATE-TRANSITION-001", "SFT-COMP-FORMX-CONFIGURATION-IDENTITY-001"]
  generationRule := "Generate the complete eight-axis FORMX-002 product before observation access."
  grammarBoundary := "Every positive finite FORMX-002 configuration, relation, trace, composition and registered successor boundary."
  dimensions := dimensions "source-complete-transition-relation"
  exactResult := "FORMX-002 uniquely retains source-complete-transition-relation, complete execution custody, root forcing, post-registry observation and no extra rule."
  laws := ["A transition relation is total on its declared domain exactly when every generated source has a retained image; an absent row is a partial boundary and multiple rows retain branching rather than selecting one.", "partial_total_transition_distinction"]
  inductionBase := "The least process contains one canonical configuration and one retained source-bound operation or terminal classification."
  inductionStep := "Adding one generated state, symbol, rule, gate, process or description preserves prior traces and generates every new lawful relation exactly once."
  boundaryExclusions := ["no axiom, imported machine model, theorem answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden transition, selected branch, omitted parse, unregistered oracle or stochastic cause", "no failed route retires an obligation or changes the protected engine or verification authority"]
  witnesses := [⟨"exact-execution","partial_total_transition_distinction",observed⟩, ⟨"complete-formal-census","Every declared state, transition, trace, parse, gate and model translation is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns partial and total transition relations and forbids omission or duplicate ownership."
  derivation := "A transition relation is total on its declared domain exactly when every generated source has a retained image; an absent row is a partial boundary and multiple rows retain branching rather than selecting one."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact execution and reject four adverse controls."
  limitations := "The claim closes the declared positive finite formal-computation grammar; physical realization and quantum dynamics remain with their owning branches."
  correspondenceTerms := ["partial and total transition relations"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.FormalComputation.Entry002
