import SFT.Chemistry.SmithiumIonLadder
import SFT.Host.Canonical
import SFT.Host.EntryIO
import SFT.Host.ListIteration
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
open SFT.Chemistry.SmithiumIonLadder SFT.Host.Canonical

def orbitalValue (o : Orbital) : Value := .array [.integer (.ofNat o.principal),.text o.label,.integer (.ofNat o.occupation)]
def rowValue (r : Row) : Value := .object [
 ("positive_oxidation_count",.integer (.ofNat r.positiveOxidationCount)),
 ("electron_count",.integer (.ofNat r.electronCount)),
 ("removed",.array [orbitalValue r.removedS,match r.removedG with | none => .array [] | some g => orbitalValue g]),
 ("active_configuration",.array (r.activeConfiguration.map orbitalValue)),
 ("closed_core",.boolean r.closedCore)]
def main : IO Unit := SFT.Host.EntryIO.println (render (.array (ionLadder.map rowValue)))
