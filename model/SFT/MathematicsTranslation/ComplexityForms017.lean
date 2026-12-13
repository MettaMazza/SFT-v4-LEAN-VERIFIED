import SFT.MathematicsTranslation.ComplexityFormsCommon
import SFT.MathematicsTranslation.ComplexityOperations
namespace SFT.MathematicsTranslation.ComplexityForms.Entry017
def group := "CPLXX"
def slug := "decision-tree-and-query-lower-bounds"
def observed : Bool := ComplexityOperations.observation 17
def spec : LawSpec where
  claimId := "SFT-COMP-CPLXX-DECISION-TREE-QUERY-LOWER-017"
  title := "Decision-tree and query lower bounds"
  statement := "A query lower bound follows when fewer queried distinctions leave at least two generated inputs with different required outputs in one observation class; complete leaves certify attainment."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-CBLX-COMPLETENESS-021", "SFT-COMP-CPLX-COMMUNICATION-QUERY-001", "SFT-COMP-CPLXX-COMMUNICATION-ROUNDS-DISTINCTIONS-016"]
  generationRule := "Generate the complete eight-axis CPLXX-017 product before observation access."
  grammarBoundary := "Every positive finite CPLXX-017 instance family, execution support, resource vector, reduction and registered translation boundary."
  dimensions := dimensions "leaf-distinguishability-query-bound"
  exactResult := "CPLXX-017 uniquely retains leaf-distinguishability-query-bound, complete resource custody, root forcing, post-registry execution and no extra rule."
  laws := ["A query lower bound follows when fewer queried distinctions leave at least two generated inputs with different required outputs in one observation class; complete leaves certify attainment.", "query_lower_bound"]
  inductionBase := "The least instance has one canonical input, one retained execution and one exact resource record."
  inductionStep := "Adding one input position, branch, transition, gate, query or parameter preserves prior ledgers and generates every new lawful resource relation exactly once."
  boundaryExclusions := ["no axiom, imported complexity-class answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden advice, unregistered oracle, sampled branch support or stochastic cause", "native Fold results are not exported to arbitrary conventional families without the registered transport certificate", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-resource-execution","query_lower_bound",observed⟩, ⟨"complete-complexity-census","Every declared instance, branch, trace and resource coordinate is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns decision-tree and query lower bounds and forbids omission or duplicate ownership."
  derivation := "A query lower bound follows when fewer queried distinctions leave at least two generated inputs with different required outputs in one observation class; complete leaves certify attainment."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact resource execution and reject four adverse controls."
  limitations := "The claim closes its declared native or transported family; other encodings and physical implementations retain explicit boundaries."
  correspondenceTerms := ["decision-tree and query lower bounds"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ComplexityForms.Entry017
