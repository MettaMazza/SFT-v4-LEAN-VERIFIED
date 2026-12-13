import SFT.Consciousness.IdentityContinuityValidation
import SFT.Physics.HistoricalFormalSources
open SFT.Host.Canonical SFT.Consciousness
open SFT.Physics.HistoricalFormalSources (decode)

private def getResult {α : Type} (r : Except String α) : IO α := do
 match r with
 | .ok x => return x
 | .error e => throw (IO.userError e)

def main (args : List String) : IO Unit := do
 let dir::seal::host::impl::pre::audit::target::paths := args | throw (IO.userError "missing inputs")
 let load := fun p : String => IO.FS.readBinFile (System.FilePath.mk dir / p)
 let record := fun p => do getResult (decode (← load p))
 let files : List Source.Snapshot ← paths.mapM fun path => do
  return ⟨path,← load path⟩
 let tree := files.map (fun f => (f.path,f.bytes))
 let snap ← getResult (SFT.Physics.HostilePackage.snapshotFromFiles "review" (some tree) (some []))
 let s ← record pre
 let a ← record audit
 let t ← record target
 let check := IdentityContinuityValidation.validate dir s a t files seal host impl snap
 IO.println (render (← getResult (check snap)))
 let changed ← getResult (SFT.Physics.HostilePackage.snapshotFromFiles "review" (some []) (some []))
 if let .ok _ := check changed then throw (IO.userError "changed tree accepted")
