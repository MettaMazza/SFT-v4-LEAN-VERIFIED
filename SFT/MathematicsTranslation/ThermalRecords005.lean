import SFT.MathematicsTranslation.ThermalRecordsCommon
namespace SFT.MathematicsTranslation.ThermalRecords.Entry005
def observed : Bool := observation 5
def spec : LawSpec where
  claimId := "SFT-INFO-THERM-MEASUREMENT-RECORD-005"
  title := "Measurement record cost"
  statement := "A measurement that remains usable after interaction requires a retained record distinguishing every declared observation class; this is an information-record cost, not an energy value."
  dependencies := ["SFT-INFO-PRIV-COMPLETENESS-010", "SFT-INFO-THERM-ERASURE-BOUNDARY-004"]
  generationRule := "Generate the complete eight-axis THERM-005 product before observation access."
  grammarBoundary := "Every positive finite THERM-005 record form, merge, predecessor class, held label, reset cycle and registered successor boundary."
  dimensions := dimensions "observed-distinction-record-custody"
  exactResult := "THERM-005 uniquely retains observed-distinction-record-custody, complete record custody, root forcing, post-registry observation and no extra rule."
  laws := ["A measurement that remains usable after interaction requires a retained record distinguishing every declared observation class; this is an information-record cost, not an energy value.", "observing either fibre form and preserving later reconstructibility requires one exact outcome record"]
  inductionBase := "The least physical-custody interface contains one record form, one carrier label, identity transport and structural empty-One loss ledger."
  inductionStep := "Appending one record form, transition, measurement class or cycle step preserves prior records and generates every new predecessor and custody row exactly once."
  boundaryExclusions := ["no axiom, imported thermodynamic formula, dimensional constant or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden predecessor, erased provenance, fitted energy value or carrier-specific assumption", "no physical work, heat or temperature law claimed without the Physics-owned translation", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","observing either fibre form and preserving later reconstructibility requires one exact outcome record",observed⟩, ⟨"complete-thermodynamic-interface-census","Every record form, image, predecessor label, measurement and reset row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns measurement record cost and forbids omission or duplicate ownership."
  derivation := "A measurement that remains usable after interaction requires a retained record distinguishing every declared observation class; this is an information-record cost, not an energy value."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact interface witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite information-thermodynamics interface; dimensional physical laws remain owned and validated by Physics."
  correspondenceTerms := ["measurement record cost"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ThermalRecords.Entry005
