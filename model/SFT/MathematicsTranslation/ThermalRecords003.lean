import SFT.MathematicsTranslation.ThermalRecordsCommon
namespace SFT.MathematicsTranslation.ThermalRecords.Entry003
def observed : Bool := observation 3
def spec : LawSpec where
  claimId := "SFT-INFO-THERM-REVERSIBLE-RETENTION-003"
  title := "Reversible record retention"
  statement := "Retaining the exact predecessor label alongside a merged image makes the transition injective on the extended record and forces exact reversal."
  dependencies := ["SFT-INFO-PRIV-COMPLETENESS-010", "SFT-INFO-THERM-IRREVERSIBLE-MERGE-002"]
  generationRule := "Generate the complete eight-axis THERM-003 product before observation access."
  grammarBoundary := "Every positive finite THERM-003 record form, merge, predecessor class, held label, reset cycle and registered successor boundary."
  dimensions := dimensions "held-predecessor-reversal-record"
  exactResult := "THERM-003 uniquely retains held-predecessor-reversal-record, complete record custody, root forcing, post-registry observation and no extra rule."
  laws := ["Retaining the exact predecessor label alongside a merged image makes the transition injective on the extended record and forces exact reversal.", "retaining one exact predecessor label makes both merged transitions reversible"]
  inductionBase := "The least physical-custody interface contains one record form, one carrier label, identity transport and structural empty-One loss ledger."
  inductionStep := "Appending one record form, transition, measurement class or cycle step preserves prior records and generates every new predecessor and custody row exactly once."
  boundaryExclusions := ["no axiom, imported thermodynamic formula, dimensional constant or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden predecessor, erased provenance, fitted energy value or carrier-specific assumption", "no physical work, heat or temperature law claimed without the Physics-owned translation", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","retaining one exact predecessor label makes both merged transitions reversible",observed⟩, ⟨"complete-thermodynamic-interface-census","Every record form, image, predecessor label, measurement and reset row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns reversible record retention and forbids omission or duplicate ownership."
  derivation := "Retaining the exact predecessor label alongside a merged image makes the transition injective on the extended record and forces exact reversal."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact interface witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite information-thermodynamics interface; dimensional physical laws remain owned and validated by Physics."
  correspondenceTerms := ["reversible record retention"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ThermalRecords.Entry003
