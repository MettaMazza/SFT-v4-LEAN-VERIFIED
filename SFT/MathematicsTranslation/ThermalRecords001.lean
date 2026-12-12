import SFT.MathematicsTranslation.ThermalRecordsCommon
namespace SFT.MathematicsTranslation.ThermalRecords.Entry001
def observed : Bool := observation 1
def spec : LawSpec where
  claimId := "SFT-INFO-THERM-PHYSICAL-CUSTODY-001"
  title := "Information record as a physical custody obligation"
  statement := "A retained information distinction requires a physically distinguishable custody record, while carrier material, energy and dynamics remain explicit downstream variables."
  dependencies := ["SFT-INFO-PRIV-COMPLETENESS-010"]
  generationRule := "Generate the complete eight-axis THERM-001 product before observation access."
  grammarBoundary := "Every positive finite THERM-001 record form, merge, predecessor class, held label, reset cycle and registered successor boundary."
  dimensions := dimensions "distinguishable-carrier-custody"
  exactResult := "THERM-001 uniquely retains distinguishable-carrier-custody, complete record custody, root forcing, post-registry observation and no extra rule."
  laws := ["A retained information distinction requires a physically distinguishable custody record, while carrier material, energy and dynamics remain explicit downstream variables.", "two logical record forms require two distinguishable physical custody labels while leaving carrier implementation open"]
  inductionBase := "The least physical-custody interface contains one record form, one carrier label, identity transport and structural empty-One loss ledger."
  inductionStep := "Appending one record form, transition, measurement class or cycle step preserves prior records and generates every new predecessor and custody row exactly once."
  boundaryExclusions := ["no axiom, imported thermodynamic formula, dimensional constant or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden predecessor, erased provenance, fitted energy value or carrier-specific assumption", "no physical work, heat or temperature law claimed without the Physics-owned translation", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","two logical record forms require two distinguishable physical custody labels while leaving carrier implementation open",observed⟩, ⟨"complete-thermodynamic-interface-census","Every record form, image, predecessor label, measurement and reset row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns information record as a physical custody obligation and forbids omission or duplicate ownership."
  derivation := "A retained information distinction requires a physically distinguishable custody record, while carrier material, energy and dynamics remain explicit downstream variables."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact interface witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite information-thermodynamics interface; dimensional physical laws remain owned and validated by Physics."
  correspondenceTerms := ["information record as a physical custody obligation"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ThermalRecords.Entry001
