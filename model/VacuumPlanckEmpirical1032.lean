import SFT.Host.Utf8Read
import SFT.Physics.VacuumPlanckValidation
import Lean
import SFT.Host.EntryIO
import SFT.Host.ListIteration
local instance : Append String := ⟨SFT.Host.Utf8Append.append⟩
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
open SFT.Physics SFT.Host.Canonical
def convert : Nat → SFT.Host.EntryIO.Json → Except String Value
 | 0,_ => .error "JSON nesting exceeds input byte count"
 | n+1,j => match j with
   | .null => .ok .null
   | .bool b => .ok (.boolean b)
   | .num _ => do pure (.integer (← j.getInt?))
   | .str s => .ok (.text s)
   | .arr xs => do pure (.array (← xs.mapM (convert n)))
   | .obj fs => do pure (.object (← fs.mapM (fun (k,v) => do pure (k,← convert n v))))

def main (args : List String) : IO Unit := do
 let root := (args.drop 0).head!
 let derivationSeal := (args.drop 1).head!
 let host := (args.drop 2).head!
 let implementation := (args.drop 3).head!
 let before : HostilePackage.Snapshot := ⟨"registered-protected-root",[],"unchanged"⟩
 let files ← (VacuumPlanckRecords.sourceHashes.map Prod.fst).mapM fun name => do
  pure (name,← IO.FS.readBinFile (System.FilePath.mk (root ++ "/" ++ name)))
 let body ← SFT.Host.Utf8Read.readFile (root ++ "/" ++ VacuumPlanckRecords.sourcePath)
 let payload ← IO.ofExcept (do convert (body.utf8ByteSize+1) (← SFT.Host.EntryIO.Json.parse body))
 let result ← IO.ofExcept (VacuumPlanckValidation.validate files payload VacuumPlanckValidation.claimId derivationSeal host implementation before before)
 SFT.Host.EntryIO.println (render result.value)
