import SFT.Physics.ScatteringPrediction
import SFT.Physics.ScatteringMeasurement
namespace SFT.Physics.RutherfordComptonExperiment
open SFT.Host SFT.Host.Canonical ScatteringPrediction NuclearBindingMeasuredRows RunningConvergenceMeasurement
open SFT.Foundation.AdmissionControls (admissionIdentity)
set_option maxRecDepth 100000
def targetIds : List String := ["IAEA-RUTHERFORD-COMPTON-COMPLETE-REGISTERED-RECORD", "NIST-CODATA-SCATTERING-CARRIER-VECTOR"]
def frozenRelation : String := "Paired exact overlap legs force inverse-transfer-part-squared Coulomb differential support; closed photon-electron transfer forces two-transfer-part wavelength increase, exact recoil-energy loss and right-angle/backscatter high-energy ceilings of One and half-One rest support."
def falsification : String := "Reject if the complete IAEA record does not retain inverse-square Coulomb force, the inverse-fourth-power half-angle Rutherford relation, nonempty large-angle Geiger-Marsden support, closed Compton energy-momentum transfer or the wavelength-shift relation; if exact h/(m_e*c) does not overlap the NIST Compton-wavelength interval; if the right-angle and backscatter energy ceilings disagree with the NIST electron rest-energy vector and IAEA limits; if any registered row, uncertainty, scope condition or adverse control is omitted; or if target content enters before seal."
def registrationRecord : Except String Value := do
 let document ← predictionProgramDocument
 pure (.object [("schema",.text "sft-v3-scattering-rutherford-compton-experiment/1"),("claim_id",.text "SFT-PHYS-SCATTERING-RUTHERFORD-COMPTON-TERMINAL-006"),("experiment_id",.text "SFT-EXP-PHYS-SCATTERING-RUTHERFORD-COMPTON-TERMINAL-006"),("registered_by",.text "Maria Smith"),("evidence_mode",.text "observational_derivation"),("protocol",.text "observational-data-informed_target-inaccessible_sealed-prediction"),("frozen_relation",.text "Paired exact overlap legs force inverse-transfer-part-squared Coulomb differential support; closed photon-electron transfer forces two-transfer-part wavelength increase, exact recoil-energy loss and right-angle/backscatter high-energy ceilings of One and half-One rest support."),("prediction_program",document),("withheld_target_ids",.array [.text "IAEA-RUTHERFORD-COMPTON-COMPLETE-REGISTERED-RECORD",.text "NIST-CODATA-SCATTERING-CARRIER-VECTOR"]),("source_id",.text "IAEA-NIST-RUTHERFORD-COMPTON-2026"),("source_ids",.array [.text "IAEA-STI-PUB-1196-RADIATION-PHYSICS",.text "NIST-CODATA-2022"]),("source_record_path",.text "experiments/external_sources/physics/snapshots/scattering-rutherford-compton-source-record.json"),("source_record_hash",.text "sha256:048ec96abfbd4835adf37e46f9f172a6310443aff1b3f3701bf3fe50bc402ef1"),("source_hashes",.object [("experiments/external_sources/physics/snapshots/scattering-rutherford-compton-source-record.json",.text "sha256:048ec96abfbd4835adf37e46f9f172a6310443aff1b3f3701bf3fe50bc402ef1"),("experiments/external_sources/physics/snapshots/iaea-rutherford-compton-handbook.pdf",.text "sha256:da4e3b5af19ed9506a812fea6704ff15cf55991902684a17759dbc7cbba05da0"),("experiments/external_sources/physics/snapshots/nist-codata-2022-allascii.txt",.text "sha256:77fb90e66c40db3e6eb16630bc9c88e4c7c8beddbe5e71be406f2f26e3f67e67")]),("row_retention_policy",.text "every registered IAEA Rutherford historical, force, scale, angular, Compton relation, conservation, assumption and scope row; all seven named NIST CODATA carrier rows with every reported uncertainty"),("target_access_policy",.text "capability-closed prediction; release only after matching seal"),("comparison_protocol",.text "exact rational angular/shift vectors, exact h/(m_e*c) interval propagation, exact rest-energy ceiling transport, source/page identity and deliberately false angular, omitted-row and changed-source controls"),("falsification_condition",.text "Reject if the complete IAEA record does not retain inverse-square Coulomb force, the inverse-fourth-power half-angle Rutherford relation, nonempty large-angle Geiger-Marsden support, closed Compton energy-momentum transfer or the wavelength-shift relation; if exact h/(m_e*c) does not overlap the NIST Compton-wavelength interval; if the right-angle and backscatter energy ceilings disagree with the NIST electron rest-energy vector and IAEA limits; if any registered row, uncertainty, scope condition or adverse control is omitted; or if target content enters before seal.")])
set_option genInjectivity false in
structure ReleasedTargets where
 iaea : Value
 codataRows : List String
 sourceRecord : Value

theorem ReleasedTargets.mk.inj {x0 x1 x2 y0 y1 y2} (h : ReleasedTargets.mk x0 x1 x2 = ReleasedTargets.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem ReleasedTargets.mk.inj_iff {x0 x1 x2 y0 y1 y2} : ReleasedTargets.mk x0 x1 x2 = ReleasedTargets.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact ReleasedTargets.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

def releasedTargets (files : List (String × ByteArray)) (payload : Value) : Except String ReleasedTargets := do
 let record ← ScatteringMeasurement.authoritativeRecord files payload
 pure ⟨← field (← field record "measurement_scope") "iaea_handbook",← ScatteringMeasurement.codataRows files,record⟩
def targetValues (t : ReleasedTargets) : List (String × Value) := [("IAEA-RUTHERFORD-COMPTON-COMPLETE-REGISTERED-RECORD",t.iaea),("NIST-CODATA-SCATTERING-CARRIER-VECTOR",.array (t.codataRows.map Value.text))]
def envelope (derivationSeal : String) (inputs : List (String × CapabilityValues.Value)) (registrationHash : String) : Value := .object [
 ("experiment_id",.text experimentId),("registered_inputs",.object (inputs.map (fun (key,value) => (key,.text (admissionIdentity (CapabilityValues.canonical value)))))),
 ("withheld_target_ids",.array (targetIds.map Value.text)),("frozen_relation_hash",.text (admissionIdentity (.array [.text derivationSeal,.text frozenRelation]))),("experiment_registration_hash",.text registrationHash)]
theorem completeTargetCount : targetIds.length = 2 := rfl
end SFT.Physics.RutherfordComptonExperiment
