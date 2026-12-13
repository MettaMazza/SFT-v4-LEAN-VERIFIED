import SFT.Physics.SmithionSearchSignatures
import Lean
import SFT.Host.EntryIO
import SFT.Host.ListIteration
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
open Lean SFT.Physics.SmithionSearchSignatures
def ratJson (q : Rat) : SFT.Host.EntryIO.Json := SFT.Host.EntryIO.toJson [SFT.Host.EntryIO.toJson q.num,SFT.Host.EntryIO.toJson q.den]
def main : IO Unit := do
 let xs ← IO.ofExcept smithionSearchSignatures
 let pairs := xs.map fun (p,s)=>(toString p,SFT.Host.EntryIO.Json.mkObj [
  ("electromagnetic_charge_record",SFT.Host.EntryIO.toJson s.electromagneticChargeRecord),
  ("cross_fibre_nuclear_recoil_carrier",SFT.Host.EntryIO.toJson s.crossFibreNuclearRecoilCarrier),
  ("gravitational_response",ratJson s.gravitationalResponse),
  ("confining_jet_carriers",SFT.Host.EntryIO.toJson s.confiningJetCarriers),
  ("neutral_bound_constituents",SFT.Host.EntryIO.toJson s.neutralBoundConstituents),
  ("missing_carrier_record",SFT.Host.EntryIO.toJson s.missingCarrierRecord),
  ("sector_coupling",ratJson s.sectorCoupling)])
 SFT.Host.EntryIO.println (SFT.Host.EntryIO.Json.compress (SFT.Host.EntryIO.toJson [SFT.Host.EntryIO.Json.mkObj pairs]))
