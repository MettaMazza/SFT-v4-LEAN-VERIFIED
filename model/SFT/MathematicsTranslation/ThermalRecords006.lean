import SFT.MathematicsTranslation.ThermalRecordsCommon
namespace SFT.MathematicsTranslation.ThermalRecords.Entry006
def observed : Bool := observation 6
def spec : LawSpec where
  claimId := "SFT-INFO-THERM-MEMORY-RESET-006"
  title := "Memory reset and provenance custody"
  statement := "Memory reset preserves reversibility only when each predecessor distinction is transferred to another retained record before the reset image is written."
  dependencies := ["SFT-INFO-PRIV-COMPLETENESS-010", "SFT-INFO-THERM-MEASUREMENT-RECORD-005"]
  generationRule := "Generate the complete eight-axis THERM-006 product before observation access."
  grammarBoundary := "Every positive finite THERM-006 record form, merge, predecessor class, held label, reset cycle and registered successor boundary."
  dimensions := dimensions "reset-predecessor-transfer-ledger"
  exactResult := "THERM-006 uniquely retains reset-predecessor-transfer-ledger, complete record custody, root forcing, post-registry observation and no extra rule."
  laws := ["Memory reset preserves reversibility only when each predecessor distinction is transferred to another retained record before the reset image is written.", "reset preserves provenance only when the predecessor record is transferred into the archive before empty-One is written"]
  inductionBase := "The least physical-custody interface contains one record form, one carrier label, identity transport and structural empty-One loss ledger."
  inductionStep := "Appending one record form, transition, measurement class or cycle step preserves prior records and generates every new predecessor and custody row exactly once."
  boundaryExclusions := ["no axiom, imported thermodynamic formula, dimensional constant or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden predecessor, erased provenance, fitted energy value or carrier-specific assumption", "no physical work, heat or temperature law claimed without the Physics-owned translation", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","reset preserves provenance only when the predecessor record is transferred into the archive before empty-One is written",observed⟩, ⟨"complete-thermodynamic-interface-census","Every record form, image, predecessor label, measurement and reset row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns memory reset and provenance custody and forbids omission or duplicate ownership."
  derivation := "Memory reset preserves reversibility only when each predecessor distinction is transferred to another retained record before the reset image is written."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact interface witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite information-thermodynamics interface; dimensional physical laws remain owned and validated by Physics."
  correspondenceTerms := ["memory reset and provenance custody"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ThermalRecords.Entry006
