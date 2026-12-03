import SFT.Physics.CategoryCleanParticleCensus
import Lean
open Lean SFT.Physics.CategoryCleanParticleCensus
def main : IO Unit := do
 let c := categoryCleanParticleCensus
 IO.println (Json.compress (toJson [Json.mkObj [
  ("sector_carriers",toJson (c.sectorCarriers.map (fun (p,n)=>[p,n]))),
  ("gauge_carriers",toJson c.gaugeCarriers),
  ("predicted_new_gauge_carriers",toJson c.predictedNewGaugeCarriers),
  ("nonsector_bosons",toJson c.nonsectorBosons),
  ("known_fermion_kinds",toJson c.knownFermionKinds),
  ("known_fermion_kind_count",toJson c.knownFermionKindCount),
  ("smithion_kind_count",toJson c.smithionKindCount),
  ("category_clean_total",toJson c.categoryCleanTotal)]]))
