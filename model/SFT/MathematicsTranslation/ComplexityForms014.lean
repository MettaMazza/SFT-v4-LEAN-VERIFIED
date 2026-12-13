import SFT.MathematicsTranslation.ComplexityFormsCommon
import SFT.MathematicsTranslation.ComplexityOperations
namespace SFT.MathematicsTranslation.ComplexityForms.Entry014
def group := "CPLXX"
def slug := "formula,-branching-program-and-circuit-correspondence"
def observed : Bool := ComplexityOperations.observation 14
def spec : LawSpec where
  claimId := "SFT-COMP-CPLXX-FORMULA-BRANCHING-CIRCUIT-014"
  title := "Formula, branching-program and circuit correspondence"
  statement := "Formulae, branching programs and circuits correspond only through translations preserving input support, output labels, shared-subcomputation records and exact resource overhead."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-CBLX-COMPLETENESS-021", "SFT-COMP-FORM-MODEL-EQUIVALENCE-001", "SFT-COMP-CPLXX-CIRCUIT-SIZE-DEPTH-WIDTH-013"]
  generationRule := "Generate the complete eight-axis CPLXX-014 product before observation access."
  grammarBoundary := "Every positive finite CPLXX-014 instance family, execution support, resource vector, reduction and registered translation boundary."
  dimensions := dimensions "trace-preserving-graph-model-translation"
  exactResult := "CPLXX-014 uniquely retains trace-preserving-graph-model-translation, complete resource custody, root forcing, post-registry execution and no extra rule."
  laws := ["Formulae, branching programs and circuits correspond only through translations preserving input support, output labels, shared-subcomputation records and exact resource overhead.", "formula_branching_circuit"]
  inductionBase := "The least instance has one canonical input, one retained execution and one exact resource record."
  inductionStep := "Adding one input position, branch, transition, gate, query or parameter preserves prior ledgers and generates every new lawful resource relation exactly once."
  boundaryExclusions := ["no axiom, imported complexity-class answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden advice, unregistered oracle, sampled branch support or stochastic cause", "native Fold results are not exported to arbitrary conventional families without the registered transport certificate", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-resource-execution","formula_branching_circuit",observed⟩, ⟨"complete-complexity-census","Every declared instance, branch, trace and resource coordinate is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns formula, branching-program and circuit correspondence and forbids omission or duplicate ownership."
  derivation := "Formulae, branching programs and circuits correspond only through translations preserving input support, output labels, shared-subcomputation records and exact resource overhead."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact resource execution and reject four adverse controls."
  limitations := "The claim closes its declared native or transported family; other encodings and physical implementations retain explicit boundaries."
  correspondenceTerms := ["formula, branching-program and circuit correspondence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ComplexityForms.Entry014
