import SFT.Applications.Discovery.PhysicsRegistry
open SFT.Applications.Discovery
open SFT.Applications.Discovery.Display
open SFT.Host.Text

def main : IO Unit := do
 let result ← CorpusRunner.verifyEntireCorpus FoundationRegistry.pureClaims FoundationRegistry.emergenceClaims PhysicsRegistry.physicsClaims
 if result.passed != 43 || result.failed != 0 || result.skipped != 3 || result.claims.length != 46 then throw (IO.userError "unexpected combined source registry result")
 line "PASS original24physicscallbacks with19A/Bcallbacks and3definition-only records"
 let registryText := intercalate "\n" (PhysicsRegistry.physicsClaims.map (fun c => intercalate "\t" [c.id,c.kind,c.statement,c.proof]))
 IO.FS.writeFile "work/physics_registry1609.tsv" (append registryText "\n")
