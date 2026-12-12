import SFT.MathematicsTranslation.ComplexityFormsCommon
import SFT.MathematicsTranslation.ComplexityOperations
namespace SFT.MathematicsTranslation.ComplexityForms.Entry012
def group := "CPLXX"
def slug := "circuit-family-uniformity-and-nonuniformity"
def observed : Bool := ComplexityOperations.observation 12
def spec : LawSpec where
  claimId := "SFT-COMP-CPLXX-CIRCUIT-UNIFORMITY-012"
  title := "Circuit family uniformity and nonuniformity"
  statement := "A circuit family is uniform when one admitted generator constructs every depth-indexed member with a retained generation-resource trace; otherwise each member requires a separately retained advice description."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-CBLX-COMPLETENESS-021", "SFT-COMP-CPLX-CIRCUIT-RESOURCE-001", "SFT-COMP-CPLXX-EXPONENTIAL-SUCCESSION-011"]
  generationRule := "Generate the complete eight-axis CPLXX-012 product before observation access."
  grammarBoundary := "Every positive finite CPLXX-012 instance family, execution support, resource vector, reduction and registered translation boundary."
  dimensions := dimensions "generated-family-uniformity-record"
  exactResult := "CPLXX-012 uniquely retains generated-family-uniformity-record, complete resource custody, root forcing, post-registry execution and no extra rule."
  laws := ["A circuit family is uniform when one admitted generator constructs every depth-indexed member with a retained generation-resource trace; otherwise each member requires a separately retained advice description.", "uniform_nonuniform_circuits"]
  inductionBase := "The least instance has one canonical input, one retained execution and one exact resource record."
  inductionStep := "Adding one input position, branch, transition, gate, query or parameter preserves prior ledgers and generates every new lawful resource relation exactly once."
  boundaryExclusions := ["no axiom, imported complexity-class answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden advice, unregistered oracle, sampled branch support or stochastic cause", "native Fold results are not exported to arbitrary conventional families without the registered transport certificate", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-resource-execution","uniform_nonuniform_circuits",observed⟩, ⟨"complete-complexity-census","Every declared instance, branch, trace and resource coordinate is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns circuit family uniformity and nonuniformity and forbids omission or duplicate ownership."
  derivation := "A circuit family is uniform when one admitted generator constructs every depth-indexed member with a retained generation-resource trace; otherwise each member requires a separately retained advice description."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact resource execution and reject four adverse controls."
  limitations := "The claim closes its declared native or transported family; other encodings and physical implementations retain explicit boundaries."
  correspondenceTerms := ["circuit family uniformity and nonuniformity"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ComplexityForms.Entry012
