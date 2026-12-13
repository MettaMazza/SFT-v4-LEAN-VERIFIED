import SFT.MathematicsTranslation.ComplexityFormsCommon
import SFT.MathematicsTranslation.ComplexityOperations
namespace SFT.MathematicsTranslation.ComplexityForms.Entry025
def group := "CPLXX"
def slug := "worst-case,-average-case-and-distribution-custody"
def observed : Bool := ComplexityOperations.observation 25
def spec : LawSpec where
  claimId := "SFT-COMP-CPLXX-WORST-AVERAGE-DISTRIBUTION-025"
  title := "Worst-case, average-case and distribution custody"
  statement := "Worst case is the greatest retained resource over the complete declared instance support; average case is the exact part-weighted sum under a registered support ledger whose provenance cannot be fitted to outcomes."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-CBLX-COMPLETENESS-021", "SFT-COMP-CPLX-AVERAGE-WORST-001", "SFT-COMP-CPLXX-ARBITRARY-FOLD-CIRCUIT-LOWER-024"]
  generationRule := "Generate the complete eight-axis CPLXX-025 product before observation access."
  grammarBoundary := "Every positive finite CPLXX-025 instance family, execution support, resource vector, reduction and registered translation boundary."
  dimensions := dimensions "complete-instance-resource-distribution"
  exactResult := "CPLXX-025 uniquely retains complete-instance-resource-distribution, complete resource custody, root forcing, post-registry execution and no extra rule."
  laws := ["Worst case is the greatest retained resource over the complete declared instance support; average case is the exact part-weighted sum under a registered support ledger whose provenance cannot be fitted to outcomes.", "worst_average_case"]
  inductionBase := "The least instance has one canonical input, one retained execution and one exact resource record."
  inductionStep := "Adding one input position, branch, transition, gate, query or parameter preserves prior ledgers and generates every new lawful resource relation exactly once."
  boundaryExclusions := ["no axiom, imported complexity-class answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden advice, unregistered oracle, sampled branch support or stochastic cause", "native Fold results are not exported to arbitrary conventional families without the registered transport certificate", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-resource-execution","worst_average_case",observed⟩, ⟨"complete-complexity-census","Every declared instance, branch, trace and resource coordinate is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns worst-case, average-case and distribution custody and forbids omission or duplicate ownership."
  derivation := "Worst case is the greatest retained resource over the complete declared instance support; average case is the exact part-weighted sum under a registered support ledger whose provenance cannot be fitted to outcomes."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact resource execution and reject four adverse controls."
  limitations := "The claim closes its declared native or transported family; other encodings and physical implementations retain explicit boundaries."
  correspondenceTerms := ["worst-case, average-case and distribution custody"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ComplexityForms.Entry025
