import SFT.Chemistry.SmithiumSeparation
import SFT.Host.Canonical
open SFT.Chemistry.SmithiumSeparation SFT.Host.Canonical

def main : IO Unit := do
 let r := separationDistinctionRecord
 let nat := fun n => Value.integer (.ofNat n)
 IO.println (render (.object [
 ("nuclear_identity",.array [nat r.nuclearIdentity.1,nat r.nuclearIdentity.2.1,nat r.nuclearIdentity.2.2]),
 ("oxidation_states",.array (r.oxidationStates.map nat)),
 ("pairwise_state_distinctions",.array (r.pairwiseStateDistinctions.map (fun p => .array [nat p.1,nat p.2]))),
 ("pairwise_count",nat r.pairwiseCount),("apparatus_efficiency",.text r.apparatusEfficiency)]))
