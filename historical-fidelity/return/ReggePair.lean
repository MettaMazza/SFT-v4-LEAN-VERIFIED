import SFT.Physics.HadronReggeMeasurement
import SFT.Physics.ReggeMeasuredInputProofs
import SFT.Physics.HistoricalReggeWindows

open SFT.Physics SFT.Host.Canonical RunningConvergenceMeasurement
open ReggeMeasuredValidation (replaceField)

-- The original source dictionaries are ordered. Do not rebuild them via
-- Lean.Json objects, whose sorted keys would reorder the spin sequence.
def editItem (target : Value) (key fieldName : String) (value : Value) : Except String Value := do
 let sources ← field target "sources"
 let item ← field sources key
 let row ← field item "reported_record"
 let changed := replaceField item "reported_record" (replaceField row fieldName value)
 return replaceField target "sources" (replaceField sources key changed)

def changeCentres (target : Value) : Except String Value := do
 let sources ← field target "sources"
 let item ← field sources "pdg_2025_meson_summary"
 let rows ← array (← field item "reported_record")
 let changed := rows.zipWith (fun row mass => replaceField row "mass_MeV" (.text mass))
   ["1000","1414.21","1732.05","2000"]
 let updated := replaceField item "reported_record" (.array changed)
 let record := replaceField target "sources" (replaceField sources "pdg_2025_meson_summary" updated)
 editItem record "pdg_2025_rho5_listing" "mass_MeV" (.text "2236.07")

def resultValue : Except String Value → Value
 | .ok value => .object [("ok",value)]
 | .error message => .object [("error",.text message)]

def scenarios : Except String Value := do
 let old := HadronReggeRecords.registeredRecord
 let newRecord := ReggeMeasuredInputProofs.originalTarget
 let moved ← changeCentres old
 let oldSuffix ← editItem old "pdg_2025_rho5_listing" "table_status" (.text "OMITTED FROM SUMMARY TABLE; single ALDE 95 mass and width record")
 let sources ← field newRecord "sources"
 let reversed ← match sources with
  | .object fs => pure (replaceField newRecord "sources" (.object fs.reverse))
  | _ => throw "expected source object"
 let custody ← field newRecord "custody"
 let changed : List (String × Value) := [
  ("original",newRecord),
  ("displaced",← ReggeMeasuredValidation.tamperedResonance newRecord),
  ("missing",← ReggeMeasuredValidation.missingResonance newRecord),
  ("reversed",reversed),
  ("short status",← editItem newRecord "pdg_2025_rho5_2350" "table_status" (.text "OMITTED FROM SUMMARY TABLE")),
  ("absent status",← editItem newRecord "pdg_2025_rho5_2350" "table_status" (.text "single ALDE 95 mass and width record")),
  ("upper width",← editItem newRecord "pdg_2025_a4_1970" "width_upper_uncertainty_MeV" (.text "18")),
  ("lower width",← editItem newRecord "pdg_2025_a4_1970" "width_lower_uncertainty_MeV" (.text "15")),
  ("empty support",← editItem newRecord "pdg_2025_a4_1970" "width_MeV" (.text "40")),
  ("parity",← editItem newRecord "pdg_2025_a4_1970" "JPC" (.text "4--")),
  ("fit disclosure",replaceField newRecord "custody" (replaceField custody "no_slope_intercept_or_residual_fit" (.boolean false))),
  ("width disclosure",replaceField newRecord "custody" (replaceField custody "no_uncertainty_or_width_widening" (.boolean false)))]
 let later := changed.map fun (name,t) => (name,resultValue (ReggeMeasuredMeasurement.exactReggeAnalysis t))
 let classify := fun t => resultValue ((HadronReggeMeasurement.classificationFromRecord t).map Value.text)
 return .object [("earlier",← HadronReggeMeasurement.measurementAnalysis old),
  ("classification",classify old),("status suffix",classify oldSuffix),
  ("changed centres",classify moved),("changed steps intersect",.boolean (← HadronReggeMeasurement.exactCommonStepExists moved)),
  ("same canonical rendering",.boolean (sameValue newRecord reversed)),("later",.object later)]

def main : IO Unit := do
 IO.println (render (← IO.ofExcept scenarios))
