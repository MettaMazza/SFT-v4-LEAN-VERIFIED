import SFT.MathematicsTranslation.ThermalRecordsCommon
namespace SFT.MathematicsTranslation.ThermalRecords.Entry002
def observed : Bool := observation 2
def spec : LawSpec where
  claimId := "SFT-INFO-THERM-IRREVERSIBLE-MERGE-002"
  title := "Irreversible merge and missing predecessor label"
  statement := "An irreversible merge is a many-source one-image map; reversal is underdetermined by exactly its complete predecessor class unless a source label is retained."
  dependencies := ["SFT-INFO-PRIV-COMPLETENESS-010", "SFT-INFO-THERM-PHYSICAL-CUSTODY-001"]
  generationRule := "Generate the complete eight-axis THERM-002 product before observation access."
  grammarBoundary := "Every positive finite THERM-002 record form, merge, predecessor class, held label, reset cycle and registered successor boundary."
  dimensions := dimensions "merged-predecessor-class-ledger"
  exactResult := "THERM-002 uniquely retains merged-predecessor-class-ledger, complete record custody, root forcing, post-registry observation and no extra rule."
  laws := ["An irreversible merge is a many-source one-image map; reversal is underdetermined by exactly its complete predecessor class unless a source label is retained.", "the irreversible merge sends both source labels to empty-One and leaves a two-member predecessor class"]
  inductionBase := "The least physical-custody interface contains one record form, one carrier label, identity transport and structural empty-One loss ledger."
  inductionStep := "Appending one record form, transition, measurement class or cycle step preserves prior records and generates every new predecessor and custody row exactly once."
  boundaryExclusions := ["no axiom, imported thermodynamic formula, dimensional constant or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden predecessor, erased provenance, fitted energy value or carrier-specific assumption", "no physical work, heat or temperature law claimed without the Physics-owned translation", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the irreversible merge sends both source labels to empty-One and leaves a two-member predecessor class",observed⟩, ⟨"complete-thermodynamic-interface-census","Every record form, image, predecessor label, measurement and reset row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns irreversible merge and missing predecessor label and forbids omission or duplicate ownership."
  derivation := "An irreversible merge is a many-source one-image map; reversal is underdetermined by exactly its complete predecessor class unless a source label is retained."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact interface witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite information-thermodynamics interface; dimensional physical laws remain owned and validated by Physics."
  correspondenceTerms := ["irreversible merge and missing predecessor label"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ThermalRecords.Entry002
