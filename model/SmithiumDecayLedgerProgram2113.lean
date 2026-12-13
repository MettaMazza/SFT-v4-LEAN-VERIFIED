import SFT.Chemistry.SmithiumDecayLedger
import SFT.Host.Canonical
import SFT.Host.EntryIO
import SFT.Host.ListIteration
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
open SFT.Chemistry.SmithiumDecayLedger SFT.Host.Canonical

def coordinate (c : Coordinate) : Value := .array [.integer (.ofNat c.proton),.integer (.ofNat c.neutron),.integer (.ofNat c.mass)]
def main : IO Unit := do
 let r := decayChannelLedger
 SFT.Host.EntryIO.println (render (.object [
  ("gamma",.object [("daughter",coordinate r.gamma),("emitted",.text r.gammaEmitted)]),
  ("alpha",.object [("daughter",coordinate r.alphaDaughter),("emitted",coordinate r.alphaEmitted)]),
  ("beta-minus",.object [("daughter",coordinate r.betaMinus),("conversion",.text r.betaMinusConversion)]),
  ("beta-plus-or-electron-capture",.object [("daughter",coordinate r.betaPlusOrCapture),("conversion",.text r.betaPlusConversion)]),
  ("labelled-fission-partitions",.array (r.labelledFissionPartitions.map fun p => .array [
   .integer (.ofNat p.1),.integer (.ofNat p.2.1),.integer (.ofNat p.2.2.1),.integer (.ofNat p.2.2.2)]))]))
