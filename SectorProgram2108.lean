import SFT.Physics.SmithionSearchSignatures
import Lean
open Lean SFT.Physics.SmithionSearchSignatures
def ratJson (q : Rat) : Json := toJson [toJson q.num,toJson q.den]
def main : IO Unit := do
 let xs ← IO.ofExcept smithionSearchSignatures
 let pairs := xs.map fun (p,s)=>(toString p,Json.mkObj [
  ("electromagnetic_charge_record",toJson s.electromagneticChargeRecord),
  ("cross_fibre_nuclear_recoil_carrier",toJson s.crossFibreNuclearRecoilCarrier),
  ("gravitational_response",ratJson s.gravitationalResponse),
  ("confining_jet_carriers",toJson s.confiningJetCarriers),
  ("neutral_bound_constituents",toJson s.neutralBoundConstituents),
  ("missing_carrier_record",toJson s.missingCarrierRecord),
  ("sector_coupling",ratJson s.sectorCoupling)])
 IO.println (Json.compress (toJson [Json.mkObj pairs]))
