import SFT.EngineeringTranslation.NovelProtocolRecord
import SFT.Physics.NewSectorPhenotype
namespace SFT.EngineeringTranslation.SectorDetectionProtocol
open SFT.Host SFT.Host.Canonical NovelProtocolRecord
open SFT.Physics.NewSectorPhenotype
def upstream : List String := ["SFT-PHYS-FORCE-PRIME-SECTOR-LADDER-002", "SFT-PHYS-FORCE-COMPLETE-SECTOR-INVENTORY-003", "SFT-PHYS-NO-EXTRA-SECTOR-PARTICLE-BOUNDARY-093", "SFT-PHYS-VALIDATION-NEW-SECTOR-COMPLETE-FAMILY-095"]
def domainFields : List String := ["sealed-sector-signature-table", "blind-signal-region", "background-and-systematic-model", "detector-efficiency-and-resolution", "outside-list-falsification-record", "independent-channel-and-replication"]
def controls : List String := ["known-sector-injection", "null-injection", "sideband", "label-permutation", "detector-off", "independent-analysis"]
def stops : List String := ["unblinded-before-freeze", "background-not-closed", "look-elsewhere-record-absent", "detector-calibration-failed", "outside-list-result-discarded"]
def protocol : Record := protocolRecord "sector-five-and-seven-blind-detection" upstream domainFields controls stops
set_option genInjectivity false in
structure Signature where
 sector : Nat
 chargeLabels : Nat
 mediators : Nat
 coupling : Rat

theorem Signature.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : Signature.mk x0 x1 x2 x3 = Signature.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Signature.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : Signature.mk x0 x1 x2 x3 = Signature.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact Signature.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl

def signature (p : NewSector) : Signature :=
 ⟨number p,number p,number p*number p-1,fraction (number p-1) p⟩
def signatureValue (s : Signature) : Value := .object [
 ("sector",.integer (.ofNat s.sector)),("charge_labels",.integer (.ofNat s.chargeLabels)),
 ("mediators",.integer (.ofNat s.mediators)),("coupling",.object [
 ("numerator",.integer s.coupling.num),("denominator",.integer (.ofNat s.coupling.den))])]
def signatures : List Signature := [NewSector.penta,.hepta].map signature
def record : Value := match asValue protocol with
 | .object fs => .object (fs ++ [("sealed_signatures",.array (signatures.map signatureValue))])
 | .text _ | .integer _ | .boolean _ | .array _ | .null => .null
def fiveCheck : Bool := Text.equal (render (signatureValue (signature .penta)))
 (render (signatureValue ⟨5,5,24,⟨4,5,by decide,by decide⟩⟩))
def sevenCheck : Bool := Text.equal (render (signatureValue (signature .hepta)))
 (render (signatureValue ⟨7,7,48,⟨6,7,by decide,by decide⟩⟩))
def blindCheck : Bool := protocol.stopConditions.any (Text.equal "unblinded-before-freeze")
theorem pentaSignature : signature .penta = ⟨5,5,24,⟨4,5,by decide,by decide⟩⟩ := rfl
theorem heptaSignature : signature .hepta = ⟨7,7,48,⟨6,7,by decide,by decide⟩⟩ := rfl
theorem priorPhenotype (p : NewSector) : (phenotype p).map (fun row =>
 (row.sector,row.colours,row.mediators,row.coupling)) = .ok
 ((signature p).sector,(signature p).chargeLabels,(signature p).mediators,(signature p).coupling) := by
 cases p <;> rfl
theorem fivePassed : fiveCheck = true := rfl
theorem sevenPassed : sevenCheck = true := rfl
theorem blindStopPassed : blindCheck = true := rfl
theorem signatureCount : signatures.length = 2 := rfl
theorem requiredFieldsCount : protocol.requiredFields.length = 18 := rfl
theorem controlsCount : protocol.controls.length = 6 := rfl
theorem stopsCount : protocol.stopConditions.length = 5 := rfl
theorem upstreamCount : protocol.upstreamReceiptSlots.length = 4 := rfl
theorem noOutcomeSelection : protocol.lawSelectionByOutcome = false := rfl
end SFT.EngineeringTranslation.SectorDetectionProtocol
