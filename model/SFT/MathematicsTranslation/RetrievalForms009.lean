import SFT.MathematicsTranslation.RetrievalFormsCommon
namespace SFT.MathematicsTranslation.RetrievalForms.Entry009
def observed : Bool := observation 9
def spec : LawSpec where
  claimId := "SFT-INFO-RETR-TAXONOMY-009"
  title := "Knowledge organization and taxonomy"
  statement := "A taxonomy is a complete typed parent-child relation with roots, internal classes, leaves and multiple-parent records explicitly retained."
  dependencies := ["SFT-INFO-COARSE-COMPLETENESS-012", "SFT-INFO-RETR-PRECISION-RECALL-008"]
  generationRule := "Generate the complete eight-axis RETR-009 product before observation access."
  grammarBoundary := "Every positive finite RETR-009 record, key, location, query, order class, reference path and registered successor boundary."
  dimensions := dimensions "complete-parent-child-taxonomy"
  exactResult := "RETR-009 uniquely retains complete-parent-child-taxonomy, complete retrieval custody, root forcing, post-registry observation and no extra rule."
  laws := ["A taxonomy is a complete typed parent-child relation with roots, internal classes, leaves and multiple-parent records explicitly retained.", "the taxonomy retains one root, two interior classes and two leaves with every child having one declared parent"]
  inductionBase := "The least index contains one source record, one key-location row, one identity query and one reconstruction record."
  inductionStep := "Appending one record, key, location, query operator, rank class or reference edge preserves prior rows and generates every new retrieval cell exactly once."
  boundaryExclusions := ["no axiom, imported relevance judgment, stochastic ranking model or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden document, omitted location, silent tie break, fitted score or stale source version", "no semantic meaning or learning objective imported into the information-law owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the taxonomy retains one root, two interior classes and two leaves with every child having one declared parent",observed⟩, ⟨"complete-retrieval-census","Every source, key, location, result, order class, relevance row and reference edge is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns knowledge organization and taxonomy and forbids omission or duplicate ownership."
  derivation := "A taxonomy is a complete typed parent-child relation with roots, internal classes, leaves and multiple-parent records explicitly retained."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact retrieval witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite retrieval grammar; semantic judgments, learned rankings and unregistered infinite corpora remain explicit boundaries."
  correspondenceTerms := ["knowledge organization and taxonomy"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.RetrievalForms.Entry009
