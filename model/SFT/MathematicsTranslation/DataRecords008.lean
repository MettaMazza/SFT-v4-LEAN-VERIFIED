import SFT.MathematicsTranslation.DataRecordsCommon
namespace SFT.MathematicsTranslation.DataRecords.Entry008
def observed : Bool := observation 8
def spec : LawSpec where
  claimId := "SFT-INFO-RECORD-ABSENT-MISSING-UNKNOWN-008"
  title := "Missing, absent and unknown distinctions"
  statement := "Structural absence displayed as 0, an expected-but-missing record and a retained record with unknown value are distinct states and may never be collapsed into a numerical zero."
  dependencies := ["SFT-INFO-SYMREP-COMPLETENESS-014", "SFT-INFO-RECORD-VERSION-REVISION-007"]
  generationRule := "Generate the complete eight-axis RECORD-008 product before observation access."
  grammarBoundary := "Every positive finite RECORD-008 data item, schema, provenance chain, dataset and registered successor boundary."
  dimensions := dimensions "three-way-absence-missing-unknown"
  exactResult := "RECORD-008 uniquely retains three-way-absence-missing-unknown, complete record custody, root forcing, post-registry observation and no extra rule."
  laws := ["Structural absence displayed as 0, an expected-but-missing record and a retained record with unknown value are distinct states and may never be collapsed into a numerical zero.", "structural absence, missing expected record and unknown retained value remain three distinct tagged states"]
  inductionBase := "The least record retains one source, one field, one exact value, one schema row and one canonical identity."
  inductionStep := "Appending one field, row, metadata entry, provenance step or version preserves all prior identities and generates every new custody relation exactly once."
  boundaryExclusions := ["no axiom, imported data model, database convention or target outcome selects the result", "displayed 0 denotes structural absence only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no silent overwrite, hidden missing value, erased alias or unrecorded provenance step", "no sampled row family or unregistered infinite dataset", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","structural absence, missing expected record and unknown retained value remain three distinct tagged states",observed⟩, ⟨"complete-record-census","Every declared data item, field, row, provenance step and omission state is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns missing, absent and unknown distinctions and forbids omission or duplicate ownership."
  derivation := "Structural absence displayed as 0, an expected-but-missing record and a retained record with unknown value are distinct states and may never be collapsed into a numerical zero."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact record witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite record and successor grammar; operational storage systems, legal policy and semantic meaning remain outside this information-law owner."
  correspondenceTerms := ["missing, absent and unknown distinctions"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.DataRecords.Entry008
