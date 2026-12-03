import SFT.Chemistry.DoubleLayerOrganizationExperiment
open SFT.Host.Canonical SFT.Chemistry.DoubleLayerOrganizationExperiment
def main : IO Unit := do
 IO.ofExcept validateSpec
 IO.println (render (.object [("program",predictionDocument),("registration",registration)]))
