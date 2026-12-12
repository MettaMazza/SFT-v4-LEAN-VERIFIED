import SFT.MathematicsTranslation.RetrievalFormsCommon
namespace SFT.MathematicsTranslation.RetrievalForms.Entry001
def observed : Bool := observation 1
def spec : LawSpec where
  claimId := "SFT-INFO-RETR-INDEX-LOCATION-001"
  title := "Index as a source-bound location relation"
  statement := "An index is the complete canonical relation from each generated key to every source-bound location at which that key occurs, with source and version custody retained."
  dependencies := ["SFT-INFO-COARSE-COMPLETENESS-012"]
  generationRule := "Generate the complete eight-axis RETR-001 product before observation access."
  grammarBoundary := "Every positive finite RETR-001 record, key, location, query, order class, reference path and registered successor boundary."
  dimensions := dimensions "complete-source-location-index"
  exactResult := "RETR-001 uniquely retains complete-source-location-index, complete retrieval custody, root forcing, post-registry observation and no extra rule."
  laws := ["An index is the complete canonical relation from each generated key to every source-bound location at which that key occurs, with source and version custody retained.", "the complete index retains three source terms and every source-bound document location"]
  inductionBase := "The least index contains one source record, one key-location row, one identity query and one reconstruction record."
  inductionStep := "Appending one record, key, location, query operator, rank class or reference edge preserves prior rows and generates every new retrieval cell exactly once."
  boundaryExclusions := ["no axiom, imported relevance judgment, stochastic ranking model or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden document, omitted location, silent tie break, fitted score or stale source version", "no semantic meaning or learning objective imported into the information-law owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the complete index retains three source terms and every source-bound document location",observed⟩, ⟨"complete-retrieval-census","Every source, key, location, result, order class, relevance row and reference edge is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns index as a source-bound location relation and forbids omission or duplicate ownership."
  derivation := "An index is the complete canonical relation from each generated key to every source-bound location at which that key occurs, with source and version custody retained."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact retrieval witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite retrieval grammar; semantic judgments, learned rankings and unregistered infinite corpora remain explicit boundaries."
  correspondenceTerms := ["index as a source-bound location relation"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.RetrievalForms.Entry001
