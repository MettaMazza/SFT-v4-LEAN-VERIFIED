import SFT.MathematicsTranslation.DataRecordsCommon
namespace SFT.MathematicsTranslation.DataRecords.Entry003
def observed : Bool := observation 3
def spec : LawSpec where
  claimId := "SFT-INFO-RECORD-METADATA-003"
  title := "Metadata as retained interpretive record"
  statement := "Metadata is a separate retained record bound to the canonical data identity and carrying the declared schema, unit and source needed to interpret the data without replacing it."
  dependencies := ["SFT-INFO-SYMREP-COMPLETENESS-014", "SFT-INFO-RECORD-TUPLE-RELATION-002"]
  generationRule := "Generate the complete eight-axis RECORD-003 product before observation access."
  grammarBoundary := "Every positive finite RECORD-003 data item, schema, provenance chain, dataset and registered successor boundary."
  dimensions := dimensions "data-bound-metadata-record"
  exactResult := "RECORD-003 uniquely retains data-bound-metadata-record, complete record custody, root forcing, post-registry observation and no extra rule."
  laws := ["Metadata is a separate retained record bound to the canonical data identity and carrying the declared schema, unit and source needed to interpret the data without replacing it.", "metadata binds the record identity, schema, unit and source without replacing the data"]
  inductionBase := "The least record retains one source, one field, one exact value, one schema row and one canonical identity."
  inductionStep := "Appending one field, row, metadata entry, provenance step or version preserves all prior identities and generates every new custody relation exactly once."
  boundaryExclusions := ["no axiom, imported data model, database convention or target outcome selects the result", "displayed 0 denotes structural absence only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no silent overwrite, hidden missing value, erased alias or unrecorded provenance step", "no sampled row family or unregistered infinite dataset", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","metadata binds the record identity, schema, unit and source without replacing the data",observed⟩, ⟨"complete-record-census","Every declared data item, field, row, provenance step and omission state is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns metadata as retained interpretive record and forbids omission or duplicate ownership."
  derivation := "Metadata is a separate retained record bound to the canonical data identity and carrying the declared schema, unit and source needed to interpret the data without replacing it."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact record witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite record and successor grammar; operational storage systems, legal policy and semantic meaning remain outside this information-law owner."
  correspondenceTerms := ["metadata as retained interpretive record"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.DataRecords.Entry003
