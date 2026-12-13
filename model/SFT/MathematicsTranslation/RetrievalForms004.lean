import SFT.MathematicsTranslation.RetrievalFormsCommon
namespace SFT.MathematicsTranslation.RetrievalForms.Entry004
def observed : Bool := observation 4
def spec : LawSpec where
  claimId := "SFT-INFO-RETR-QUERY-OBSERVATION-004"
  title := "Query as a declared observation"
  statement := "A query is a declared observation over indexed support; its operators, key scope and combination rule must be frozen before result access."
  dependencies := ["SFT-INFO-COARSE-COMPLETENESS-012", "SFT-INFO-RETR-FORWARD-INVERTED-003"]
  generationRule := "Generate the complete eight-axis RETR-004 product before observation access."
  grammarBoundary := "Every positive finite RETR-004 record, key, location, query, order class, reference path and registered successor boundary."
  dimensions := dimensions "registered-query-observation-map"
  exactResult := "RETR-004 uniquely retains registered-query-observation-map, complete retrieval custody, root forcing, post-registry observation and no extra rule."
  laws := ["A query is a declared observation over indexed support; its operators, key scope and combination rule must be frozen before result access.", "the declared conjunction observation alpha AND beta returns the single jointly matching document"]
  inductionBase := "The least index contains one source record, one key-location row, one identity query and one reconstruction record."
  inductionStep := "Appending one record, key, location, query operator, rank class or reference edge preserves prior rows and generates every new retrieval cell exactly once."
  boundaryExclusions := ["no axiom, imported relevance judgment, stochastic ranking model or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden document, omitted location, silent tie break, fitted score or stale source version", "no semantic meaning or learning objective imported into the information-law owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the declared conjunction observation alpha AND beta returns the single jointly matching document",observed⟩, ⟨"complete-retrieval-census","Every source, key, location, result, order class, relevance row and reference edge is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns query as a declared observation and forbids omission or duplicate ownership."
  derivation := "A query is a declared observation over indexed support; its operators, key scope and combination rule must be frozen before result access."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact retrieval witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite retrieval grammar; semantic judgments, learned rankings and unregistered infinite corpora remain explicit boundaries."
  correspondenceTerms := ["query as a declared observation"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.RetrievalForms.Entry004
