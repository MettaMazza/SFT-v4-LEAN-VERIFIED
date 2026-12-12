import SFT.MathematicsTranslation.DataRecordsCommon
namespace SFT.MathematicsTranslation.DataRecords.Entry001
def observed : Bool := observation 1
def spec : LawSpec where
  claimId := "SFT-INFO-RECORD-DATA-IDENTITY-001"
  title := "Data item and record identity"
  statement := "A data item is an exact source-bound field/value record whose canonical identity includes its provenance-bearing source, declared field and complete exact value."
  dependencies := ["SFT-INFO-SYMREP-COMPLETENESS-014"]
  generationRule := "Generate the complete eight-axis RECORD-001 product before observation access."
  grammarBoundary := "Every positive finite RECORD-001 data item, schema, provenance chain, dataset and registered successor boundary."
  dimensions := dimensions "source-field-value-identity"
  exactResult := "RECORD-001 uniquely retains source-field-value-identity, complete record custody, root forcing, post-registry observation and no extra rule."
  laws := ["A data item is an exact source-bound field/value record whose canonical identity includes its provenance-bearing source, declared field and complete exact value.", "data identity retains source, field and exact value"]
  inductionBase := "The least record retains one source, one field, one exact value, one schema row and one canonical identity."
  inductionStep := "Appending one field, row, metadata entry, provenance step or version preserves all prior identities and generates every new custody relation exactly once."
  boundaryExclusions := ["no axiom, imported data model, database convention or target outcome selects the result", "displayed 0 denotes structural absence only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no silent overwrite, hidden missing value, erased alias or unrecorded provenance step", "no sampled row family or unregistered infinite dataset", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","data identity retains source, field and exact value",observed⟩, ⟨"complete-record-census","Every declared data item, field, row, provenance step and omission state is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns data item and record identity and forbids omission or duplicate ownership."
  derivation := "A data item is an exact source-bound field/value record whose canonical identity includes its provenance-bearing source, declared field and complete exact value."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact record witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite record and successor grammar; operational storage systems, legal policy and semantic meaning remain outside this information-law owner."
  correspondenceTerms := ["data item and record identity"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.DataRecords.Entry001
