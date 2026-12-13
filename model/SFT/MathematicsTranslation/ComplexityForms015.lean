import SFT.MathematicsTranslation.ComplexityFormsCommon
import SFT.MathematicsTranslation.ComplexityOperations
namespace SFT.MathematicsTranslation.ComplexityForms.Entry015
def group := "CPLXX"
def slug := "parallel-depth-and-processor-work"
def observed : Bool := ComplexityOperations.observation 15
def spec : LawSpec where
  claimId := "SFT-COMP-CPLXX-PARALLEL-WORK-DEPTH-015"
  title := "Parallel depth and processor work"
  statement := "Parallel complexity retains total work and causal layer depth separately; a speedup is admitted only with the complete processor, communication and synchronization ledger."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-CBLX-COMPLETENESS-021", "SFT-COMP-CPLX-PARALLEL-001", "SFT-COMP-CPLXX-FORMULA-BRANCHING-CIRCUIT-014"]
  generationRule := "Generate the complete eight-axis CPLXX-015 product before observation access."
  grammarBoundary := "Every positive finite CPLXX-015 instance family, execution support, resource vector, reduction and registered translation boundary."
  dimensions := dimensions "layered-work-depth-ledger"
  exactResult := "CPLXX-015 uniquely retains layered-work-depth-ledger, complete resource custody, root forcing, post-registry execution and no extra rule."
  laws := ["Parallel complexity retains total work and causal layer depth separately; a speedup is admitted only with the complete processor, communication and synchronization ledger.", "parallel_work_depth"]
  inductionBase := "The least instance has one canonical input, one retained execution and one exact resource record."
  inductionStep := "Adding one input position, branch, transition, gate, query or parameter preserves prior ledgers and generates every new lawful resource relation exactly once."
  boundaryExclusions := ["no axiom, imported complexity-class answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden advice, unregistered oracle, sampled branch support or stochastic cause", "native Fold results are not exported to arbitrary conventional families without the registered transport certificate", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-resource-execution","parallel_work_depth",observed⟩, ⟨"complete-complexity-census","Every declared instance, branch, trace and resource coordinate is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns parallel depth and processor work and forbids omission or duplicate ownership."
  derivation := "Parallel complexity retains total work and causal layer depth separately; a speedup is admitted only with the complete processor, communication and synchronization ledger."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact resource execution and reject four adverse controls."
  limitations := "The claim closes its declared native or transported family; other encodings and physical implementations retain explicit boundaries."
  correspondenceTerms := ["parallel depth and processor work"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ComplexityForms.Entry015
