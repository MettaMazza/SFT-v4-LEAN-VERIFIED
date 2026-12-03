import SFT.Physics.TeslaFamilyObservationDirect
import SFT.Physics.TeslaFamilyObservationBaseValidation
namespace SFT.Physics.TeslaFamilyObservationValidation
open SFT.Host SFT.Host.Canonical
open SFT.Chemistry.NuclideCarrierAnalysis (field array text bool nat fields)
def merge (base direct : Value) : Except String Value := do
 let tests ← field direct "checks" >>= fields
 let directPassed ← field direct "all_passed" >>= bool
 let supported ← field direct "unsupported_power_inference_rejected" >>= bool
 if !directPassed || !supported then throw "Tesla-family direct source reconstruction failed"
 let original ← fields base
 let measurements ← field base "measurements" >>= array
 let count ← field direct "observation_row_count" >>= nat
 let allRows ← field base "all_rows_preserved" >>= bool
 let basePassed ← field base "passed" >>= bool
 let baseHash ← field base "measurement_receipt_hash"
 let extra ← tests.mapM fun (name,value)=>do
  let passed ← bool value
  pure (.text (Text.intercalate "" ["direct source check ",name,": ",if passed then "True" else "False"]))
 let notes:=extra++[.text "all five source records and every limitation/adverse row retained",
  .text "source-free or unlimited power inference rejected as unsupported by the captured measurements"]
 let updated:=original.map fun (name,value)=>
  if Text.equal name "measurements" then (name,.array (measurements++notes))
  else if Text.equal name "all_rows_preserved" then (name,.boolean (allRows && count==5))
  else if Text.equal name "measurement_receipt_hash" then (name,.text (SFT.Foundation.AdmissionControls.admissionIdentity (.array [baseHash,direct])))
  else if Text.equal name "passed" then (name,.boolean (basePassed && directPassed && supported))
  else (name,value)
 pure (.object updated)
def validate (files : List SFT.Materials.MaterialSource.Snapshot) (record : Value)
 (raw : TeslaFamilyObservationDirect.SourceTexts) (recordBytes : ByteArray)
 (derivationSeal host implementation : String)
 (before after : HostilePackage.Snapshot) : Except String Value := do
 let direct ← TeslaFamilyObservationDirect.directSourceCertificate files record raw
 let directPassed ← field direct "all_passed" >>= bool
 let supported ← field direct "unsupported_power_inference_rejected" >>= bool
 if !directPassed || !supported then throw "Tesla-family direct source reconstruction failed"
 let base ← TeslaFamilyObservationBaseValidation.validate recordBytes derivationSeal host implementation before after
 merge base.value direct
theorem failedSourcePreventsMeasurement (files : List SFT.Materials.MaterialSource.Snapshot) (record : Value)
 (raw : TeslaFamilyObservationDirect.SourceTexts) (bytes : ByteArray) (derivationSeal host implementation message : String)
 (before after : HostilePackage.Snapshot)
 (failed : TeslaFamilyObservationDirect.directSourceCertificate files record raw=.error message) :
 validate files record raw bytes derivationSeal host implementation before after=.error message := by
 unfold validate
 rw [failed];rfl
end SFT.Physics.TeslaFamilyObservationValidation
