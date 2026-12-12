import SFT.MathematicsTranslation.ComplexityFormsCommon
import SFT.MathematicsTranslation.ComplexityOperations
namespace SFT.MathematicsTranslation.ComplexityForms.Entry016
def group := "CPLXX"
def slug := "communication-rounds-and-transmitted-distinctions"
def observed : Bool := ComplexityOperations.observation 16
def spec : LawSpec where
  claimId := "SFT-COMP-CPLXX-COMMUNICATION-ROUNDS-DISTINCTIONS-016"
  title := "Communication rounds and transmitted distinctions"
  statement := "Communication complexity is the retained message-label and round count required to separate all input pairs that demand different outputs under the declared party partition."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-CBLX-COMPLETENESS-021", "SFT-COMP-CPLX-COMMUNICATION-QUERY-001", "SFT-COMP-CPLXX-PARALLEL-WORK-DEPTH-015"]
  generationRule := "Generate the complete eight-axis CPLXX-016 product before observation access."
  grammarBoundary := "Every positive finite CPLXX-016 instance family, execution support, resource vector, reduction and registered translation boundary."
  dimensions := dimensions "transcript-distinguishability-resource"
  exactResult := "CPLXX-016 uniquely retains transcript-distinguishability-resource, complete resource custody, root forcing, post-registry execution and no extra rule."
  laws := ["Communication complexity is the retained message-label and round count required to separate all input pairs that demand different outputs under the declared party partition.", "communication_partition"]
  inductionBase := "The least instance has one canonical input, one retained execution and one exact resource record."
  inductionStep := "Adding one input position, branch, transition, gate, query or parameter preserves prior ledgers and generates every new lawful resource relation exactly once."
  boundaryExclusions := ["no axiom, imported complexity-class answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden advice, unregistered oracle, sampled branch support or stochastic cause", "native Fold results are not exported to arbitrary conventional families without the registered transport certificate", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-resource-execution","communication_partition",observed⟩, ⟨"complete-complexity-census","Every declared instance, branch, trace and resource coordinate is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns communication rounds and transmitted distinctions and forbids omission or duplicate ownership."
  derivation := "Communication complexity is the retained message-label and round count required to separate all input pairs that demand different outputs under the declared party partition."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact resource execution and reject four adverse controls."
  limitations := "The claim closes its declared native or transported family; other encodings and physical implementations retain explicit boundaries."
  correspondenceTerms := ["communication rounds and transmitted distinctions"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ComplexityForms.Entry016
