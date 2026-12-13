import SFT.MathematicsTranslation.RetrievalFormsCommon
namespace SFT.MathematicsTranslation.RetrievalForms.Entry007
def observed : Bool := observation 7
def spec : LawSpec where
  claimId := "SFT-INFO-RETR-RELEVANCE-RELATION-007"
  title := "Relevance as a registered relation"
  statement := "Relevance is an independently registered query-record relation and cannot be inferred from retrieval order, popularity or evaluator preference."
  dependencies := ["SFT-INFO-COARSE-COMPLETENESS-012", "SFT-INFO-RETR-TIE-INCOMPARABILITY-006"]
  generationRule := "Generate the complete eight-axis RETR-007 product before observation access."
  grammarBoundary := "Every positive finite RETR-007 record, key, location, query, order class, reference path and registered successor boundary."
  dimensions := dimensions "query-record-relevance-registry"
  exactResult := "RETR-007 uniquely retains query-record-relevance-registry, complete retrieval custody, root forcing, post-registry observation and no extra rule."
  laws := ["Relevance is an independently registered query-record relation and cannot be inferred from retrieval order, popularity or evaluator preference.", "the frozen relevance relation retains exactly two documents for query q and does not infer relevance from rank"]
  inductionBase := "The least index contains one source record, one key-location row, one identity query and one reconstruction record."
  inductionStep := "Appending one record, key, location, query operator, rank class or reference edge preserves prior rows and generates every new retrieval cell exactly once."
  boundaryExclusions := ["no axiom, imported relevance judgment, stochastic ranking model or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden document, omitted location, silent tie break, fitted score or stale source version", "no semantic meaning or learning objective imported into the information-law owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the frozen relevance relation retains exactly two documents for query q and does not infer relevance from rank",observed⟩, ⟨"complete-retrieval-census","Every source, key, location, result, order class, relevance row and reference edge is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns relevance as a registered relation and forbids omission or duplicate ownership."
  derivation := "Relevance is an independently registered query-record relation and cannot be inferred from retrieval order, popularity or evaluator preference."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact retrieval witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite retrieval grammar; semantic judgments, learned rankings and unregistered infinite corpora remain explicit boundaries."
  correspondenceTerms := ["relevance as a registered relation"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.RetrievalForms.Entry007
