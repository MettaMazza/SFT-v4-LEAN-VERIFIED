import SFT.MathematicsTranslation.RetrievalFormsCommon
namespace SFT.MathematicsTranslation.RetrievalForms.Entry005
def observed : Bool := observation 5
def spec : LawSpec where
  claimId := "SFT-INFO-RETR-RANKING-ORDER-005"
  title := "Ranking as an exact finite order"
  statement := "Ranking is an exact finite preorder or partial order over retrieved records, retaining comparison witnesses and never importing an unregistered floating score."
  dependencies := ["SFT-INFO-COARSE-COMPLETENESS-012", "SFT-INFO-RETR-QUERY-OBSERVATION-004"]
  generationRule := "Generate the complete eight-axis RETR-005 product before observation access."
  grammarBoundary := "Every positive finite RETR-005 record, key, location, query, order class, reference path and registered successor boundary."
  dimensions := dimensions "exact-finite-ranking-order"
  exactResult := "RETR-005 uniquely retains exact-finite-ranking-order, complete retrieval custody, root forcing, post-registry observation and no extra rule."
  laws := ["Ranking is an exact finite preorder or partial order over retrieved records, retaining comparison witnesses and never importing an unregistered floating score.", "exact positive rank levels three, two and one force the unique order d1 before d2 before d3"]
  inductionBase := "The least index contains one source record, one key-location row, one identity query and one reconstruction record."
  inductionStep := "Appending one record, key, location, query operator, rank class or reference edge preserves prior rows and generates every new retrieval cell exactly once."
  boundaryExclusions := ["no axiom, imported relevance judgment, stochastic ranking model or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden document, omitted location, silent tie break, fitted score or stale source version", "no semantic meaning or learning objective imported into the information-law owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","exact positive rank levels three, two and one force the unique order d1 before d2 before d3",observed⟩, ⟨"complete-retrieval-census","Every source, key, location, result, order class, relevance row and reference edge is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns ranking as an exact finite order and forbids omission or duplicate ownership."
  derivation := "Ranking is an exact finite preorder or partial order over retrieved records, retaining comparison witnesses and never importing an unregistered floating score."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact retrieval witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite retrieval grammar; semantic judgments, learned rankings and unregistered infinite corpora remain explicit boundaries."
  correspondenceTerms := ["ranking as an exact finite order"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.RetrievalForms.Entry005
