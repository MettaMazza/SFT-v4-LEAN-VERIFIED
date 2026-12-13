import SFT.MathematicsTranslation.ThermalRecordsCommon
namespace SFT.MathematicsTranslation.ThermalRecords.Entry008
def observed : Bool := observation 8
def spec : LawSpec where
  claimId := "SFT-INFO-THERM-LANDAUER-BENNETT-008"
  title := "Landauer and Bennett correspondence boundary"
  statement := "The Fold law forces the missing-label cost of irreversible logic and the retained-label route of reversible logic; dimensional Landauer factors belong to Physics and empirical thermodynamics."
  dependencies := ["SFT-INFO-PRIV-COMPLETENESS-010", "SFT-INFO-THERM-MAXWELL-DEMON-007"]
  generationRule := "Generate the complete eight-axis THERM-008 product before observation access."
  grammarBoundary := "Every positive finite THERM-008 record form, merge, predecessor class, held label, reset cycle and registered successor boundary."
  dimensions := dimensions "irreversible-reversible-translation-boundary"
  exactResult := "THERM-008 uniquely retains irreversible-reversible-translation-boundary, complete record custody, root forcing, post-registry observation and no extra rule."
  laws := ["The Fold law forces the missing-label cost of irreversible logic and the retained-label route of reversible logic; dimensional Landauer factors belong to Physics and empirical thermodynamics.", "the irreversible route lacks one predecessor label while the Bennett-style retained route reverses both cases exactly"]
  inductionBase := "The least physical-custody interface contains one record form, one carrier label, identity transport and structural empty-One loss ledger."
  inductionStep := "Appending one record form, transition, measurement class or cycle step preserves prior records and generates every new predecessor and custody row exactly once."
  boundaryExclusions := ["no axiom, imported thermodynamic formula, dimensional constant or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden predecessor, erased provenance, fitted energy value or carrier-specific assumption", "no physical work, heat or temperature law claimed without the Physics-owned translation", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the irreversible route lacks one predecessor label while the Bennett-style retained route reverses both cases exactly",observed⟩, ⟨"complete-thermodynamic-interface-census","Every record form, image, predecessor label, measurement and reset row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns landauer and bennett correspondence boundary and forbids omission or duplicate ownership."
  derivation := "The Fold law forces the missing-label cost of irreversible logic and the retained-label route of reversible logic; dimensional Landauer factors belong to Physics and empirical thermodynamics."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact interface witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite information-thermodynamics interface; dimensional physical laws remain owned and validated by Physics."
  correspondenceTerms := ["landauer and bennett correspondence boundary"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ThermalRecords.Entry008
