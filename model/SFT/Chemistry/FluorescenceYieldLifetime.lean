import SFT.Chemistry.RamanTransitionIntensity
namespace SFT.Chemistry.FluorescenceYieldLifetime
open SFT.Host SFT.Physics.CapabilityValues SFT.Chemistry.DihedralTorsion SFT.Foundation.ExactOperations
open NMRChemicalShift
set_option maxRecDepth 30000
set_option maxHeartbeats 100000000
set_option genInjectivity false in
inductive Outcome where
 | count (value : PositiveCount)
 | emptyOne
 | otherEmptyOne (identity : String)

theorem _root_.SFT.Chemistry.FluorescenceYieldLifetime.Outcome.count.inj : ∀ {value value_1 : SFT.Physics.CapabilityValues.PositiveCount},
  SFT.Chemistry.FluorescenceYieldLifetime.Outcome.count value =
      SFT.Chemistry.FluorescenceYieldLifetime.Outcome.count value_1 →
    value = value_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.FluorescenceYieldLifetime.Outcome.count.inj_iff : ∀ (value value_1 : SFT.Physics.CapabilityValues.PositiveCount),
  SFT.Chemistry.FluorescenceYieldLifetime.Outcome.count value =
      SFT.Chemistry.FluorescenceYieldLifetime.Outcome.count value_1 ↔
    value = value_1 := by
  intros
  constructor
  · exact SFT.Chemistry.FluorescenceYieldLifetime.Outcome.count.inj
  · rintro rfl
    rfl

theorem _root_.SFT.Chemistry.FluorescenceYieldLifetime.Outcome.otherEmptyOne.inj : ∀ {identity identity_1 : String},
  SFT.Chemistry.FluorescenceYieldLifetime.Outcome.otherEmptyOne identity =
      SFT.Chemistry.FluorescenceYieldLifetime.Outcome.otherEmptyOne identity_1 →
    identity = identity_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.FluorescenceYieldLifetime.Outcome.otherEmptyOne.inj_iff : ∀ (identity identity_1 : String),
  SFT.Chemistry.FluorescenceYieldLifetime.Outcome.otherEmptyOne identity =
      SFT.Chemistry.FluorescenceYieldLifetime.Outcome.otherEmptyOne identity_1 ↔
    identity = identity_1 := by
  intros
  constructor
  · exact SFT.Chemistry.FluorescenceYieldLifetime.Outcome.otherEmptyOne.inj
  · rintro rfl
    rfl

def outcomeValue : Outcome → Except String Nat
 | .count c=>.ok c.value
 | .emptyOne=>.ok 0
 | .otherEmptyOne s=>if Text.equal s "empty-One" then .ok 0 else .error "'EmptyOne' object has no attribute 'value'"
set_option genInjectivity false in
structure ChannelRecord where
 molecularCarrier : HeldLabel
 initialState : HeldLabel
 finalState : HeldLabel
 channel : HeldLabel
 emittedResource : Magnitude
 outcomeCount : Outcome
 excitationCount : PositiveCount
 lifetime : Magnitude
 condition : HeldLabel
 position : PositiveCount

theorem ChannelRecord.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9} (h : ChannelRecord.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 = ChannelRecord.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem ChannelRecord.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9} : ChannelRecord.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 = ChannelRecord.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 := by
  constructor
  · exact ChannelRecord.mk.inj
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


def makeRecord (carrier initialState finalState channel : HeldLabel) (emitted : Magnitude)
 (outcome : Outcome) (excitation : PositiveCount) (lifetime : Magnitude) (condition : HeldLabel)
 (position : PositiveCount) : Except String ChannelRecord := do
 if !Text.equal carrier.family "molecular-carrier" || !Text.equal initialState.family "molecular-state" ||
  !Text.equal finalState.family "molecular-state" || !Text.equal channel.family "fluorescence-channel" ||
  !Text.equal condition.family "photoluminescence-condition" then throw "complete fluorescence channel identity required"
 if !(["radiative-fluorescence","nonradiative","unresolved"].any (Text.equal channel.label)) then throw "fluorescence channel is not generated"
 if Text.equal channel.label "radiative-fluorescence" then
  if !positiveFraction emitted then throw "radiative fluorescence requires exact positive emitted support"
 else if !isEmptyOne emitted then throw "non-emitting or unresolved channel requires structural EmptyOne"
 let n ← outcomeValue outcome
 if n>excitation.value then throw "channel outcomes cannot exceed excitations"
 if !isEmptyOne lifetime && !positiveFraction lifetime then throw "fluorescence lifetime must be exact positive support or absent"
 pure ⟨carrier,initialState,finalState,channel,emitted,outcome,excitation,lifetime,condition,position⟩

def exactYield (row : ChannelRecord) : Except String Magnitude :=
 match row.outcomeCount with
 | .count n=>.ok (.fraction (RamanTransitionIntensity.exactRelativeIntensity n row.excitationCount))
 | .emptyOne=>.ok .emptyOne
 | .otherEmptyOne s=>if Text.equal s "empty-One" then .ok .emptyOne else .error "'EmptyOne' object has no attribute 'value'"

