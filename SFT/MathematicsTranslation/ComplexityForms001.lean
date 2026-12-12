import SFT.MathematicsTranslation.ComplexityFormsCommon
import SFT.MathematicsTranslation.ComplexityOperations
namespace SFT.MathematicsTranslation.ComplexityForms.Entry001
def group := "CPLXX"
def slug := "canonical-input-length-and-instance-family-carrier"
def observed : Bool := ComplexityOperations.observation 1
def spec : LawSpec where
  claimId := "SFT-COMP-CPLXX-INPUT-LENGTH-CARRIER-001"
  title := "Canonical input-length and instance-family carrier"
  statement := "Input size is the retained count of generated symbol positions in one canonical encoding; problem size additionally records the complete instance family and encoding translation boundary."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-CBLX-COMPLETENESS-021", "SFT-COMP-CPLX-INPUT-SIZE-001"]
  generationRule := "Generate the complete eight-axis CPLXX-001 product before observation access."
  grammarBoundary := "Every positive finite CPLXX-001 instance family, execution support, resource vector, reduction and registered translation boundary."
  dimensions := dimensions "canonical-generated-input-size"
  exactResult := "CPLXX-001 uniquely retains canonical-generated-input-size, complete resource custody, root forcing, post-registry execution and no extra rule."
  laws := ["Input size is the retained count of generated symbol positions in one canonical encoding; problem size additionally records the complete instance family and encoding translation boundary.", "canonical_input_length"]
  inductionBase := "The least instance has one canonical input, one retained execution and one exact resource record."
  inductionStep := "Adding one input position, branch, transition, gate, query or parameter preserves prior ledgers and generates every new lawful resource relation exactly once."
  boundaryExclusions := ["no axiom, imported complexity-class answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden advice, unregistered oracle, sampled branch support or stochastic cause", "native Fold results are not exported to arbitrary conventional families without the registered transport certificate", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-resource-execution","canonical_input_length",observed⟩, ⟨"complete-complexity-census","Every declared instance, branch, trace and resource coordinate is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns canonical input-length and instance-family carrier and forbids omission or duplicate ownership."
  derivation := "Input size is the retained count of generated symbol positions in one canonical encoding; problem size additionally records the complete instance family and encoding translation boundary."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact resource execution and reject four adverse controls."
  limitations := "The claim closes its declared native or transported family; other encodings and physical implementations retain explicit boundaries."
  correspondenceTerms := ["canonical input-length and instance-family carrier"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ComplexityForms.Entry001
