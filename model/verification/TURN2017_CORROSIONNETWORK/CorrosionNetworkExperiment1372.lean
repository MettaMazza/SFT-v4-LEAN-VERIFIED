import SFT.Chemistry.CorrosionNetworkExperiment
open SFT.Host.Canonical SFT.Chemistry.CorrosionNetworkExperiment
def main : IO Unit := do
 IO.ofExcept validateSpec
 IO.println (render (.object [("program",predictionDocument),("registration",registration)]))
