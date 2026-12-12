import SFT.MathematicsTranslation.DataRecordsCommon
namespace SFT.MathematicsTranslation.DataRecords.Entry010
def observed : Bool := observation 10
def spec : LawSpec where
  claimId := "SFT-INFO-RECORD-LINKAGE-IDENTITY-010"
  title := "Record linkage and identity boundaries"
  statement := "Record linkage is an exact declared relation between source identities; unresolved candidates remain explicit alternatives and no fitted similarity threshold silently selects identity."
  dependencies := ["SFT-INFO-SYMREP-COMPLETENESS-014", "SFT-INFO-RECORD-DUPLICATE-ALIAS-009"]
  generationRule := "Generate the complete eight-axis RECORD-010 product before observation access."
  grammarBoundary := "Every positive finite RECORD-010 data item, schema, provenance chain, dataset and registered successor boundary."
  dimensions := dimensions "complete-link-alternative-ledger"
  exactResult := "RECORD-010 uniquely retains complete-link-alternative-ledger, complete record custody, root forcing, post-registry observation and no extra rule."
  laws := ["Record linkage is an exact declared relation between source identities; unresolved candidates remain explicit alternatives and no fitted similarity threshold silently selects identity.", "record linkage retains the exact key match and every unresolved alternative"]
  inductionBase := "The least record retains one source, one field, one exact value, one schema row and one canonical identity."
  inductionStep := "Appending one field, row, metadata entry, provenance step or version preserves all prior identities and generates every new custody relation exactly once."
  boundaryExclusions := ["no axiom, imported data model, database convention or target outcome selects the result", "displayed 0 denotes structural absence only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no silent overwrite, hidden missing value, erased alias or unrecorded provenance step", "no sampled row family or unregistered infinite dataset", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","record linkage retains the exact key match and every unresolved alternative",observed⟩, ⟨"complete-record-census","Every declared data item, field, row, provenance step and omission state is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns record linkage and identity boundaries and forbids omission or duplicate ownership."
  derivation := "Record linkage is an exact declared relation between source identities; unresolved candidates remain explicit alternatives and no fitted similarity threshold silently selects identity."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact record witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite record and successor grammar; operational storage systems, legal policy and semantic meaning remain outside this information-law owner."
  correspondenceTerms := ["record linkage and identity boundaries"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.DataRecords.Entry010
