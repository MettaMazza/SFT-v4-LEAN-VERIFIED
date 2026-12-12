import SFT.MathematicsTranslation.RetrievalFormsCommon
namespace SFT.MathematicsTranslation.RetrievalForms.Entry003
def observed : Bool := observation 3
def spec : LawSpec where
  claimId := "SFT-INFO-RETR-FORWARD-INVERTED-003"
  title := "Inverted and forward index correspondence"
  statement := "Forward and inverted indexes correspond exactly when exhaustive inversion and reconstruction preserve every document-key incidence and provenance record."
  dependencies := ["SFT-INFO-COARSE-COMPLETENESS-012", "SFT-INFO-RETR-EXACT-MEMBERSHIP-002"]
  generationRule := "Generate the complete eight-axis RETR-003 product before observation access."
  grammarBoundary := "Every positive finite RETR-003 record, key, location, query, order class, reference path and registered successor boundary."
  dimensions := dimensions "invertible-forward-inverted-ledger"
  exactResult := "RETR-003 uniquely retains invertible-forward-inverted-ledger, complete retrieval custody, root forcing, post-registry observation and no extra rule."
  laws := ["Forward and inverted indexes correspond exactly when exhaustive inversion and reconstruction preserve every document-key incidence and provenance record.", "inverting the forward index and reconstructing each document term set reproduces all three source records"]
  inductionBase := "The least index contains one source record, one key-location row, one identity query and one reconstruction record."
  inductionStep := "Appending one record, key, location, query operator, rank class or reference edge preserves prior rows and generates every new retrieval cell exactly once."
  boundaryExclusions := ["no axiom, imported relevance judgment, stochastic ranking model or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden document, omitted location, silent tie break, fitted score or stale source version", "no semantic meaning or learning objective imported into the information-law owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","inverting the forward index and reconstructing each document term set reproduces all three source records",observed⟩, ⟨"complete-retrieval-census","Every source, key, location, result, order class, relevance row and reference edge is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns inverted and forward index correspondence and forbids omission or duplicate ownership."
  derivation := "Forward and inverted indexes correspond exactly when exhaustive inversion and reconstruction preserve every document-key incidence and provenance record."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact retrieval witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite retrieval grammar; semantic judgments, learned rankings and unregistered infinite corpora remain explicit boundaries."
  correspondenceTerms := ["inverted and forward index correspondence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.RetrievalForms.Entry003
