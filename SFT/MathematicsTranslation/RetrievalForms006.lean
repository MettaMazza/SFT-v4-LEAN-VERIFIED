import SFT.MathematicsTranslation.RetrievalFormsCommon
namespace SFT.MathematicsTranslation.RetrievalForms.Entry006
def observed : Bool := observation 6
def spec : LawSpec where
  claimId := "SFT-INFO-RETR-TIE-INCOMPARABILITY-006"
  title := "Tie and incomparability custody"
  statement := "Equal ranking evidence forces an explicit tie class; absent comparison evidence forces incomparability. Neither may be broken silently."
  dependencies := ["SFT-INFO-COARSE-COMPLETENESS-012", "SFT-INFO-RETR-RANKING-ORDER-005"]
  generationRule := "Generate the complete eight-axis RETR-006 product before observation access."
  grammarBoundary := "Every positive finite RETR-006 record, key, location, query, order class, reference path and registered successor boundary."
  dimensions := dimensions "tie-and-incomparability-classes"
  exactResult := "RETR-006 uniquely retains tie-and-incomparability-classes, complete retrieval custody, root forcing, post-registry observation and no extra rule."
  laws := ["Equal ranking evidence forces an explicit tie class; absent comparison evidence forces incomparability. Neither may be broken silently.", "two equal rank records remain one explicit tie class while an undeclared pair remains incomparable"]
  inductionBase := "The least index contains one source record, one key-location row, one identity query and one reconstruction record."
  inductionStep := "Appending one record, key, location, query operator, rank class or reference edge preserves prior rows and generates every new retrieval cell exactly once."
  boundaryExclusions := ["no axiom, imported relevance judgment, stochastic ranking model or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden document, omitted location, silent tie break, fitted score or stale source version", "no semantic meaning or learning objective imported into the information-law owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","two equal rank records remain one explicit tie class while an undeclared pair remains incomparable",observed⟩, ⟨"complete-retrieval-census","Every source, key, location, result, order class, relevance row and reference edge is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns tie and incomparability custody and forbids omission or duplicate ownership."
  derivation := "Equal ranking evidence forces an explicit tie class; absent comparison evidence forces incomparability. Neither may be broken silently."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact retrieval witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite retrieval grammar; semantic judgments, learned rankings and unregistered infinite corpora remain explicit boundaries."
  correspondenceTerms := ["tie and incomparability custody"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.RetrievalForms.Entry006
