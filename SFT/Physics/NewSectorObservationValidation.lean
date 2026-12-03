import SFT.Physics.NewSectorObservationDirect
import SFT.Physics.NewSectorObservationBaseValidation
namespace SFT.Physics.NewSectorObservationValidation
open SFT.Host SFT.Host.Canonical
open SFT.Chemistry.NuclideCarrierAnalysis (field array text bool nat fields)
def merge (base direct : Value) : Except String Value := do
 let tests ← field direct "checks" >>= fields
 let directPassed ← field direct "all_passed" >>= bool
 let supported ← field direct "standing_predictions_retained" >>= bool
 let channel ← field direct "nonobservation_not_retirement" >>= bool
 if !directPassed || !supported || !channel then throw "new-sector direct source reconstruction failed"
 let original ← fields base
 let measurements ← field base "measurements" >>= array
 let count ← field direct "source_count" >>= nat
 let allRows ← field base "all_rows_preserved" >>= bool
 let basePassed ← field base "passed" >>= bool
 let baseHash ← field base "measurement_receipt_hash"
 let extra ← tests.mapM fun (name,value)=>do
  let passed ← bool value
  pure (.text (Text.intercalate "" ["direct source check ",name,": ",if passed then "True" else "False"]))
 let notes:=extra++[.text "all standing predictions retained without fabricated measurement or retirement"]
 let updated:=original.map fun (name,value)=>
  if Text.equal name "measurements" then (name,.array (measurements++notes))
  else if Text.equal name "all_rows_preserved" then (name,.boolean (allRows && count==5))
  else if Text.equal name "measurement_receipt_hash" then (name,.text (SFT.Foundation.AdmissionControls.admissionIdentity (.array [baseHash,direct])))
  else if Text.equal name "passed" then (name,.boolean (basePassed && directPassed && supported && channel))
  else (name,value)
 pure (.object updated)
def validate (files : List SFT.Materials.MaterialSource.Snapshot) (record force dark : Value)
 (raw : NewSectorObservationDirect.SourceTexts) (recordBytes : ByteArray)
 (derivationSeal host implementation : String)
 (before after : HostilePackage.Snapshot) : Except String Value := do
 let direct ← NewSectorObservationDirect.directSourceCertificate files record force dark raw
 let directPassed ← field direct "all_passed" >>= bool
 let supported ← field direct "standing_predictions_retained" >>= bool
 let channel ← field direct "nonobservation_not_retirement" >>= bool
 if !directPassed || !supported || !channel then throw "new-sector direct source reconstruction failed"
 let base ← NewSectorObservationBaseValidation.validate recordBytes derivationSeal host implementation before after
 merge base.value direct
theorem failedSourcePreventsMeasurement (files : List SFT.Materials.MaterialSource.Snapshot) (record force dark : Value)
 (raw : NewSectorObservationDirect.SourceTexts) (bytes : ByteArray) (derivationSeal host implementation message : String)
 (before after : HostilePackage.Snapshot)
 (failed : NewSectorObservationDirect.directSourceCertificate files record force dark raw=.error message) :
 validate files record force dark raw bytes derivationSeal host implementation before after=.error message := by
 unfold validate
 rw [failed];rfl
end SFT.Physics.NewSectorObservationValidation
