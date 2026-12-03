import SFT.Chemistry.FluorescenceYieldLifetime
namespace SFT.Chemistry.PhosphorescenceIntersystem
open SFT.Host SFT.Physics.CapabilityValues SFT.Chemistry.DihedralTorsion SFT.Foundation.ExactOperations
open NMRChemicalShift FluorescenceYieldLifetime
set_option maxRecDepth 30000
set_option maxHeartbeats 100000000
structure PathRecord where
 molecularCarrier : HeldLabel
 excitationState : HeldLabel
 intersystemState : HeldLabel
 finalState : HeldLabel
 excitationSpin : HeldLabel
 intersystemSpin : HeldLabel
 emissionResource : Magnitude
 outcomeCount : Outcome
 excitationCount : PositiveCount
 lifetime : Magnitude
 condition : HeldLabel
 position : PositiveCount

def makeRecord (carrier excitationState intersystemState finalState excitationSpin intersystemSpin : HeldLabel)
 (emission : Magnitude) (outcome : Outcome) (excitation : PositiveCount) (lifetime : Magnitude)
 (condition : HeldLabel) (position : PositiveCount) : Except String PathRecord := do
 if !Text.equal carrier.family "molecular-carrier" || !Text.equal excitationState.family "molecular-state" ||
  !Text.equal intersystemState.family "molecular-state" || !Text.equal finalState.family "molecular-state" ||
  !Text.equal excitationSpin.family "spin-state" || !Text.equal intersystemSpin.family "spin-state" ||
  !Text.equal condition.family "photoluminescence-condition" then throw "complete phosphorescence identity required"
 if equalLabel excitationSpin intersystemSpin then throw "intersystem transition requires a held spin-state distinction"
 let n ← outcomeValue outcome
 if n==0 then
  if !isEmptyOne emission || !isEmptyOne lifetime then throw "unobserved phosphorescence requires structural EmptyOne"
 else
  if n>excitation.value then throw "phosphorescence outcomes cannot exceed excitations"
  if !positiveFraction emission then throw "observed phosphorescence requires exact positive emission"
  if !positiveFraction lifetime then throw "observed phosphorescence requires exact positive lifetime"
 pure ⟨carrier,excitationState,intersystemState,finalState,excitationSpin,intersystemSpin,emission,outcome,excitation,lifetime,condition,position⟩

def exactYield (row : PathRecord) : Except String Magnitude :=
 match row.outcomeCount with
 | .count n=>.ok (.fraction (RamanTransitionIntensity.exactRelativeIntensity n row.excitationCount))
 | .emptyOne=>.ok .emptyOne
 | .otherEmptyOne s=>if Text.equal s "empty-One" then .ok .emptyOne else .error "'EmptyOne' object has no attribute 'value'"

def completeVector (rows : List PathRecord) : Except String (List PathRecord) := do
 if rows.isEmpty || !(rows.zipIdx.all fun (row,i)=>row.position.value==i+1) then throw "phosphorescence vector must be complete and ordered"
 match rows with
 | []=>throw "phosphorescence vector must be complete and ordered"
 | first::_=>
  if !(rows.all fun row=>equalLabel row.molecularCarrier first.molecularCarrier && equalLabel row.condition first.condition) then throw "phosphorescence vector crossed its molecular condition boundary"
  if !(rows.zipIdx.all fun (row,i)=>(rows.drop (i+1)).all fun other=>
   !(equalLabel row.excitationState other.excitationState && equalLabel row.intersystemState other.intersystemState && equalLabel row.finalState other.finalState &&
    equalLabel row.excitationSpin other.excitationSpin && equalLabel row.intersystemSpin other.intersystemSpin)) then throw "phosphorescence vector duplicated an intersystem path"
  pure rows

def sourceRows : Except String (List PathRecord) := do
 let literal := fun (n d : Nat) (hn : 0<n) (hd : 0<d)=>
  let q := normalizePositive n d hn hd
  (⟨.ofNat q.numerator,q.denominator,q.denominatorNonzero,q.reduced⟩ : Rat)
 let carrier ← heldLabel "molecular-carrier" "molecule-a"
 let ground ← heldLabel "molecular-state" "ground-a"
 let spinA ← heldLabel "spin-state" "hand-a"
 let spinB ← heldLabel "spin-state" "hand-b"
 let condition ← heldLabel "photoluminescence-condition" "condition-a"
 let excitation ← count 4
 pure [← makeRecord carrier (← heldLabel "molecular-state" "excited-a") (← heldLabel "molecular-state" "intersystem-a") ground spinA spinB
  (.fraction (literal 5 2 (by decide) (by decide))) (.count (← count 1)) excitation (.fraction (literal 7 3 (by decide) (by decide))) condition (← count 1),
  ← makeRecord carrier (← heldLabel "molecular-state" "excited-b") (← heldLabel "molecular-state" "intersystem-b") ground spinB spinA .emptyOne .emptyOne excitation .emptyOne condition (← count 2)]

def sameRecord (a b : PathRecord) : Bool :=
 equalLabel a.molecularCarrier b.molecularCarrier && equalLabel a.excitationState b.excitationState && equalLabel a.intersystemState b.intersystemState &&
 equalLabel a.finalState b.finalState && equalLabel a.excitationSpin b.excitationSpin && equalLabel a.intersystemSpin b.intersystemSpin &&
 sameMagnitude a.emissionResource b.emissionResource && sameOutcome a.outcomeCount b.outcomeCount && a.excitationCount.value==b.excitationCount.value &&
 sameMagnitude a.lifetime b.lifetime && equalLabel a.condition b.condition && a.position.value==b.position.value

def witnesses : Except String (List Bool) := do
 let rows ← sourceRows
 let vector ← completeVector rows
 let again ← completeVector rows
 match vector with
 | a::b::[]=>
  let carrier ← heldLabel "molecular-carrier" "molecule-a"
  let yieldA ← exactYield a
  let yieldB ← exactYield b
  pure [vector.all (fun row=>equalLabel row.molecularCarrier carrier),vector.all (fun row=> !equalLabel row.excitationSpin row.intersystemSpin),
   !equalLabel a.intersystemState a.excitationState && !equalLabel a.intersystemState a.finalState,
   fractionMatches a.emissionResource 5 2 && isEmptyOne b.emissionResource,fractionMatches yieldA 1 4,fractionMatches a.lifetime 7 3,
   isEmptyOne yieldB && isEmptyOne b.lifetime,again.length==rows.length && (again.zip rows).all (fun (x,y)=>sameRecord x y)]
 | []=>throw "source phosphorescence witness vector changed"
 | _::[]=>throw "source phosphorescence witness vector changed"
 | _::_::_::_=>throw "source phosphorescence witness vector changed"

theorem originalEightWitnesses : witnesses = .ok [true,true,true,true,true,true,true,true] := rfl
end SFT.Chemistry.PhosphorescenceIntersystem
