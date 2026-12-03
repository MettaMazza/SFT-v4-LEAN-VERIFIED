import SFT.Chemistry.SmithiumIonLadder
import SFT.Host.Canonical
open SFT.Chemistry.SmithiumIonLadder SFT.Host.Canonical

def orbitalValue (o : Orbital) : Value := .array [.integer (.ofNat o.principal),.text o.label,.integer (.ofNat o.occupation)]
def rowValue (r : Row) : Value := .object [
 ("positive_oxidation_count",.integer (.ofNat r.positiveOxidationCount)),
 ("electron_count",.integer (.ofNat r.electronCount)),
 ("removed",.array [orbitalValue r.removedS,match r.removedG with | none => .array [] | some g => orbitalValue g]),
 ("active_configuration",.array (r.activeConfiguration.map orbitalValue)),
 ("closed_core",.boolean r.closedCore)]
def main : IO Unit := IO.println (render (.array (ionLadder.map rowValue)))
