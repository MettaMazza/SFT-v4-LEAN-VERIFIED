import SFT.Biology.BoundedEcosystemOrbit
namespace SFT.Biology.BoundedEcosystemOrbitEntryWitnesses
open BoundedEcosystemOrbit
structure Witness where
 name : String
 statement : String
 passed : Bool
def orbitCheck : Bool := match completeOrbit with
 | .error _ => false
 | .ok trace => trace.map (fun p => (p.numerator,p.denominator)) == [(3,5),(1,5),(2,5),(4,5),(3,5)]
def boundedCheck : Bool := match completeOrbit with
 | .error _ => false
 | .ok trace => trace.all (fun p => 1≤p.numerator && p.numerator≤p.denominator)
def witnesses : List Witness := [⟨"orbit","The complete orbit is reconstructed exactly.",orbitCheck⟩,⟨"bounded","Every orbit state is a positive part of One.",boundedCheck⟩]
theorem orbitCheckPassed : orbitCheck=true := rfl
theorem boundedCheckPassed : boundedCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Biology.BoundedEcosystemOrbitEntryWitnesses
