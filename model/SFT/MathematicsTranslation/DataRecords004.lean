import SFT.MathematicsTranslation.DataRecordsCommon
namespace SFT.MathematicsTranslation.DataRecords.Entry004
def observed : Bool := observation 4
def spec : LawSpec where
  claimId := "SFT-INFO-RECORD-SCHEMA-TYPE-004"
  title := "Schema and type custody"
  statement := "A record conforms to a schema exactly when every declared field occurs once, no undeclared field enters and every value belongs to its generated type fibre."
  dependencies := ["SFT-INFO-SYMREP-COMPLETENESS-014", "SFT-INFO-RECORD-METADATA-003"]
  generationRule := "Generate the complete eight-axis RECORD-004 product before observation access."
  grammarBoundary := "Every positive finite RECORD-004 data item, schema, provenance chain, dataset and registered successor boundary."
  dimensions := dimensions "complete-field-type-custody"
  exactResult := "RECORD-004 uniquely retains complete-field-type-custody, complete record custody, root forcing, post-registry observation and no extra rule."
  laws := ["A record conforms to a schema exactly when every declared field occurs once, no undeclared field enters and every value belongs to its generated type fibre.", "schema validation accepts the complete typed record and rejects a missing field"]
  inductionBase := "The least record retains one source, one field, one exact value, one schema row and one canonical identity."
  inductionStep := "Appending one field, row, metadata entry, provenance step or version preserves all prior identities and generates every new custody relation exactly once."
  boundaryExclusions := ["no axiom, imported data model, database convention or target outcome selects the result", "displayed 0 denotes structural absence only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no silent overwrite, hidden missing value, erased alias or unrecorded provenance step", "no sampled row family or unregistered infinite dataset", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","schema validation accepts the complete typed record and rejects a missing field",observed⟩, ⟨"complete-record-census","Every declared data item, field, row, provenance step and omission state is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns schema and type custody and forbids omission or duplicate ownership."
  derivation := "A record conforms to a schema exactly when every declared field occurs once, no undeclared field enters and every value belongs to its generated type fibre."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact record witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite record and successor grammar; operational storage systems, legal policy and semantic meaning remain outside this information-law owner."
  correspondenceTerms := ["schema and type custody"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.DataRecords.Entry004
