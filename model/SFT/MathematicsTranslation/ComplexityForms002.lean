import SFT.MathematicsTranslation.ComplexityFormsCommon
import SFT.MathematicsTranslation.ComplexityOperations
namespace SFT.MathematicsTranslation.ComplexityForms.Entry002
def group := "CPLXX"
def slug := "deterministic-time-class-correspondence"
def observed : Bool := ComplexityOperations.observation 2
def spec : LawSpec where
  claimId := "SFT-COMP-CPLXX-DETERMINISTIC-TIME-CLASS-002"
  title := "Deterministic time-class correspondence"
  statement := "Deterministic time is the retained transition count of the unique execution trace; a time class is the complete generated family whose traces satisfy one registered successor resource law."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-CBLX-COMPLETENESS-021", "SFT-COMP-CPLX-TIME-SPACE-001", "SFT-COMP-CPLXX-INPUT-LENGTH-CARRIER-001"]
  generationRule := "Generate the complete eight-axis CPLXX-002 product before observation access."
  grammarBoundary := "Every positive finite CPLXX-002 instance family, execution support, resource vector, reduction and registered translation boundary."
  dimensions := dimensions "exact-transition-trace-time"
  exactResult := "CPLXX-002 uniquely retains exact-transition-trace-time, complete resource custody, root forcing, post-registry execution and no extra rule."
  laws := ["Deterministic time is the retained transition count of the unique execution trace; a time class is the complete generated family whose traces satisfy one registered successor resource law.", "deterministic_time"]
  inductionBase := "The least instance has one canonical input, one retained execution and one exact resource record."
  inductionStep := "Adding one input position, branch, transition, gate, query or parameter preserves prior ledgers and generates every new lawful resource relation exactly once."
  boundaryExclusions := ["no axiom, imported complexity-class answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden advice, unregistered oracle, sampled branch support or stochastic cause", "native Fold results are not exported to arbitrary conventional families without the registered transport certificate", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-resource-execution","deterministic_time",observed⟩, ⟨"complete-complexity-census","Every declared instance, branch, trace and resource coordinate is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns deterministic time-class correspondence and forbids omission or duplicate ownership."
  derivation := "Deterministic time is the retained transition count of the unique execution trace; a time class is the complete generated family whose traces satisfy one registered successor resource law."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact resource execution and reject four adverse controls."
  limitations := "The claim closes its declared native or transported family; other encodings and physical implementations retain explicit boundaries."
  correspondenceTerms := ["deterministic time-class correspondence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ComplexityForms.Entry002
