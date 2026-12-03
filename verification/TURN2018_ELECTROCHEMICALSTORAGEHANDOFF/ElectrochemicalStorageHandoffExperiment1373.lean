import SFT.Chemistry.ElectrochemicalStorageHandoffExperiment
open SFT.Host.Canonical SFT.Chemistry.ElectrochemicalStorageHandoffExperiment
def main : IO Unit := do
 IO.ofExcept validateSpec
 IO.println (render (.object [("program",predictionDocument),("registration",registration)]))
