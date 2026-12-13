import SFT.Physics.NoExtraSectorBoundary
import Lean
import SFT.Host.EntryIO
import SFT.Host.ListIteration
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
open Lean SFT.Physics.CategoryCleanParticleCensus
def main : IO Unit := do
 let b := SFT.Physics.NoExtraSectorBoundary.noExtraBoundary
 let c := b.census
 SFT.Host.EntryIO.println (SFT.Host.EntryIO.Json.compress (SFT.Host.EntryIO.toJson [SFT.Host.EntryIO.Json.mkObj [
  ("sector_carriers",SFT.Host.EntryIO.toJson (c.sectorCarriers.map (fun (p,n)=>[p,n]))),
  ("gauge_carriers",SFT.Host.EntryIO.toJson c.gaugeCarriers),
  ("predicted_new_gauge_carriers",SFT.Host.EntryIO.toJson c.predictedNewGaugeCarriers),
  ("nonsector_bosons",SFT.Host.EntryIO.toJson c.nonsectorBosons),
  ("known_fermion_kinds",SFT.Host.EntryIO.toJson c.knownFermionKinds),
  ("known_fermion_kind_count",SFT.Host.EntryIO.toJson c.knownFermionKindCount),
  ("smithion_kind_count",SFT.Host.EntryIO.toJson c.smithionKindCount),
  ("last_admitted_sector",SFT.Host.EntryIO.toJson b.lastAdmittedSector),
  ("first_excluded_prime",SFT.Host.EntryIO.toJson b.firstExcludedPrime),
  ("outside_list_falsifiers",SFT.Host.EntryIO.toJson b.outsideListFalsifiers),
  ("category_clean_total",SFT.Host.EntryIO.toJson c.categoryCleanTotal)]]))
