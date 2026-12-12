import SFT.MathematicsTranslation.FormalComputationCommon
namespace SFT.MathematicsTranslation.FormalComputation.Entry003
def group := "FORMX"
def slug := "acceptance,-rejection-and-nontermination-distinction"
def observed : Bool := observation 3
def spec : LawSpec where
  claimId := "SFT-COMP-FORMX-TERMINAL-OUTCOME-DISTINCTION-003"
  title := "Acceptance, rejection and nontermination distinction"
  statement := "Acceptance and rejection are separately labelled terminal classes; nontermination is a retained recurrent or open execution trace and is never relabelled as either terminal outcome."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-FORM-OPERATIONAL-PROCESS-001", "SFT-COMP-FORMX-PARTIAL-TOTAL-TRANSITION-002"]
  generationRule := "Generate the complete eight-axis FORMX-003 product before observation access."
  grammarBoundary := "Every positive finite FORMX-003 configuration, relation, trace, composition and registered successor boundary."
  dimensions := dimensions "three-way-terminal-recurrence-ledger"
  exactResult := "FORMX-003 uniquely retains three-way-terminal-recurrence-ledger, complete execution custody, root forcing, post-registry observation and no extra rule."
  laws := ["Acceptance and rejection are separately labelled terminal classes; nontermination is a retained recurrent or open execution trace and is never relabelled as either terminal outcome.", "accept_reject_recurrence_distinction"]
  inductionBase := "The least process contains one canonical configuration and one retained source-bound operation or terminal classification."
  inductionStep := "Adding one generated state, symbol, rule, gate, process or description preserves prior traces and generates every new lawful relation exactly once."
  boundaryExclusions := ["no axiom, imported machine model, theorem answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden transition, selected branch, omitted parse, unregistered oracle or stochastic cause", "no failed route retires an obligation or changes the protected engine or verification authority"]
  witnesses := [⟨"exact-execution","accept_reject_recurrence_distinction",observed⟩, ⟨"complete-formal-census","Every declared state, transition, trace, parse, gate and model translation is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns acceptance, rejection and nontermination distinction and forbids omission or duplicate ownership."
  derivation := "Acceptance and rejection are separately labelled terminal classes; nontermination is a retained recurrent or open execution trace and is never relabelled as either terminal outcome."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact execution and reject four adverse controls."
  limitations := "The claim closes the declared positive finite formal-computation grammar; physical realization and quantum dynamics remain with their owning branches."
  correspondenceTerms := ["acceptance, rejection and nontermination distinction"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.FormalComputation.Entry003