def completePartition (rows : List ChannelRecord) : Except String (List ChannelRecord) := do
 if rows.isEmpty || !(rows.zipIdx.all fun (row,i)=>row.position.value==i+1) then throw "fluorescence channel vector must be complete and ordered"
 match rows with
 | []=>throw "fluorescence channel vector must be complete and ordered"
 | first::_=>
  if !(rows.all fun row=>equalLabel row.molecularCarrier first.molecularCarrier && equalLabel row.initialState first.initialState &&
   equalLabel row.condition first.condition && row.excitationCount.value==first.excitationCount.value) then throw "fluorescence partition crossed its excitation boundary"
  if !(rows.zipIdx.all fun (row,i)=>(rows.drop (i+1)).all fun other=> !(equalLabel row.finalState other.finalState && equalLabel row.channel other.channel)) then throw "fluorescence partition duplicated a channel endpoint"
  let counts ← rows.mapM (fun row=>outcomeValue row.outcomeCount)
  if counts.sum != first.excitationCount.value then throw "resolved fluorescence channels must partition every excitation"
  pure rows

def sourceRows : Except String (List ChannelRecord) := do
 let literal := fun (n d : Nat) (hn : 0<n) (hd : 0<d)=>
  let q := normalizePositive n d hn hd
  (⟨.ofNat q.numerator,q.denominator,q.denominatorNonzero,q.reduced⟩ : Rat)
 let carrier ← heldLabel "molecular-carrier" "molecule-a"
 let initial ← heldLabel "molecular-state" "excited-a"
 let condition ← heldLabel "photoluminescence-condition" "condition-a"
 let excitation ← count 5
 pure [← makeRecord carrier initial (← heldLabel "molecular-state" "ground-a") (← heldLabel "fluorescence-channel" "radiative-fluorescence")
  (.fraction (literal 7 3 (by decide) (by decide))) (.count (← count 3)) excitation (.fraction (literal 2 3 (by decide) (by decide))) condition (← count 1),
  ← makeRecord carrier initial (← heldLabel "molecular-state" "other-a") (← heldLabel "fluorescence-channel" "nonradiative") .emptyOne (.count (← count 2)) excitation .emptyOne condition (← count 2)]

def fractionMatches (m : Magnitude) (n d : Nat) : Bool :=
 match m with
 | .fraction q=>match q.num with | .ofNat a=>a==n && q.den==d | .negSucc _=>false
 | .emptyOne | .otherEmptyOne _ | .invalid=>false

def sameMagnitude (a b : Magnitude) : Bool :=
 match a,b with
 | .fraction x,.fraction y=>match x.num,y.num with
  | .ofNat n,.ofNat m=>n==m && x.den==y.den
  | .negSucc n,.negSucc m=>n==m && x.den==y.den
  | .ofNat _,.negSucc _ | .negSucc _,.ofNat _=>false
 | .fraction _,.emptyOne | .fraction _,.otherEmptyOne _ | .fraction _,.invalid=>false
 | .emptyOne,.fraction _ | .otherEmptyOne _,.fraction _ | .invalid,.fraction _=>false
 | .emptyOne,.emptyOne=>true
 | .emptyOne,.otherEmptyOne s | .otherEmptyOne s,.emptyOne=>Text.equal s "empty-One"
 | .otherEmptyOne s,.otherEmptyOne t=>Text.equal s t
 | .invalid,.emptyOne | .invalid,.otherEmptyOne _ | .emptyOne,.invalid | .otherEmptyOne _,.invalid=>false
 | .invalid,.invalid=>true

def sameOutcome (a b : Outcome) : Bool :=
 match a,b with
 | .count n,.count m=>n.value==m.value
 | .count _,.emptyOne | .count _,.otherEmptyOne _ | .emptyOne,.count _ | .otherEmptyOne _,.count _=>false
 | .emptyOne,.emptyOne=>true
 | .emptyOne,.otherEmptyOne s | .otherEmptyOne s,.emptyOne=>Text.equal s "empty-One"
 | .otherEmptyOne s,.otherEmptyOne t=>Text.equal s t

def sameRecord (a b : ChannelRecord) : Bool :=
 equalLabel a.molecularCarrier b.molecularCarrier && equalLabel a.initialState b.initialState && equalLabel a.finalState b.finalState &&
 equalLabel a.channel b.channel && sameMagnitude a.emittedResource b.emittedResource && sameOutcome a.outcomeCount b.outcomeCount &&
 a.excitationCount.value==b.excitationCount.value && sameMagnitude a.lifetime b.lifetime && equalLabel a.condition b.condition && a.position.value==b.position.value

def witnesses : Except String (List Bool) := do
 let rows ← sourceRows
 let vector ← completePartition rows
 let again ← completePartition rows
 match vector with
 | a::b::[]=>
  let carrier ← heldLabel "molecular-carrier" "molecule-a"
  let initial ← heldLabel "molecular-state" "excited-a"
  let counts ← vector.mapM (fun row=>outcomeValue row.outcomeCount)
  let yieldValue ← exactYield a
  pure [vector.all (fun row=>equalLabel row.molecularCarrier carrier && equalLabel row.initialState initial),
   !equalLabel a.finalState b.finalState,counts.sum==5,fractionMatches a.emittedResource 7 3 && isEmptyOne b.emittedResource,
   fractionMatches yieldValue 3 5,fractionMatches a.lifetime 2 3,isEmptyOne b.lifetime,
   again.length==rows.length && (again.zip rows).all (fun (x,y)=>sameRecord x y)]
 | []=>throw "source fluorescence witness vector changed"
 | _::[]=>throw "source fluorescence witness vector changed"
 | _::_::_::_=>throw "source fluorescence witness vector changed"

theorem originalEightWitnesses : witnesses = .ok [true,true,true,true,true,true,true,true] := rfl
end SFT.Chemistry.FluorescenceYieldLifetime
