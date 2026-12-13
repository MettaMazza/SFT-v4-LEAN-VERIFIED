import SFT.Chemistry.SmithiumLifetimeBoundary
import SFT.Host.Canonical
import SFT.Host.EntryIO
import SFT.Host.ListIteration
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
open SFT.Chemistry.SmithiumLifetimeBoundary SFT.Host.Canonical

def main : IO Unit := do
 let r := lifetimeIdentifiabilityRecord
 SFT.Host.EntryIO.println (render (.object [
  ("double_closure",.array [.integer (.ofNat r.doubleClosure.1),.integer (.ofNat r.doubleClosure.2)]),
  ("decay_classes",.array (r.decayClasses.map Value.text)),
  ("required_for_numeric_lifetime",.array (r.requiredForNumericLifetime.map Value.text)),
  ("numeric_lifetime",.text r.numericLifetime),
  ("closed_boundary",.boolean r.closedBoundary)]))
