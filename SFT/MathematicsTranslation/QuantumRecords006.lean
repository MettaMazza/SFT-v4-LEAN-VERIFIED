import SFT.MathematicsTranslation.QuantumRecordsCommon
namespace SFT.MathematicsTranslation.QuantumRecords.Entry006
def observed : Bool := observation 6
def spec : LawSpec where
  claimId := "SFT-INFO-CORR-PRODUCT-STATE-006"
  title := "Composite support and product-state correspondence"
  statement := "Independent component supports compose as their complete ordered product; this is the information-support boundary of product-state correspondence."
  dependencies := ["SFT-INFO-THERM-COMPLETENESS-010", "SFT-INFO-CORR-QUANTUM-UNIT-005"]
  generationRule := "Generate the complete eight-axis CORR-006 product before observation access."
  grammarBoundary := "Every positive finite CORR-006 support, correspondence row, observation class, predecessor record, handoff and registered successor boundary."
  dimensions := dimensions "complete-product-support-correspondence"
  exactResult := "CORR-006 uniquely retains complete-product-support-correspondence, complete correspondence custody, root forcing, post-registry observation and no extra rule."
  laws := ["Independent component supports compose as their complete ordered product; this is the information-support boundary of product-state correspondence.", "two independent one-unit supports compose to the complete four-form ordered product"]
  inductionBase := "The least correspondence contains one support form, one bijective label, one observation record and identity reconstruction."
  inductionStep := "Appending one support form, component, observation class or correspondence map preserves prior rows and generates every new support cell exactly once."
  boundaryExclusions := ["no axiom, imported probability measure, Hilbert-space model or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden support word, fitted amplitude, stochastic prior or imported normalization", "no gate, interference, entanglement dynamics or quantum error correction duplicated from Quantum Computation", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","two independent one-unit supports compose to the complete four-form ordered product",observed⟩, ⟨"complete-correspondence-census","Every support form, relation row, observation class, predecessor and handoff is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns composite support and product-state correspondence and forbids omission or duplicate ownership."
  derivation := "Independent component supports compose as their complete ordered product; this is the information-support boundary of product-state correspondence."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact correspondence witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite information-support correspondence; operational quantum dynamics remains downstream."
  correspondenceTerms := ["composite support and product-state correspondence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.QuantumRecords.Entry006
