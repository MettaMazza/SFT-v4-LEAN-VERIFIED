import SFT.Chemistry.ElectrodeReactionRateExperiment
open SFT.Host.Canonical SFT.Chemistry.ElectrodeReactionRateExperiment
def main : IO Unit := do
 IO.ofExcept validateSpec
 IO.println (render (.object [("program",predictionDocument),("registration",registration)]))
