import SFT.MathematicsTranslation.ComplexityFormsCommon
import SFT.MathematicsTranslation.ComplexityOperations
namespace SFT.MathematicsTranslation.ComplexityForms.Entry005
def group := "CPLXX"
def slug := "nondeterministic-support-as-complete-deterministic-branch-support"
def observed : Bool := ComplexityOperations.observation 5
def spec : LawSpec where
  claimId := "SFT-COMP-CPLXX-NONDETERMINISTIC-SUPPORT-005"
  title := "Nondeterministic support as complete deterministic branch support"
  statement := "Nondeterministic execution is the complete generated support of deterministic labelled branches; no branch occurs stochastically and acceptance retains at least one accepting trace plus the full support ledger."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-CBLX-COMPLETENESS-021", "SFT-COMP-CPLX-RANDOMNESS-001", "SFT-COMP-CPLXX-HIERARCHY-SUCCESSION-004"]
  generationRule := "Generate the complete eight-axis CPLXX-005 product before observation access."
  grammarBoundary := "Every positive finite CPLXX-005 instance family, execution support, resource vector, reduction and registered translation boundary."
  dimensions := dimensions "complete-deterministic-branch-product"
  exactResult := "CPLXX-005 uniquely retains complete-deterministic-branch-product, complete resource custody, root forcing, post-registry execution and no extra rule."
  laws := ["Nondeterministic execution is the complete generated support of deterministic labelled branches; no branch occurs stochastically and acceptance retains at least one accepting trace plus the full support ledger.", "complete_nondeterministic_support"]
  inductionBase := "The least instance has one canonical input, one retained execution and one exact resource record."
  inductionStep := "Adding one input position, branch, transition, gate, query or parameter preserves prior ledgers and generates every new lawful resource relation exactly once."
  boundaryExclusions := ["no axiom, imported complexity-class answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden advice, unregistered oracle, sampled branch support or stochastic cause", "native Fold results are not exported to arbitrary conventional families without the registered transport certificate", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-resource-execution","complete_nondeterministic_support",observed⟩, ⟨"complete-complexity-census","Every declared instance, branch, trace and resource coordinate is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns nondeterministic support as complete deterministic branch support and forbids omission or duplicate ownership."
  derivation := "Nondeterministic execution is the complete generated support of deterministic labelled branches; no branch occurs stochastically and acceptance retains at least one accepting trace plus the full support ledger."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact resource execution and reject four adverse controls."
  limitations := "The claim closes its declared native or transported family; other encodings and physical implementations retain explicit boundaries."
  correspondenceTerms := ["nondeterministic support as complete deterministic branch support"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ComplexityForms.Entry005
