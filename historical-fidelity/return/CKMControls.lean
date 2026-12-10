import SFT.Physics.HistoricalCKM

open SFT.Physics SFT.Host.Canonical RunningConvergenceMeasurement QuarkComparison

-- Change one field after extraction. Never replace either sealed record.
def replaceField (row : Value) (key : String) (value : Value) : Except String Value := do
 let _ ← field row key
 match row with
 | .object entries => pure (.object (entries.map fun (k,v) => (k,if k==key then value else v)))
 | _ => throw "expected object"

def moveCentre (rows : Value) (centre : String) : Except String Value := do
 let row ← field rows "sin_theta23"
 replaceField rows "sin_theta23" (← replaceField row "value" (.text centre))

def outcome : Except String String → String
 | .ok _ => "accepted"
 | .error e => "rejected " ++ e

def runControl (name : String) (a b quark : Value) : IO Unit := do
 let old ← IO.ofExcept ckmPredictionIntervals
 let new ← IO.ofExcept TerminalCKMComparison.predictionIntervals
 let oldRow ← IO.ofExcept (field a "sin_theta23")
 let newRow ← IO.ofExcept (field b "sin_theta23")
 let t ← IO.ofExcept (TerminalCKMMeasurement.threeSigmaSquared oldRow)
 let u ← IO.ofExcept (TerminalCKMMeasurement.threeSigmaSquared newRow)
 unless t == u do throw (IO.userError "unequal control targets")
 let first := outcome (QuarkComparisonMeasurement.quarkClassificationRows quark a)
 let second := outcome (TerminalCKMMeasurement.classificationRows b)
 IO.println s!"{name} earlier {overlaps old.s23Squared t} {first}"
 IO.println s!"{name} successor {overlaps new.s23Squared u} {second}"

def main : IO Unit := do
 let get := MatterAuthoritativeRecords.sourceRowsFromRecord MatterAuthoritativeWitnesses.registeredRecord
 let q ← IO.ofExcept (get "PDG-2025-QUARK-MASSES")
 let a ← IO.ofExcept (get "PDG-2025-CKM-MATRIX")
 let b ← IO.ofExcept (TerminalMatterRecords.sourceRowsFromRecord TerminalMatterRecords.registeredRecord "PDG-2025-CKM-MATRIX")
 runControl "registered" a b q
 for centre in ["0.04050","0.06000"] do
  runControl centre (← IO.ofExcept (moveCentre a centre)) (← IO.ofExcept (moveCentre b centre)) q
