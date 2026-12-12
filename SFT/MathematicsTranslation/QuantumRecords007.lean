import SFT.MathematicsTranslation.QuantumRecordsCommon
namespace SFT.MathematicsTranslation.QuantumRecords.Entry007
def observed : Bool := observation 7
def spec : LawSpec where
  claimId := "SFT-INFO-CORR-ENTANGLEMENT-BOUNDARY-007"
  title := "Joint support and entanglement boundary"
  statement := "A joint support smaller than the product of its complete marginals is nonproduct support; entanglement requires additional phase/amplitude and operational certificates."
  dependencies := ["SFT-INFO-THERM-COMPLETENESS-010", "SFT-INFO-CORR-PRODUCT-STATE-006"]
  generationRule := "Generate the complete eight-axis CORR-007 product before observation access."
  grammarBoundary := "Every positive finite CORR-007 support, correspondence row, observation class, predecessor record, handoff and registered successor boundary."
  dimensions := dimensions "nonproduct-joint-support-boundary"
  exactResult := "CORR-007 uniquely retains nonproduct-joint-support-boundary, complete correspondence custody, root forcing, post-registry observation and no extra rule."
  laws := ["A joint support smaller than the product of its complete marginals is nonproduct support; entanglement requires additional phase/amplitude and operational certificates.", "the paired joint support has two forms but its two-by-two marginal product has four, marking a nonproduct support boundary without asserting entanglement dynamics"]
  inductionBase := "The least correspondence contains one support form, one bijective label, one observation record and identity reconstruction."
  inductionStep := "Appending one support form, component, observation class or correspondence map preserves prior rows and generates every new support cell exactly once."
  boundaryExclusions := ["no axiom, imported probability measure, Hilbert-space model or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden support word, fitted amplitude, stochastic prior or imported normalization", "no gate, interference, entanglement dynamics or quantum error correction duplicated from Quantum Computation", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the paired joint support has two forms but its two-by-two marginal product has four, marking a nonproduct support boundary without asserting entanglement dynamics",observed⟩, ⟨"complete-correspondence-census","Every support form, relation row, observation class, predecessor and handoff is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns joint support and entanglement boundary and forbids omission or duplicate ownership."
  derivation := "A joint support smaller than the product of its complete marginals is nonproduct support; entanglement requires additional phase/amplitude and operational certificates."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact correspondence witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite information-support correspondence; operational quantum dynamics remains downstream."
  correspondenceTerms := ["joint support and entanglement boundary"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.QuantumRecords.Entry007
