import SFT.Applications.Discovery.MaxCLI
def main (args : List String) : IO Unit := do
 let root := (← IO.getEnv "SFT_DISCOVERY_SOURCE").getD "reference/applications/discovery-SFT-v2"
 let reports := (← IO.getEnv "SFT_DISCOVERY_REPORTS").getD "applications/discovery/reports"
 SFT.Applications.Discovery.MaxCLI.run root reports args
