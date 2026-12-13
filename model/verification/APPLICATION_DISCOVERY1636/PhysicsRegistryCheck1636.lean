import SFT.Applications.Discovery.PhysicsRegistry
open SFT.Applications.Discovery
open SFT.Applications.Discovery.Display
open SFT.Host.Text

def main : IO Unit := do
 let claims ← PhysicsRegistry.physicsClaims
 let result ← CorpusRunner.verifyEntireCorpus FoundationRegistry.pureClaims FoundationRegistry.emergenceClaims claims
 if result.passed != 353 || result.failed != 0 || result.skipped != 3 || result.claims.length != 356 then throw (IO.userError "unexpected combined source registry result")
 line "PASS original334physicscallbacks with19A/Bcallbacks and3definition-only records"
 let ctx := Dictionary.context claims
 let graph := Dictionary.dictionary ctx
 IO.FS.writeFile "work/dictionary1636.tsv" (append (intercalate "\n" (graph.map (fun (id,refs) => intercalate "\t" (id::refs)))) "\n")
 let registryText := intercalate "\n" (claims.map (fun c => intercalate "\t" [c.id,c.kind,c.statement,c.proof]))
 IO.FS.writeFile "work/physics_registry1636.tsv" (append registryText "\n")
