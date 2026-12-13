import SFT.MathematicsTranslation.DataRecordsCommon
namespace SFT.MathematicsTranslation.DataRecords.Entry012
def observed : Bool := observation 12
def spec : LawSpec where
  claimId := "SFT-INFO-RECORD-CUSTODY-REPRODUCIBILITY-012"
  title := "Record custody and reproducibility certificate"
  statement := "A reproducibility certificate binds data, metadata, provenance, schema and integrity identities so an independent reconstruction yields the same complete record identity or halts."
  dependencies := ["SFT-INFO-SYMREP-COMPLETENESS-014", "SFT-INFO-RECORD-DATASET-COMPLETENESS-011"]
  generationRule := "Generate the complete eight-axis RECORD-012 product before observation access."
  grammarBoundary := "Every positive finite RECORD-012 data item, schema, provenance chain, dataset and registered successor boundary."
  dimensions := dimensions "reconstructing-custody-package"
  exactResult := "RECORD-012 uniquely retains reconstructing-custody-package, complete record custody, root forcing, post-registry observation and no extra rule."
  laws := ["A reproducibility certificate binds data, metadata, provenance, schema and integrity identities so an independent reconstruction yields the same complete record identity or halts.", "the custody package reproduces the same source, metadata, provenance and integrity identity"]
  inductionBase := "The least record retains one source, one field, one exact value, one schema row and one canonical identity."
  inductionStep := "Appending one field, row, metadata entry, provenance step or version preserves all prior identities and generates every new custody relation exactly once."
  boundaryExclusions := ["no axiom, imported data model, database convention or target outcome selects the result", "displayed 0 denotes structural absence only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no silent overwrite, hidden missing value, erased alias or unrecorded provenance step", "no sampled row family or unregistered infinite dataset", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the custody package reproduces the same source, metadata, provenance and integrity identity",observed⟩, ⟨"complete-record-census","Every declared data item, field, row, provenance step and omission state is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns record custody and reproducibility certificate and forbids omission or duplicate ownership."
  derivation := "A reproducibility certificate binds data, metadata, provenance, schema and integrity identities so an independent reconstruction yields the same complete record identity or halts."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact record witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite record and successor grammar; operational storage systems, legal policy and semantic meaning remain outside this information-law owner."
  correspondenceTerms := ["record custody and reproducibility certificate"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.DataRecords.Entry012
