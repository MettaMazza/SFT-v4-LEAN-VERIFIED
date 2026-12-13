import SFT.Host.ListIndex
import SFT.MathematicsTranslation.GeneratedLaw
namespace SFT.MathematicsTranslation.Interface
def rows : List (String × List String × List String) := [
 ("information", ["exact-support", "distinguishability-structure"], ["semantic-information-quantity", "channel-observation"]),
 ("computation", ["state-set", "relation", "proof-structure"], ["execution", "resource-law", "machine-behaviour"]),
 ("physics", ["exact-quantity-record", "geometry", "symmetry-structure"], ["physical-identification", "measured-value", "unit-realization"]),
 ("chemistry", ["graph", "algebraic-relation", "enumeration"], ["chemical-identity", "reaction-measurement", "material-context"]),
 ("biology", ["network", "order", "probability-correspondence"], ["biological-function", "organism-observation", "evolutionary-history"]),
 ("social", ["inference-structure", "game-relation", "network"], ["population-observation", "institutional-meaning", "behavioural-claim"]),
 ("engineering", ["calculation", "optimization-structure", "certificate"], ["design-choice", "performance-test", "safety-acceptance"])]
def good (r : String × List String × List String) := !r.2.1.isEmpty && !r.2.2.isEmpty &&
 r.2.1.all fun v => !r.2.2.contains v
def lawful (i : Nat) :=
 let r := (SFT.Host.ListIndex.get! rows (i-1))
 !r.1.isEmpty && good r
def observation (i : Nat) := if i == 8 then
 (rows.map Prod.fst).eraseDups.length == rows.length && (List.range' 1 7).all lawful else lawful i
def independentWitness (i : Nat) := if i < 8 then good (SFT.Host.ListIndex.get! rows (i-1)) else
 (rows.map Prod.fst).eraseDups.length == 7 && rows.all good
end SFT.MathematicsTranslation.Interface
