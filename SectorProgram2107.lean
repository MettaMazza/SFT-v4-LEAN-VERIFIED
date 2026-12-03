import SFT.Physics.NoExtraSectorBoundary
import Lean
open Lean SFT.Physics.CategoryCleanParticleCensus
def main : IO Unit := do
 let b := SFT.Physics.NoExtraSectorBoundary.noExtraBoundary
 let c := b.census
 IO.println (Json.compress (toJson [Json.mkObj [
  ("sector_carriers",toJson (c.sectorCarriers.map (fun (p,n)=>[p,n]))),
  ("gauge_carriers",toJson c.gaugeCarriers),
  ("predicted_new_gauge_carriers",toJson c.predictedNewGaugeCarriers),
  ("nonsector_bosons",toJson c.nonsectorBosons),
  ("known_fermion_kinds",toJson c.knownFermionKinds),
  ("known_fermion_kind_count",toJson c.knownFermionKindCount),
  ("smithion_kind_count",toJson c.smithionKindCount),
  ("last_admitted_sector",toJson b.lastAdmittedSector),
  ("first_excluded_prime",toJson b.firstExcludedPrime),
  ("outside_list_falsifiers",toJson b.outsideListFalsifiers),
  ("category_clean_total",toJson c.categoryCleanTotal)]]))
