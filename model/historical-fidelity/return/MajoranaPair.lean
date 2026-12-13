import SFT.Physics.HistoricalMajorana
open SFT.Physics SFT.Host.Canonical RunningConvergenceMeasurement
open HistoricalMajorana LeptonIntervals

def updateText (v : Value) (k value : String) : Value :=
 match v with
 | .object fields => .object (fields.map fun (n,x) => (n,if n == k then .text value else x))
 | _ => v

def showBins (label : String) (v : Band × Band) : IO Unit := do
 let (l,u) ← IO.ofExcept (bins v)
 IO.println s!"{label} {l} {u}"

def main : IO Unit := do
 let rows ← IO.ofExcept (MatterAuthoritativeRecords.sourceRowsFromRecord
   MatterAuthoritativeWitnesses.registeredRecord "PDG-2025-NEUTRINO-MIXING")
 let get := fun k => field rows k >>= fun v => decimalField v "value"
 let s ← IO.ofExcept (get "solar_delta_mass_squared_eV2")
 let d ← IO.ofExcept (get "atmospheric_delta_mass_squared_eV2")
 unless decide (s = newSolar) && decide (d = table32) do throw (IO.userError "table inputs")
 let a ← IO.ofExcept (get "normal_ordering_sin2_theta12")
 let b ← IO.ofExcept (get "normal_ordering_sin2_theta13")
 let weights := (multiply (subtract one a) (subtract one b),multiply a (subtract one b),b)
 for solar in [false,true] do
  for light in [false,true] do
   for splitting in [false,true] do
    for mixing in [false,true] do
     let bits := String.join ([solar,light,splitting,mixing].map fun x => if x then "1" else "0")
     showBins bits (← IO.ofExcept (route solar light splitting mixing))
 showBins "table" (← IO.ofExcept (endpoints (zero,s,add s d) weights))
 showBins "wrong-index-control" (← IO.ofExcept (endpoints (zero,s,d) weights))
 let lower := "zero_nu_effective_mass_upper_eV_90pct_lower_nme"
 let upper := "zero_nu_effective_mass_upper_eV_90pct_upper_nme"
 let status := "zero_nu_observation_status"
 let readText := fun k => IO.ofExcept (field rows k >>= text)
 let archivedLow ← readText lower
 let archivedHigh ← readText upper
 let originalStatus ← readText status
 unless originalStatus == "not observed" do throw (IO.userError "archived status")
 let early ← IO.ofExcept (route false false false false)
 let late ← IO.ofExcept (route true true true true)
 for state in [originalStatus,"observed"] do
  for pair in [(archivedLow,archivedHigh),(archivedLow,"0.060"),("0.004","0.060"),
               ("0.001","0.004"),("0.0005","0.0007"),(archivedLow,"0.001")] do
   let changed := updateText (updateText (updateText rows status state) lower pair.1) upper pair.2
   let l ← IO.ofExcept (decimalField changed lower)
   let u ← IO.ofExcept (decimalField changed upper)
   let gate ← match MajoranaComparisonMeasurement.majoranaClassificationRows changed with
    | .ok label => if label == MajoranaComparisonMeasurement.majoranaLabel then pure "retained"
                   else throw (IO.userError "unexpected label")
    | .error reason => pure reason
   IO.println (String.intercalate "|" [state,pair.1,pair.2,toString (!u.blt l),
     reach early l,reach early u,reach late l,reach late u,gate])
