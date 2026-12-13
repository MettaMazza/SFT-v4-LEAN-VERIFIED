import SFT.Host.Utf8Read
import SFT.Physics.NewSectorPhenotype
import Lean
import SFT.Host.EntryIO
import SFT.Host.ListIteration
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
open Lean SFT.Physics SFT.Physics.NewSectorPhenotype
def countInput (j : SFT.Host.EntryIO.Json) : Except String GeneratorOperations.CountInput :=
 match j with
 | .bool b => .ok (.boolean b)
 | v => v.getInt? >>= fun n=>pure (.integer n)
def ratJson (q : Rat) : SFT.Host.EntryIO.Json := SFT.Host.EntryIO.toJson [SFT.Host.EntryIO.toJson q.num,SFT.Host.EntryIO.toJson q.den]
def resultJson (r : Phenotype) : SFT.Host.EntryIO.Json := SFT.Host.EntryIO.Json.mkObj [
 ("sector",SFT.Host.EntryIO.toJson r.sector),("shortfall",ratJson r.shortfall),("coupling",ratJson r.coupling),
 ("colours",SFT.Host.EntryIO.toJson r.colours),("mediators",SFT.Host.EntryIO.toJson r.mediators),
 ("confinement_pairs",SFT.Host.EntryIO.toJson (r.confinementPairs.map fun (a,b)=>SFT.Host.EntryIO.toJson [ratJson a,ratJson b])),
 ("confinement_pair_count",SFT.Host.EntryIO.toJson r.confinementPairCount),("beta_slope",ratJson r.betaSlope),
 ("carrier_mass_record",SFT.Host.EntryIO.toJson r.carrierMassRecord),("carrier_speed",ratJson r.carrierSpeed),
 ("flux_tube_width",ratJson r.fluxTubeWidth),("tube_closes_to",ratJson r.tubeClosesTo),
 ("neutral_complete_fibre",ratJson r.neutralCompleteFibre),("neutral_pairs",SFT.Host.EntryIO.toJson (r.neutralPairs.map ratJson))]
def main : IO Unit := do
 let raw ← SFT.Host.Utf8Read.readFile "work/sector2101_cases_input.json"
 let rows ← IO.ofExcept (SFT.Host.EntryIO.Json.parse raw >>= SFT.Host.EntryIO.Json.getArr?)
 let outputs ← rows.toList.mapM fun row=>do
  let input ← IO.ofExcept (countInput row)
  pure (match sectorPhenotype input with
   | .error e=>SFT.Host.EntryIO.Json.mkObj [("error",SFT.Host.EntryIO.toJson e)]
   | .ok r=>SFT.Host.EntryIO.Json.mkObj [("ok",resultJson r)])
 SFT.Host.EntryIO.println (SFT.Host.EntryIO.Json.compress (SFT.Host.EntryIO.toJson outputs))
