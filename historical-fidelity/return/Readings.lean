import SFT.Physics.RestoredComparisons
open SFT.Physics SFT.Host.Canonical RestoredComparisons
def put (v : Value) (key : String) (a : Value) : Value :=
 match v with
 | .object fs => .object (fs.map fun (k,x) => (k,if k==key then a else x))
 | _ => v
def get := PostNewtonianRecords.getDefault
def change (name : String) (v : Value) : Value :=
 if render (get v "sample") != render (.text name) then v
 else if name == "La02" then put (put v "gamma_center" (.integer 100)) "delta_center" (.integer 300)
 else put v "gamma_center" (.integer 140)
def main (args : List String) : IO Unit := do
 let [reference,candidate] := args | throw (IO.userError "supply pinned and candidate records")
 let a := (← IO.FS.lines reference).toList
 let b := (← IO.FS.lines candidate).toList
 unless a.length == 347 && identical a b do throw (IO.userError "census changed")
 for i in [:a.length] do
   if identical a (a.eraseIdx i) || identical a (a.set i "replacement") ||
      identical a (a.set i a[(i+1)%a.length]!) then throw (IO.userError "mutation accepted")
 IO.println "347 records matched. All 1041 deletion, replacement and duplication controls rejected."
 IO.println s!"CODATA (overlap, containment), original then terminal {← IO.ofExcept (proton (← IO.ofExcept codata))}"
 IO.println s!"Direct, compatible, all inputs {← IO.ofExcept (weakReadings ElectroweakMeasuredAnalysis.registeredTarget)}"
 let t := CriticalObservationMeasurement.originalTarget
 let .array rows := get t "manganite_rows" | throw (IO.userError "missing samples")
 for n in ["archived","La02","La00"] do
   let v ← IO.ofExcept (materials (put t "manganite_rows" (.array (rows.map (change n)))))
   let sample := get v (if n=="La00" then "La00" else "La02")
   unless render (get sample "gamma") == (if n=="La02" then "true" else "false") do throw (IO.userError "gamma control")
   IO.println s!"Materials {n} {render v}"
 let r ← IO.ofExcept (MatterAuthoritativeRecords.sourceRowsFromRecord MatterAuthoritativeWitnesses.registeredRecord "PDG-2025-NEUTRINO-MIXING")
 for status in ["not observed","observed"] do
   let (reported,_,positive,below) ← IO.ofExcept (neutrino (put r "zero_nu_observation_status" (.text status)))
   unless reported == status && positive && below do throw (IO.userError "status control")
   IO.println s!"Status {reported}, positive lower bound {positive}, upper bound below archived limit {below}"
