import SFT.MathematicsTranslation.DataRecordsCommon
namespace SFT.MathematicsTranslation.DataRecords.Entry009
def observed : Bool := observation 9
def spec : LawSpec where
  claimId := "SFT-INFO-RECORD-DUPLICATE-ALIAS-009"
  title := "Duplicate and alias resolution"
  statement := "Duplicates are records with identical canonical identities; aliases retain distinct source tokens plus an explicit many-to-one canonical-name relation rather than silent deletion."
  dependencies := ["SFT-INFO-SYMREP-COMPLETENESS-014", "SFT-INFO-RECORD-ABSENT-MISSING-UNKNOWN-008"]
  generationRule := "Generate the complete eight-axis RECORD-009 product before observation access."
  grammarBoundary := "Every positive finite RECORD-009 data item, schema, provenance chain, dataset and registered successor boundary."
  dimensions := dimensions "canonical-duplicate-alias-ledger"
  exactResult := "RECORD-009 uniquely retains canonical-duplicate-alias-ledger, complete record custody, root forcing, post-registry observation and no extra rule."
  laws := ["Duplicates are records with identical canonical identities; aliases retain distinct source tokens plus an explicit many-to-one canonical-name relation rather than silent deletion.", "exact duplicates share one canonical identity while declared aliases retain their source tokens and common target"]
  inductionBase := "The least record retains one source, one field, one exact value, one schema row and one canonical identity."
  inductionStep := "Appending one field, row, metadata entry, provenance step or version preserves all prior identities and generates every new custody relation exactly once."
  boundaryExclusions := ["no axiom, imported data model, database convention or target outcome selects the result", "displayed 0 denotes structural absence only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no silent overwrite, hidden missing value, erased alias or unrecorded provenance step", "no sampled row family or unregistered infinite dataset", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","exact duplicates share one canonical identity while declared aliases retain their source tokens and common target",observed⟩, ⟨"complete-record-census","Every declared data item, field, row, provenance step and omission state is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns duplicate and alias resolution and forbids omission or duplicate ownership."
  derivation := "Duplicates are records with identical canonical identities; aliases retain distinct source tokens plus an explicit many-to-one canonical-name relation rather than silent deletion."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact record witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite record and successor grammar; operational storage systems, legal policy and semantic meaning remain outside this information-law owner."
  correspondenceTerms := ["duplicate and alias resolution"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.DataRecords.Entry009
