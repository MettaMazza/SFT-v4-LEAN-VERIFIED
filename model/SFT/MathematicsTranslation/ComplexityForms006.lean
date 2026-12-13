import SFT.MathematicsTranslation.ComplexityFormsCommon
import SFT.MathematicsTranslation.ComplexityOperations
namespace SFT.MathematicsTranslation.ComplexityForms.Entry006
def group := "CPLXX"
def slug := "certificate-length-and-verification-resource"
def observed : Bool := ComplexityOperations.observation 6
def spec : LawSpec where
  claimId := "SFT-COMP-CPLXX-CERTIFICATE-VERIFICATION-RESOURCE-006"
  title := "Certificate length and verification resource"
  statement := "A certificate is a retained finite witness whose verifier reconstructs the declared verdict; its length and verification resources are counted on the same canonical input carrier."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-CBLX-COMPLETENESS-021", "SFT-COMP-SEM-VERIFICATION-001", "SFT-COMP-CPLXX-NONDETERMINISTIC-SUPPORT-005"]
  generationRule := "Generate the complete eight-axis CPLXX-006 product before observation access."
  grammarBoundary := "Every positive finite CPLXX-006 instance family, execution support, resource vector, reduction and registered translation boundary."
  dimensions := dimensions "trace-bound-certificate-resource"
  exactResult := "CPLXX-006 uniquely retains trace-bound-certificate-resource, complete resource custody, root forcing, post-registry execution and no extra rule."
  laws := ["A certificate is a retained finite witness whose verifier reconstructs the declared verdict; its length and verification resources are counted on the same canonical input carrier.", "certificate_resource"]
  inductionBase := "The least instance has one canonical input, one retained execution and one exact resource record."
  inductionStep := "Adding one input position, branch, transition, gate, query or parameter preserves prior ledgers and generates every new lawful resource relation exactly once."
  boundaryExclusions := ["no axiom, imported complexity-class answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden advice, unregistered oracle, sampled branch support or stochastic cause", "native Fold results are not exported to arbitrary conventional families without the registered transport certificate", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-resource-execution","certificate_resource",observed⟩, ⟨"complete-complexity-census","Every declared instance, branch, trace and resource coordinate is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns certificate length and verification resource and forbids omission or duplicate ownership."
  derivation := "A certificate is a retained finite witness whose verifier reconstructs the declared verdict; its length and verification resources are counted on the same canonical input carrier."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact resource execution and reject four adverse controls."
  limitations := "The claim closes its declared native or transported family; other encodings and physical implementations retain explicit boundaries."
  correspondenceTerms := ["certificate length and verification resource"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ComplexityForms.Entry006
