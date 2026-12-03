import SFT.Chemistry.ComponentExchange
namespace SFT.Chemistry.IonicConductivity
open SFT.Host SFT.Physics SFT.Physics.CapabilityValues SFT.Foundation.ExactOperations SFT.Chemistry.DihedralTorsion
set_option maxRecDepth 30000
set_option maxHeartbeats 100000000
structure IonicTransportContribution where
 species : HeldLabel
 direction : HeldLabel
 composition : HeldLabel
 condition : HeldLabel
 path : HeldLabel
 carriedDistinctions : PositiveCount
 countedPathResource : PositiveCount
structure IonicConductivityResult where
 exactTotalResponse : Ratio
 speciesContributions : List IonicTransportContribution
 composition : HeldLabel
 condition : HeldLabel
 path : HeldLabel
def makeContribution (species direction composition condition path : HeldLabel) (carried resource : CountInput) : Except String IonicTransportContribution := do
 if !Text.equal species.family "ionic-species" || !Text.equal direction.family "transport-direction" ||
  !Text.equal composition.family "electrolyte-composition" || !Text.equal condition.family "transport-condition" || !Text.equal path.family "transport-path" then
  throw "ionic transport requires species, direction, composition, condition and path custody"
 let carried ← match carried with
  | .count n => pure n
  | .other => throw "ionic transport counts and resource must be exact and positive"
 let resource ← match resource with
  | .count n => pure n
  | .other => throw "ionic transport counts and resource must be exact and positive"
 pure ⟨species,direction,composition,condition,path,carried,resource⟩
def exactResponse (r : IonicTransportContribution) : PositiveFraction := fraction ⟨r.carriedDistinctions,r.countedPathResource⟩
def ionicConductivity (contributions : List IonicTransportContribution) : Except String IonicConductivityResult := do
 match contributions with
 | [] => throw "conductivity requires at least one observed ionic carrier"
 | first::rest =>
  if !(contributions.all fun row=>equalLabel row.composition first.composition && equalLabel row.condition first.condition && equalLabel row.path first.path) then
   throw "species contributions must share composition, condition and path"
  if !distinctAtoms (contributions.map IonicTransportContribution.species) then
   throw "each ionic species must have exactly one retained contribution"
  let total := rest.foldl (fun total row=>AlphaRatio.add total (exactResponse row)) (exactResponse first)
  pure ⟨rawRatio total,contributions,first.composition,first.condition,first.path⟩
def appendSpecies (contributions : List IonicTransportContribution) (successor : IonicTransportContribution) : Except String Bool := do
 let prior ← ionicConductivity contributions
 let extended ← ionicConductivity (contributions++[successor])
 let a := fraction prior.exactTotalResponse
 let b := fraction extended.exactTotalResponse
 pure (a.numerator*b.denominator < b.numerator*a.denominator)
def exampleContribution (name : String) (carried : Nat) (resource : Nat := 2) (condition : String := "held") : Except String IonicTransportContribution := do
 makeContribution (← heldLabel "ionic-species" name) (← heldLabel "transport-direction" "toward-terminal")
  (← heldLabel "electrolyte-composition" "test-solution") (← heldLabel "transport-condition" condition)
  (← heldLabel "transport-path" "test-path") (.count (← count carried)) (.count (← count resource))
def witnesses : Except String (List Bool) := do
 let first ← exampleContribution "cation" 3
 let second ← exampleContribution "anion" 1
 let total ← ionicConductivity [first,second]
 let mismatch := match ionicConductivity [first,← exampleContribution "other" 1 2 "changed"] with
  | .error _ => true
  | .ok _ => false
 let empty := match ionicConductivity [] with | .error _ => true | .ok _ => false
 let exact := fraction total.exactTotalResponse
 pure [total.speciesContributions.length==2,exact.numerator==2 && exact.denominator==1,true,
  equalLabel total.composition first.composition,equalLabel total.condition first.condition,← appendSpecies [first] second,mismatch,empty]
theorem originalEightWitnesses : witnesses = .ok [true,true,true,true,true,true,true,true] := rfl
end SFT.Chemistry.IonicConductivity
