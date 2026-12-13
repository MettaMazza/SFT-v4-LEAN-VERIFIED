import SFT.MathematicsTranslation.ComplexityFormsCommon
import SFT.MathematicsTranslation.ComplexityOperations
namespace SFT.MathematicsTranslation.ComplexityForms.Entry020
def group := "CPLXX"
def slug := "counting-complexity-support-correspondence"
def observed : Bool := ComplexityOperations.observation 20
def spec : LawSpec where
  claimId := "SFT-COMP-CPLXX-COUNTING-SUPPORT-020"
  title := "Counting-complexity support correspondence"
  statement := "Counting complexity retains the exact number and part of generated branches satisfying the verifier; it does not replace the branch census with an analytic or stochastic approximation."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-CBLX-COMPLETENESS-021", "SFT-COMP-CPLX-DESCRIPTIVE-001", "SFT-COMP-CPLXX-DERANDOMIZATION-BOUNDARY-019"]
  generationRule := "Generate the complete eight-axis CPLXX-020 product before observation access."
  grammarBoundary := "Every positive finite CPLXX-020 instance family, execution support, resource vector, reduction and registered translation boundary."
  dimensions := dimensions "exact-accepting-branch-count"
  exactResult := "CPLXX-020 uniquely retains exact-accepting-branch-count, complete resource custody, root forcing, post-registry execution and no extra rule."
  laws := ["Counting complexity retains the exact number and part of generated branches satisfying the verifier; it does not replace the branch census with an analytic or stochastic approximation.", "counting_support"]
  inductionBase := "The least instance has one canonical input, one retained execution and one exact resource record."
  inductionStep := "Adding one input position, branch, transition, gate, query or parameter preserves prior ledgers and generates every new lawful resource relation exactly once."
  boundaryExclusions := ["no axiom, imported complexity-class answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden advice, unregistered oracle, sampled branch support or stochastic cause", "native Fold results are not exported to arbitrary conventional families without the registered transport certificate", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-resource-execution","counting_support",observed⟩, ⟨"complete-complexity-census","Every declared instance, branch, trace and resource coordinate is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns counting-complexity support correspondence and forbids omission or duplicate ownership."
  derivation := "Counting complexity retains the exact number and part of generated branches satisfying the verifier; it does not replace the branch census with an analytic or stochastic approximation."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact resource execution and reject four adverse controls."
  limitations := "The claim closes its declared native or transported family; other encodings and physical implementations retain explicit boundaries."
  correspondenceTerms := ["counting-complexity support correspondence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ComplexityForms.Entry020
