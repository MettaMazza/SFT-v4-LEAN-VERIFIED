import SFT.Chemistry.NMRChemicalShift
namespace SFT.Chemistry.NMRRelaxationExchange
open SFT.Host SFT.Physics.CapabilityValues SFT.Chemistry.DihedralTorsion SFT.Foundation.ExactOperations
open NMRChemicalShift
set_option maxRecDepth 30000
set_option maxHeartbeats 100000000
set_option genInjectivity false in
structure TransitionRecord where
 molecularCarrier : HeldLabel
 site : HeldLabel
 process : HeldLabel
 sourceState : HeldLabel
 destinationState : HeldLabel
 condition : HeldLabel
 position : PositiveCount
 magnitude : Magnitude
 unit : HeldLabel
 uncertainty : Magnitude
 status : HeldLabel

theorem TransitionRecord.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10} (h : TransitionRecord.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = TransitionRecord.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem TransitionRecord.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10} : TransitionRecord.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = TransitionRecord.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 := by
  constructor
  · exact TransitionRecord.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10⟩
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
    cases h10
    rfl


def makeRecord (carrier site process sourceState destinationState condition : HeldLabel)
 (position : PositiveCount) (magnitude : Magnitude) (unit : HeldLabel) (uncertainty : Magnitude)
 (status : HeldLabel) : Except String TransitionRecord := do
 if !Text.equal carrier.family "molecular-carrier" || !Text.equal site.family "nucleus-site" ||
  !Text.equal process.family "nmr-process" || !Text.equal sourceState.family "molecular-state" ||
  !Text.equal destinationState.family "molecular-state" || !Text.equal condition.family "nmr-condition" ||
  !Text.equal unit.family "reported-unit" || !Text.equal status.family "measurement-status" then
  throw "complete held NMR transition identity required"
 if !(["longitudinal-relaxation","transverse-relaxation","rotating-frame-relaxation","hydrogen-exchange"].any (Text.equal process.label)) then
  throw "NMR transition process is not generated"
 if !(["measured","bounded","unavailable","unresolved"].any (Text.equal status.label)) then
  throw "NMR transition status is not generated"
 if Text.equal status.label "unavailable" || Text.equal status.label "unresolved" then
  if !isEmptyOne magnitude then throw "unavailable transition magnitude requires structural EmptyOne"
 else if !positiveFraction magnitude then throw "measured transition magnitude must be exact and positive"
 if !isEmptyOne uncertainty && !positiveFraction uncertainty then throw "transition uncertainty must be positive or structurally absent"
 pure ⟨carrier,site,process,sourceState,destinationState,condition,position,magnitude,unit,uncertainty,status⟩

def exactTransitionRate (events : PositiveCount) (interval : Rat) : Except String Rat := do
 match interval.num with
 | .ofNat n=>
  if hn : 0<n then
   let q := normalizePositive (events.value*interval.den) n
    (Nat.mul_pos events.positive (Nat.pos_of_ne_zero interval.den_nz)) hn
   pure ⟨.ofNat q.numerator,q.denominator,q.denominatorNonzero,q.reduced⟩
  else throw "transition interval must be exact positive support"
 | .negSucc _=>throw "transition interval must be exact positive support"

def completeTransitionVector (rows : List TransitionRecord) : Except String (List TransitionRecord) := do
 if rows.isEmpty || !(rows.zipIdx.all fun (row,i)=>row.position.value==i+1) then
  throw "NMR transition vector must be complete and ordered"
 if !(rows.zipIdx.all fun (row,i)=>(rows.drop (i+1)).all fun other=>
  !(equalLabel row.process other.process && equalLabel row.site other.site &&
    equalLabel row.sourceState other.sourceState && equalLabel row.destinationState other.destinationState)) then
  throw "NMR transition vector duplicated a process-state identity"
 match rows with
 | []=>throw "NMR transition vector must be complete and ordered"
 | first::_=>
  if !(rows.all fun row=>equalLabel row.molecularCarrier first.molecularCarrier && equalLabel row.condition first.condition) then
   throw "NMR transition vector crossed its molecular condition boundary"
  pure rows

def exampleRow (position : Nat) (site process sourceState destinationState : String) (magnitude : Magnitude)
 (unit : String) (uncertainty : Magnitude) (status : String) : Except String TransitionRecord := do
 makeRecord (← heldLabel "molecular-carrier" "molecule-a") (← heldLabel "nucleus-site" site)
  (← heldLabel "nmr-process" process) (← heldLabel "molecular-state" sourceState)
  (← heldLabel "molecular-state" destinationState) (← heldLabel "nmr-condition" "condition-a")
  (← count position) magnitude (← heldLabel "reported-unit" unit) uncertainty (← heldLabel "measurement-status" status)

def witnesses : Except String (List Bool) := do
 let literal := fun (n d : Nat) (hn : 0<n) (hd : 0<d)=>
  let q := normalizePositive n d hn hd
  (⟨.ofNat q.numerator,q.denominator,q.denominatorNonzero,q.reduced⟩ : Rat)
 let rows := [← exampleRow 1 "site-a" "longitudinal-relaxation" "state-a" "state-a" (.fraction (literal 3 2 (by decide) (by decide))) "seconds" (.fraction (literal 1 100 (by decide) (by decide))) "measured",
  ← exampleRow 2 "site-b" "hydrogen-exchange" "state-a" "state-b" (.fraction (literal 5 3 (by decide) (by decide))) "per-second" .emptyOne "measured",
  ← exampleRow 3 "site-a" "rotating-frame-relaxation" "state-a" "state-a" .emptyOne "seconds" .emptyOne "unavailable"]
 let vector ← completeTransitionVector rows
 let successor ← completeTransitionVector (rows++[← exampleRow 4 "site-b" "transverse-relaxation" "state-b" "state-b" (.fraction (literal 4 3 (by decide) (by decide))) "seconds" .emptyOne "bounded"])
 let rate ← exactTransitionRate (← count 5) (literal 3 1 (by decide) (by decide))
 match vector with
 | a::b::c::[]=>
  let carrier ← heldLabel "molecular-carrier" "molecule-a"
  let condition ← heldLabel "nmr-condition" "condition-a"
  let mag := match a.magnitude with
   | .fraction q=>match q.num with | .ofNat n=>n==3 && q.den==2 | .negSucc _=>false
   | .emptyOne | .otherEmptyOne _ | .invalid=>false
  let uncertainty := match a.uncertainty with
   | .fraction q=>match q.num with | .ofNat n=>n==1 && q.den==100 | .negSucc _=>false
   | .emptyOne | .otherEmptyOne _ | .invalid=>false
  let rateCheck := match rate.num with | .ofNat n=>n==5 && rate.den==3 | .negSucc _=>false
  pure [vector.all (fun row=>equalLabel row.molecularCarrier carrier) && equalLabel a.site c.site && !equalLabel a.site b.site,
   !equalLabel b.sourceState b.destinationState,!equalLabel a.process b.process && !equalLabel a.process c.process && !equalLabel b.process c.process,
   mag,rateCheck,equalLabel a.condition condition && Text.equal a.unit.label "seconds" && uncertainty,
   Text.equal c.status.label "unavailable" && isEmptyOne c.magnitude,successor.length==4]
 | []=>throw "source transition witness vector changed"
 | _::[]=>throw "source transition witness vector changed"
 | _::_::[]=>throw "source transition witness vector changed"
 | _::_::_::_::_=>throw "source transition witness vector changed"

theorem originalEightWitnesses : witnesses = .ok [true,true,true,true,true,true,true,true] := rfl
end SFT.Chemistry.NMRRelaxationExchange
