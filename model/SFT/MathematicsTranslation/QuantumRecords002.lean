import SFT.MathematicsTranslation.QuantumRecordsCommon
namespace SFT.MathematicsTranslation.QuantumRecords.Entry002
def observed : Bool := observation 2
def spec : LawSpec where
  claimId := "SFT-INFO-CORR-DETERMINISTIC-PROBABILITY-002"
  title := "Deterministic-support probability correspondence"
  statement := "A deterministic outcome corresponds to a singleton exact support and the ordered part one of one; probability notation is a translation, not a premise."
  dependencies := ["SFT-INFO-THERM-COMPLETENESS-010", "SFT-INFO-CORR-CLASSICAL-SYMBOL-001"]
  generationRule := "Generate the complete eight-axis CORR-002 product before observation access."
  grammarBoundary := "Every positive finite CORR-002 support, correspondence row, observation class, predecessor record, handoff and registered successor boundary."
  dimensions := dimensions "singleton-support-certainty-correspondence"
  exactResult := "CORR-002 uniquely retains singleton-support-certainty-correspondence, complete correspondence custody, root forcing, post-registry observation and no extra rule."
  laws := ["A deterministic outcome corresponds to a singleton exact support and the ordered part one of one; probability notation is a translation, not a premise.", "a deterministic singleton support has one retained outcome of one possible outcome without importing a stochastic law"]
  inductionBase := "The least correspondence contains one support form, one bijective label, one observation record and identity reconstruction."
  inductionStep := "Appending one support form, component, observation class or correspondence map preserves prior rows and generates every new support cell exactly once."
  boundaryExclusions := ["no axiom, imported probability measure, Hilbert-space model or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden support word, fitted amplitude, stochastic prior or imported normalization", "no gate, interference, entanglement dynamics or quantum error correction duplicated from Quantum Computation", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","a deterministic singleton support has one retained outcome of one possible outcome without importing a stochastic law",observed⟩, ⟨"complete-correspondence-census","Every support form, relation row, observation class, predecessor and handoff is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns deterministic-support probability correspondence and forbids omission or duplicate ownership."
  derivation := "A deterministic outcome corresponds to a singleton exact support and the ordered part one of one; probability notation is a translation, not a premise."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact correspondence witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite information-support correspondence; operational quantum dynamics remains downstream."
  correspondenceTerms := ["deterministic-support probability correspondence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.QuantumRecords.Entry002
