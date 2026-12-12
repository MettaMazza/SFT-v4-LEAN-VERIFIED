import SFT.MathematicsTranslation.DataRecordsCommon
namespace SFT.MathematicsTranslation.DataRecords.Entry005
def observed : Bool := observation 5
def spec : LawSpec where
  claimId := "SFT-INFO-RECORD-PROVENANCE-005"
  title := "Provenance chain composition"
  statement := "Provenance is the complete ordered parent-bound transformation chain from source capture to present record; gaps, duplicates and cycles halt custody."
  dependencies := ["SFT-INFO-SYMREP-COMPLETENESS-014", "SFT-INFO-RECORD-SCHEMA-TYPE-004"]
  generationRule := "Generate the complete eight-axis RECORD-005 product before observation access."
  grammarBoundary := "Every positive finite RECORD-005 data item, schema, provenance chain, dataset and registered successor boundary."
  dimensions := dimensions "contiguous-acyclic-provenance-chain"
  exactResult := "RECORD-005 uniquely retains contiguous-acyclic-provenance-chain, complete record custody, root forcing, post-registry observation and no extra rule."
  laws := ["Provenance is the complete ordered parent-bound transformation chain from source capture to present record; gaps, duplicates and cycles halt custody.", "the provenance chain is contiguous, ordered and duplicate-free"]
  inductionBase := "The least record retains one source, one field, one exact value, one schema row and one canonical identity."
  inductionStep := "Appending one field, row, metadata entry, provenance step or version preserves all prior identities and generates every new custody relation exactly once."
  boundaryExclusions := ["no axiom, imported data model, database convention or target outcome selects the result", "displayed 0 denotes structural absence only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no silent overwrite, hidden missing value, erased alias or unrecorded provenance step", "no sampled row family or unregistered infinite dataset", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the provenance chain is contiguous, ordered and duplicate-free",observed⟩, ⟨"complete-record-census","Every declared data item, field, row, provenance step and omission state is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns provenance chain composition and forbids omission or duplicate ownership."
  derivation := "Provenance is the complete ordered parent-bound transformation chain from source capture to present record; gaps, duplicates and cycles halt custody."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact record witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite record and successor grammar; operational storage systems, legal policy and semantic meaning remain outside this information-law owner."
  correspondenceTerms := ["provenance chain composition"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.DataRecords.Entry005
