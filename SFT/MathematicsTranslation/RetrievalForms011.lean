import SFT.MathematicsTranslation.RetrievalFormsCommon
namespace SFT.MathematicsTranslation.RetrievalForms.Entry011
def observed : Bool := observation 11
def spec : LawSpec where
  claimId := "SFT-INFO-RETR-UPDATE-STALE-BOUNDARY-011"
  title := "Update and stale-index boundaries"
  statement := "An index is current only for the exact source version from which it was generated; any source-incidence change makes the prior affected index stale and forces halt or reconstruction."
  dependencies := ["SFT-INFO-COARSE-COMPLETENESS-012", "SFT-INFO-RETR-CROSS-REFERENCE-GRAPH-010"]
  generationRule := "Generate the complete eight-axis RETR-011 product before observation access."
  grammarBoundary := "Every positive finite RETR-011 record, key, location, query, order class, reference path and registered successor boundary."
  dimensions := dimensions "source-version-index-consistency"
  exactResult := "RETR-011 uniquely retains source-version-index-consistency, complete retrieval custody, root forcing, post-registry observation and no extra rule."
  laws := ["An index is current only for the exact source version from which it was generated; any source-incidence change makes the prior affected index stale and forces halt or reconstruction.", "adding alpha to d2 changes its source version and makes the prior alpha index stale until rebuilt"]
  inductionBase := "The least index contains one source record, one key-location row, one identity query and one reconstruction record."
  inductionStep := "Appending one record, key, location, query operator, rank class or reference edge preserves prior rows and generates every new retrieval cell exactly once."
  boundaryExclusions := ["no axiom, imported relevance judgment, stochastic ranking model or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden document, omitted location, silent tie break, fitted score or stale source version", "no semantic meaning or learning objective imported into the information-law owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","adding alpha to d2 changes its source version and makes the prior alpha index stale until rebuilt",observed⟩, ⟨"complete-retrieval-census","Every source, key, location, result, order class, relevance row and reference edge is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns update and stale-index boundaries and forbids omission or duplicate ownership."
  derivation := "An index is current only for the exact source version from which it was generated; any source-incidence change makes the prior affected index stale and forces halt or reconstruction."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact retrieval witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite retrieval grammar; semantic judgments, learned rankings and unregistered infinite corpora remain explicit boundaries."
  correspondenceTerms := ["update and stale-index boundaries"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.RetrievalForms.Entry011
