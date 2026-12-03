import SFT.Chemistry.OverpotentialPolarizationExperiment
open SFT.Host.Canonical SFT.Chemistry.OverpotentialPolarizationExperiment
def main : IO Unit := do
 IO.ofExcept validateSpec
 IO.println (render (.object [("program",predictionDocument),("registration",registration)]))
