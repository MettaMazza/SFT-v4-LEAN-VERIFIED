import SFT.MathematicsTranslation.ComplexityFormsCommon
import SFT.MathematicsTranslation.ComplexityOperations
namespace SFT.MathematicsTranslation.ComplexityForms.Entry013
def group := "CPLXX"
def slug := "circuit-size,-depth-and-width-trade-ledger"
def observed : Bool := ComplexityOperations.observation 13
def spec : LawSpec where
  claimId := "SFT-COMP-CPLXX-CIRCUIT-SIZE-DEPTH-WIDTH-013"
  title := "Circuit size, depth and width trade ledger"
  statement := "Circuit complexity retains size, depth and maximum width as separate exact coordinates; no coordinate is inferred from another without an explicit gate-basis and support theorem."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-CBLX-COMPLETENESS-021", "SFT-COMP-CPLX-CIRCUIT-RESOURCE-001", "SFT-COMP-CPLXX-CIRCUIT-UNIFORMITY-012"]
  generationRule := "Generate the complete eight-axis CPLXX-013 product before observation access."
  grammarBoundary := "Every positive finite CPLXX-013 instance family, execution support, resource vector, reduction and registered translation boundary."
  dimensions := dimensions "circuit-resource-vector"
  exactResult := "CPLXX-013 uniquely retains circuit-resource-vector, complete resource custody, root forcing, post-registry execution and no extra rule."
  laws := ["Circuit complexity retains size, depth and maximum width as separate exact coordinates; no coordinate is inferred from another without an explicit gate-basis and support theorem.", "circuit_resource_trade"]
  inductionBase := "The least instance has one canonical input, one retained execution and one exact resource record."
  inductionStep := "Adding one input position, branch, transition, gate, query or parameter preserves prior ledgers and generates every new lawful resource relation exactly once."
  boundaryExclusions := ["no axiom, imported complexity-class answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden advice, unregistered oracle, sampled branch support or stochastic cause", "native Fold results are not exported to arbitrary conventional families without the registered transport certificate", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-resource-execution","circuit_resource_trade",observed⟩, ⟨"complete-complexity-census","Every declared instance, branch, trace and resource coordinate is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns circuit size, depth and width trade ledger and forbids omission or duplicate ownership."
  derivation := "Circuit complexity retains size, depth and maximum width as separate exact coordinates; no coordinate is inferred from another without an explicit gate-basis and support theorem."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact resource execution and reject four adverse controls."
  limitations := "The claim closes its declared native or transported family; other encodings and physical implementations retain explicit boundaries."
  correspondenceTerms := ["circuit size, depth and width trade ledger"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ComplexityForms.Entry013
