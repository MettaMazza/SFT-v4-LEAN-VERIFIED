import SFT.Chemistry.NMRChemicalShift
namespace SFT.Chemistry.RamanTransitionIntensity
open SFT.Host SFT.Physics.CapabilityValues SFT.Chemistry.DihedralTorsion SFT.Foundation.ExactOperations
open NMRChemicalShift
set_option maxRecDepth 30000
set_option maxHeartbeats 100000000
set_option genInjectivity false in
structure LineRecord where
 molecularCarrier : HeldLabel
 initialState : HeldLabel
 finalState : HeldLabel
 polarizabilityRelation : HeldLabel
 scatteringSide : HeldLabel
 shiftMagnitude : Magnitude
 intensityRatio : Magnitude
 condition : HeldLabel
 unit : HeldLabel
 position : PositiveCount

theorem LineRecord.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9} (h : LineRecord.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 = LineRecord.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem LineRecord.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9} : LineRecord.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 = LineRecord.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 := by
  constructor
  · exact LineRecord.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    cases h7
    cases h8
    cases h9
    rfl


def makeRecord (carrier initialState finalState polarizability side : HeldLabel)
 (shift intensity : Magnitude) (condition unit : HeldLabel) (position : PositiveCount) : Except String LineRecord := do
 if !Text.equal carrier.family "molecular-carrier" || !Text.equal initialState.family "molecular-state" ||
  !Text.equal finalState.family "molecular-state" || !Text.equal polarizability.family "polarizability-transition" ||
  !Text.equal side.family "raman-scattering-side" || !Text.equal condition.family "raman-condition" ||
  !Text.equal unit.family "reported-unit" then throw "complete held Raman line identity required"
 if !(["stokes","anti-stokes","coincident"].any (Text.equal side.label)) then
  throw "Raman scattering side is not generated"
 if Text.equal side.label "coincident" then
  if !isEmptyOne shift then throw "coincident scattering requires structural EmptyOne"
 else if !positiveFraction shift then throw "resolved Raman shift requires exact positive support"
 if !isEmptyOne intensity && !positiveFraction intensity then throw "Raman intensity must be exact positive support or absent"
 pure ⟨carrier,initialState,finalState,polarizability,side,shift,intensity,condition,unit,position⟩

def exactScatteringRelation (incident scattered : Rat) : Except String (HeldLabel × Magnitude) := do
 match incident.num,scattered.num with
 | .ofNat n,.ofNat m =>
  let d := incident.den
  let e := scattered.den
  let hd := incident.den_nz
  if hn : 0 < n then
   if hm : 0 < m then
    if equal : n*e = m*d then return (← heldLabel "raman-scattering-side" "coincident", .emptyOne)
    else
     let denominator := d*e
     let positiveDenominator := Nat.mul_pos (Nat.pos_of_ne_zero hd) (Nat.pos_of_ne_zero scattered.den_nz)
     if higher : m*d < n*e then
      let value := normalizePositive (n*e-m*d) denominator (SFT.Foundation.ExactCast.subtractPositive _ _ higher) positiveDenominator
      return (← heldLabel "raman-scattering-side" "stokes",.fraction ⟨.ofNat value.numerator,value.denominator,value.denominatorNonzero,value.reduced⟩)
     else
      let lower := Nat.lt_of_le_of_ne (Nat.le_of_not_lt higher) equal
      let value := normalizePositive (m*d-n*e) denominator (SFT.Foundation.ExactCast.subtractPositive _ _ lower) positiveDenominator
      return (← heldLabel "raman-scattering-side" "anti-stokes",.fraction ⟨.ofNat value.numerator,value.denominator,value.denominatorNonzero,value.reduced⟩)
   else throw "incident and scattered resources must be exact positive support"
  else throw "incident and scattered resources must be exact positive support"
 | .ofNat _,.negSucc _ => throw "incident and scattered resources must be exact positive support"
 | .negSucc _,.ofNat _ => throw "incident and scattered resources must be exact positive support"
 | .negSucc _,.negSucc _ => throw "incident and scattered resources must be exact positive support"


def exactRelativeIntensity (events referenceEvents : PositiveCount) : Rat :=
 let q := normalizePositive events.value referenceEvents.value events.positive referenceEvents.positive
 ⟨.ofNat q.numerator,q.denominator,q.denominatorNonzero,q.reduced⟩

