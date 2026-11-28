import SFT.Applications.Discovery.USDECLI
def main (args : List String) : IO UInt32 := do
 let root := (← IO.getEnv "SFT_DISCOVERY_SOURCE").getD "reference/applications/discovery-SFT-v2"
 let output := (← IO.getEnv "SFT_USDE_OUTPUT").getD "applications/discovery/usde_reports"
 let supplied ← IO.getEnv "SFT_PARTICLE_DATA"
 let data := match supplied with
  | some "" => none
  | some path => some (System.FilePath.mk path)
  | none => some "reference/applications/particle-v0.26.2/src/particle/data"
 SFT.Applications.Discovery.USDECLI.run root output data args
