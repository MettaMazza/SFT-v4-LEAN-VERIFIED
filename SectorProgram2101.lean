import SFT.Physics.NewSectorPhenotype
import Lean
open Lean SFT.Physics SFT.Physics.NewSectorPhenotype
def countInput (j : Json) : Except String GeneratorOperations.CountInput :=
 match j with
 | .bool b => .ok (.boolean b)
 | v => v.getInt? >>= fun n=>pure (.integer n)
def ratJson (q : Rat) : Json := toJson [toJson q.num,toJson q.den]
def resultJson (r : Phenotype) : Json := Json.mkObj [
 ("sector",toJson r.sector),("shortfall",ratJson r.shortfall),("coupling",ratJson r.coupling),
 ("colours",toJson r.colours),("mediators",toJson r.mediators),
 ("confinement_pairs",toJson (r.confinementPairs.map fun (a,b)=>toJson [ratJson a,ratJson b])),
 ("confinement_pair_count",toJson r.confinementPairCount),("beta_slope",ratJson r.betaSlope),
 ("carrier_mass_record",toJson r.carrierMassRecord),("carrier_speed",ratJson r.carrierSpeed),
 ("flux_tube_width",ratJson r.fluxTubeWidth),("tube_closes_to",ratJson r.tubeClosesTo),
 ("neutral_complete_fibre",ratJson r.neutralCompleteFibre),("neutral_pairs",toJson (r.neutralPairs.map ratJson))]
def main : IO Unit := do
 let raw ← IO.FS.readFile "work/sector2101_cases_input.json"
 let rows ← IO.ofExcept (Json.parse raw >>= Json.getArr?)
 let outputs ← rows.toList.mapM fun row=>do
  let input ← IO.ofExcept (countInput row)
  pure (match sectorPhenotype input with
   | .error e=>Json.mkObj [("error",toJson e)]
   | .ok r=>Json.mkObj [("ok",resultJson r)])
 IO.println (Json.compress (toJson outputs))
