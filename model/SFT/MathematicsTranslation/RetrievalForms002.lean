import SFT.MathematicsTranslation.RetrievalFormsCommon
namespace SFT.MathematicsTranslation.RetrievalForms.Entry002
def observed : Bool := observation 2
def spec : LawSpec where
  claimId := "SFT-INFO-RETR-EXACT-MEMBERSHIP-002"
  title := "Exact retrieval and membership"
  statement := "Exact retrieval returns all and only locations related to the declared query key; a key outside support returns structural empty-One rather than a numerical value."
  dependencies := ["SFT-INFO-COARSE-COMPLETENESS-012", "SFT-INFO-RETR-INDEX-LOCATION-001"]
  generationRule := "Generate the complete eight-axis RETR-002 product before observation access."
  grammarBoundary := "Every positive finite RETR-002 record, key, location, query, order class, reference path and registered successor boundary."
  dimensions := dimensions "complete-key-membership-retrieval"
  exactResult := "RETR-002 uniquely retains complete-key-membership-retrieval, complete retrieval custody, root forcing, post-registry observation and no extra rule."
  laws := ["Exact retrieval returns all and only locations related to the declared query key; a key outside support returns structural empty-One rather than a numerical value.", "exact membership retrieval returns both and only beta locations while an absent term returns structural empty-One"]
  inductionBase := "The least index contains one source record, one key-location row, one identity query and one reconstruction record."
  inductionStep := "Appending one record, key, location, query operator, rank class or reference edge preserves prior rows and generates every new retrieval cell exactly once."
  boundaryExclusions := ["no axiom, imported relevance judgment, stochastic ranking model or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden document, omitted location, silent tie break, fitted score or stale source version", "no semantic meaning or learning objective imported into the information-law owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","exact membership retrieval returns both and only beta locations while an absent term returns structural empty-One",observed⟩, ⟨"complete-retrieval-census","Every source, key, location, result, order class, relevance row and reference edge is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns exact retrieval and membership and forbids omission or duplicate ownership."
  derivation := "Exact retrieval returns all and only locations related to the declared query key; a key outside support returns structural empty-One rather than a numerical value."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact retrieval witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite retrieval grammar; semantic judgments, learned rankings and unregistered infinite corpora remain explicit boundaries."
  correspondenceTerms := ["exact retrieval and membership"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.RetrievalForms.Entry002
