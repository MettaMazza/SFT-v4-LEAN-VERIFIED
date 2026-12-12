import SFT.MathematicsTranslation.RetrievalFormsCommon
namespace SFT.MathematicsTranslation.RetrievalForms.Entry008
def observed : Bool := observation 8
def spec : LawSpec where
  claimId := "SFT-INFO-RETR-PRECISION-RECALL-008"
  title := "Precision and recall exact-part correspondence"
  statement := "Precision and recall are exact ordered parts: retained relevant retrieved forms over retrieved forms, and retained relevant retrieved forms over registered relevant forms."
  dependencies := ["SFT-INFO-COARSE-COMPLETENESS-012", "SFT-INFO-RETR-RELEVANCE-RELATION-007"]
  generationRule := "Generate the complete eight-axis RETR-008 product before observation access."
  grammarBoundary := "Every positive finite RETR-008 record, key, location, query, order class, reference path and registered successor boundary."
  dimensions := dimensions "retrieved-relevant-exact-parts"
  exactResult := "RETR-008 uniquely retains retrieved-relevant-exact-parts, complete retrieval custody, root forcing, post-registry observation and no extra rule."
  laws := ["Precision and recall are exact ordered parts: retained relevant retrieved forms over retrieved forms, and retained relevant retrieved forms over registered relevant forms.", "retrieving d1,d2 against relevant d1,d3 yields exact precision and recall parts one of two"]
  inductionBase := "The least index contains one source record, one key-location row, one identity query and one reconstruction record."
  inductionStep := "Appending one record, key, location, query operator, rank class or reference edge preserves prior rows and generates every new retrieval cell exactly once."
  boundaryExclusions := ["no axiom, imported relevance judgment, stochastic ranking model or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden document, omitted location, silent tie break, fitted score or stale source version", "no semantic meaning or learning objective imported into the information-law owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","retrieving d1,d2 against relevant d1,d3 yields exact precision and recall parts one of two",observed⟩, ⟨"complete-retrieval-census","Every source, key, location, result, order class, relevance row and reference edge is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns precision and recall exact-part correspondence and forbids omission or duplicate ownership."
  derivation := "Precision and recall are exact ordered parts: retained relevant retrieved forms over retrieved forms, and retained relevant retrieved forms over registered relevant forms."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact retrieval witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite retrieval grammar; semantic judgments, learned rankings and unregistered infinite corpora remain explicit boundaries."
  correspondenceTerms := ["precision and recall exact-part correspondence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.RetrievalForms.Entry008
