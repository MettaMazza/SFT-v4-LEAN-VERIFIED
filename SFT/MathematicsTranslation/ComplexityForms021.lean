import SFT.MathematicsTranslation.ComplexityFormsCommon
import SFT.MathematicsTranslation.ComplexityOperations
namespace SFT.MathematicsTranslation.ComplexityForms.Entry021
def group := "CPLXX"
def slug := "reduction-closure-and-complete-problem-construction"
def observed : Bool := ComplexityOperations.observation 21
def spec : LawSpec where
  claimId := "SFT-COMP-CPLXX-REDUCTION-COMPLETE-PROBLEM-021"
  title := "Reduction closure and complete-problem construction"
  statement := "A problem is complete for a declared family only when it belongs to that family and every registered member has a total verdict-preserving reduction with explicit compositional resource overhead."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-CBLX-COMPLETENESS-021", "SFT-COMP-CPLX-REDUCTION-COMPLETENESS-001", "SFT-COMP-CPLXX-COUNTING-SUPPORT-020"]
  generationRule := "Generate the complete eight-axis CPLXX-021 product before observation access."
  grammarBoundary := "Every positive finite CPLXX-021 instance family, execution support, resource vector, reduction and registered translation boundary."
  dimensions := dimensions "resource-preserving-reduction-closure"
  exactResult := "CPLXX-021 uniquely retains resource-preserving-reduction-closure, complete resource custody, root forcing, post-registry execution and no extra rule."
  laws := ["A problem is complete for a declared family only when it belongs to that family and every registered member has a total verdict-preserving reduction with explicit compositional resource overhead.", "reduction_completeness"]
  inductionBase := "The least instance has one canonical input, one retained execution and one exact resource record."
  inductionStep := "Adding one input position, branch, transition, gate, query or parameter preserves prior ledgers and generates every new lawful resource relation exactly once."
  boundaryExclusions := ["no axiom, imported complexity-class answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden advice, unregistered oracle, sampled branch support or stochastic cause", "native Fold results are not exported to arbitrary conventional families without the registered transport certificate", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-resource-execution","reduction_completeness",observed⟩, ⟨"complete-complexity-census","Every declared instance, branch, trace and resource coordinate is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns reduction closure and complete-problem construction and forbids omission or duplicate ownership."
  derivation := "A problem is complete for a declared family only when it belongs to that family and every registered member has a total verdict-preserving reduction with explicit compositional resource overhead."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact resource execution and reject four adverse controls."
  limitations := "The claim closes its declared native or transported family; other encodings and physical implementations retain explicit boundaries."
  correspondenceTerms := ["reduction closure and complete-problem construction"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ComplexityForms.Entry021
