import SFT.Applications.Discovery.MaxCLI
open SFT.Applications.Discovery
open SFT.Host.Text
def main : IO Unit := do
 let actualOrbit ← IO.FS.readFile "work/max_full_reports1638/orbit_census.csv"
 let actualRunning ← IO.FS.readFile "work/max_full_reports1638/running_curves.csv"
 if !equal actualOrbit (MaxArtifacts.orbitCSV 120) then throw (IO.userError "orbitCSV mismatch")
 if !equal actualRunning (MaxArtifacts.runningCSV 56) then throw (IO.userError "runningCSV mismatch")
 Display.line "PASS both full-range CSVs match original native source operations"