def completeRamanVector (rows : List LineRecord) : Except String (List LineRecord) := do
 if rows.isEmpty || !(rows.zipIdx.all fun (row,i)=>row.position.value==i+1) then
  throw "Raman vector must be complete and ordered"
 match rows with
 | []=>throw "Raman vector must be complete and ordered"
 | first::_=>
  if !(rows.all fun row=>equalLabel row.molecularCarrier first.molecularCarrier && equalLabel row.condition first.condition && equalLabel row.unit first.unit) then
   throw "Raman vector crossed its retained measurement boundary"
  if !(rows.zipIdx.all fun (row,i)=>(rows.drop (i+1)).all fun other=>
   !(equalLabel row.initialState other.initialState && equalLabel row.finalState other.finalState && equalLabel row.scatteringSide other.scatteringSide)) then
   throw "Raman vector duplicated a transition-side identity"
  pure rows

def exampleRow (position : Nat) (initialState finalState polarizability : String) (side : HeldLabel)
 (shift intensity : Magnitude) : Except String LineRecord := do
 makeRecord (← heldLabel "molecular-carrier" "molecule-a") (← heldLabel "molecular-state" initialState)
  (← heldLabel "molecular-state" finalState) (← heldLabel "polarizability-transition" polarizability)
  side shift intensity (← heldLabel "raman-condition" "condition-a") (← heldLabel "reported-unit" "inverse-length") (← count position)

def witnesses : Except String (List Bool) := do
 let literal := fun (n d : Nat) (hn : 0<n) (hd : 0<d)=>
  let q := normalizePositive n d hn hd
  (⟨.ofNat q.numerator,q.denominator,q.denominatorNonzero,q.reduced⟩ : Rat)
 let (stokes,shift) ← exactScatteringRelation (literal 10 1 (by decide) (by decide)) (literal 7 1 (by decide) (by decide))
 let (coincident,empty) ← exactScatteringRelation (literal 10 1 (by decide) (by decide)) (literal 10 1 (by decide) (by decide))
 let ratio := exactRelativeIntensity (← count 3) (← count 5)
 let rows := [← exampleRow 1 "state-a" "state-b" "changes" stokes shift (.fraction ratio),
  ← exampleRow 2 "state-b" "state-c" "unresolved" coincident empty .emptyOne]
 let vector ← completeRamanVector rows
 let successor ← completeRamanVector (rows++[← exampleRow 3 "state-a" "state-c" "changes" (← heldLabel "raman-scattering-side" "anti-stokes") (.fraction (literal 2 1 (by decide) (by decide))) (.fraction (literal 1 5 (by decide) (by decide)))])
 match vector with
 | a::b::[]=>
  let carrier ← heldLabel "molecular-carrier" "molecule-a"
  let condition ← heldLabel "raman-condition" "condition-a"
  let unit ← heldLabel "reported-unit" "inverse-length"
  let shiftCheck := match a.shiftMagnitude with
   | .fraction q=>match q.num with | .ofNat n=>n==3 && q.den==1 | .negSucc _=>false
   | .emptyOne | .otherEmptyOne _ | .invalid=>false
  let intensityCheck := match a.intensityRatio with
   | .fraction q=>match q.num with | .ofNat n=>n==3 && q.den==5 | .negSucc _=>false
   | .emptyOne | .otherEmptyOne _ | .invalid=>false
  pure [vector.all (fun row=>equalLabel row.molecularCarrier carrier),!equalLabel a.initialState a.finalState,
   Text.equal a.polarizabilityRelation.label "changes",Text.equal a.scatteringSide.label "stokes" && shiftCheck,intensityCheck,
   vector.all (fun row=>equalLabel row.condition condition && equalLabel row.unit unit),isEmptyOne b.shiftMagnitude && isEmptyOne b.intensityRatio,successor.length==3]
 | []=>throw "source Raman witness vector changed"
 | _::[]=>throw "source Raman witness vector changed"
 | _::_::_::_=>throw "source Raman witness vector changed"

theorem originalEightWitnesses : witnesses = .ok [true,true,true,true,true,true,true,true] := rfl
end SFT.Chemistry.RamanTransitionIntensity
