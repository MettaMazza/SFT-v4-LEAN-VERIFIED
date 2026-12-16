import SFT.Chemistry.Photochemistry
import SFT.Chemistry.IonTransfer
import SFT.Mathematics.DiscreteComposition
namespace SFT.Chemistry.UVVis
open SFT.Foundation.CommonRefinement SFT.Foundation.Count.TraceDerivation SFT.Mathematics.DiscreteObjects
abbrev Value := SFT.Host.Canonical.Value
abbrev PositiveFraction := SFT.Foundation.ExactOperations.PositiveFraction

set_option genInjectivity false in
inductive Carrier where
 | molecular : MolecularCarrier.Carrier → Carrier
 | ionic (state : IonTransfer.State) (charged : IonTransfer.isIon state) : Carrier

theorem Carrier.ionic.inj {state : SFT.Chemistry.IonTransfer.State} {charged : SFT.Chemistry.IonTransfer.isIon state} {state_1 : SFT.Chemistry.IonTransfer.State} {charged_1 : SFT.Chemistry.IonTransfer.isIon state_1} (h : Carrier.ionic state charged = Carrier.ionic state_1 charged_1) :
    state = state_1 := by
  cases h
  exact rfl

theorem Carrier.ionic.inj_iff {state : SFT.Chemistry.IonTransfer.State} {charged : SFT.Chemistry.IonTransfer.isIon state} {state_1 : SFT.Chemistry.IonTransfer.State} {charged_1 : SFT.Chemistry.IonTransfer.isIon state_1} :
    Carrier.ionic state charged = Carrier.ionic state_1 charged_1 ↔ state = state_1 := by
  constructor
  · exact Carrier.ionic.inj
  · rintro h0
    cases h0
    rfl

theorem Carrier.molecular.inj {a a_1 : SFT.Chemistry.MolecularCarrier.Carrier} (h : Carrier.molecular a = Carrier.molecular a_1) :
    a = a_1 := by
  cases h
  exact rfl

theorem Carrier.molecular.inj_iff {a a_1 : SFT.Chemistry.MolecularCarrier.Carrier} :
    Carrier.molecular a = Carrier.molecular a_1 ↔ a = a_1 := by
  constructor
  · exact Carrier.molecular.inj
  · rintro h0
    cases h0
    rfl


set_option genInjectivity false in
structure State (carrier : Carrier) where
 identity : SFT.Physics.CapabilityValues.HeldLabel
 energy : PositiveFraction
 electronicRecord : Value
 sourceRecord : Value

theorem State.mk.inj {carrier : Carrier} {identity : SFT.Physics.CapabilityValues.HeldLabel} {energy : PositiveFraction} {electronicRecord sourceRecord : Value} {identity_1 : SFT.Physics.CapabilityValues.HeldLabel} {energy_1 : PositiveFraction} {electronicRecord_1 sourceRecord_1 : Value} (h : @State.mk carrier identity energy electronicRecord sourceRecord = @State.mk carrier identity_1 energy_1 electronicRecord_1 sourceRecord_1) :
    identity = identity_1 ∧ energy = energy_1 ∧ electronicRecord = electronicRecord_1 ∧ sourceRecord = sourceRecord_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem State.mk.inj_iff {carrier : Carrier} {identity : SFT.Physics.CapabilityValues.HeldLabel} {energy : PositiveFraction} {electronicRecord sourceRecord : Value} {identity_1 : SFT.Physics.CapabilityValues.HeldLabel} {energy_1 : PositiveFraction} {electronicRecord_1 sourceRecord_1 : Value} :
    @State.mk carrier identity energy electronicRecord sourceRecord = @State.mk carrier identity_1 energy_1 electronicRecord_1 sourceRecord_1 ↔ identity = identity_1 ∧ energy = energy_1 ∧ electronicRecord = electronicRecord_1 ∧ sourceRecord = sourceRecord_1 := by
  constructor
  · exact State.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl


def higher {c : Carrier} (before after : State c) : Bool :=
 decide (before.energy.numerator*after.energy.denominator <
  after.energy.numerator*before.energy.denominator)

theorem higherExactly {c : Carrier} (before after : State c) : higher before after=true ↔
 before.energy.numerator*after.energy.denominator < after.energy.numerator*before.energy.denominator :=
 ⟨of_decide_eq_true,decide_eq_true⟩

def pairs {c : Carrier} (states : List (State c)) :=
 states.flatMap (fun before => states.map (fun after => (before,after)))

def transitions {c : Carrier} (states : List (State c)) :=
 (pairs states).filter (fun p => higher p.1 p.2)

theorem pairsComplete {c : Carrier} (states : List (State c)) (before after : State c) :
 (before,after)∈pairs states ↔ before∈states ∧ after∈states := by
 constructor
 · intro held
   obtain ⟨a,ha,tail⟩ := memFlatMapOrigin _ _ _ held
   obtain ⟨b,hb,equal⟩ := memMapPreimage _ _ _ tail
   cases equal
   exact ⟨ha,hb⟩
 · intro h
   exact memFlatMap _ _ before _ h.1 (memMap _ _ _ h.2)

theorem transitionsComplete {c : Carrier} (states : List (State c)) (before after : State c) :
 (before,after)∈transitions states ↔ before∈states ∧ after∈states ∧ higher before after=true := by
 constructor
 · intro held
   have h := (filterMemberIff _ _ _).mp held
   have p := (pairsComplete states before after).mp h.1
   exact ⟨p.1,p.2,h.2⟩
 · intro h
   exact (filterMemberIff _ _ _).mpr ⟨(pairsComplete _ _ _).mpr ⟨h.1,h.2.1⟩,h.2.2⟩

theorem noSelfTransition {c : Carrier} (state : State c) : higher state state=false :=
 decide_eq_false (Nat.lt_irrefl _)

theorem noReverseAbsorption {c : Carrier} (before after : State c) (forward : higher before after=true) :
 higher after before=false := decide_eq_false (Nat.not_lt_of_gt ((higherExactly _ _).mp forward))

-- The source supplies the registered observation for each generated ordered pair.
-- The finite construction enumerates the pairs; no fitted band selects them.
set_option genInjectivity false in
structure Response where
 wavelength : PositiveFraction
 countedResponse : SFT.Physics.CapabilityValues.PositiveCount
 incident : SFT.Physics.MechanicalDuration.Recurrence Value
 sourceRecord : Value

theorem Response.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : Response.mk x0 x1 x2 x3 = Response.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Response.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : Response.mk x0 x1 x2 x3 = Response.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact Response.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl


set_option genInjectivity false in
structure Spectrum (carrier : Carrier) where
 states : List (State carrier)
 response : State carrier → State carrier → Response
 method : SFT.Physics.CapabilityValues.HeldLabel
 conditions : Value

theorem Spectrum.mk.inj {carrier : Carrier} {states : List (State carrier)} {response : State carrier → State carrier → Response} {method : SFT.Physics.CapabilityValues.HeldLabel} {conditions : Value} {states_1 : List (State carrier)} {response_1 : State carrier → State carrier → Response} {method_1 : SFT.Physics.CapabilityValues.HeldLabel} {conditions_1 : Value} (h : Spectrum.mk states response method conditions = Spectrum.mk states_1 response_1 method_1 conditions_1) :
    states = states_1 ∧ response = response_1 ∧ method = method_1 ∧ conditions = conditions_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Spectrum.mk.inj_iff {carrier : Carrier} {states : List (State carrier)} {response : State carrier → State carrier → Response} {method : SFT.Physics.CapabilityValues.HeldLabel} {conditions : Value} {states_1 : List (State carrier)} {response_1 : State carrier → State carrier → Response} {method_1 : SFT.Physics.CapabilityValues.HeldLabel} {conditions_1 : Value} :
    Spectrum.mk states response method conditions = Spectrum.mk states_1 response_1 method_1 conditions_1 ↔ states = states_1 ∧ response = response_1 ∧ method = method_1 ∧ conditions = conditions_1 := by
  constructor
  · exact Spectrum.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl


def pattern {c : Carrier} (spectrum : Spectrum c) :=
 (transitions spectrum.states).map (fun p => (p,spectrum.response p.1 p.2))

theorem everyOrderedResponse {c : Carrier} (spectrum : Spectrum c) (before after : State c)
 (hb : before∈spectrum.states) (ha : after∈spectrum.states) (order : higher before after=true) :
 ((before,after),spectrum.response before after)∈pattern spectrum :=
 memMap _ _ _ ((transitionsComplete _ _ _).mpr ⟨hb,ha,order⟩)

theorem noInventedResponse {c : Carrier} (spectrum : Spectrum c) (row : (State c×State c)×Response)
 (held : row∈pattern spectrum) : ∃ before∈spectrum.states, ∃ after∈spectrum.states,
 higher before after=true ∧ ((before,after),spectrum.response before after)=row := by
 obtain ⟨pair,member,equal⟩ := memMapPreimage _ _ _ held
 have h := (transitionsComplete _ _ _).mp member
 exact ⟨pair.1,h.1,pair.2,h.2.1,h.2.2,equal⟩

def append {c : Carrier} (spectrum : Spectrum c) (state : State c) : Spectrum c :=
 {spectrum with states := spectrum.states++[state]}

theorem appendedTransitionExactly {c : Carrier} (spectrum : Spectrum c) (state before after : State c) :
 (before,after)∈transitions (append spectrum state).states ↔
 (before∈spectrum.states ∨ before=state) ∧ (after∈spectrum.states ∨ after=state) ∧ higher before after=true := by
 have member (x : State c) : x∈spectrum.states++[state] ↔ x∈spectrum.states ∨ x=state := by
  constructor
  · intro h
    cases memAppendCases x spectrum.states [state] h with
    | inl old => exact .inl old
    | inr fresh => cases fresh with
      | head => exact .inr rfl
      | tail _ impossible => cases impossible
  · intro h
    cases h with
    | inl old => exact memAppendLeft _ _ _ old
    | inr same => cases same; exact memAppendRight _ _ _ (.head [])
 constructor
 · intro h
   have p := (transitionsComplete _ _ _).mp h
   exact ⟨(member before).mp p.1,(member after).mp p.2.1,p.2.2⟩
 · intro h
   exact (transitionsComplete _ _ _).mpr ⟨(member before).mpr h.1,(member after).mpr h.2.1,h.2.2⟩

theorem priorPairRetained {c : Carrier} (spectrum : Spectrum c) (state before after : State c)
 (held : (before,after)∈transitions spectrum.states) :
 ((before,after),spectrum.response before after)∈pattern (append spectrum state) := by
 have h := (transitionsComplete _ _ _).mp held
 exact everyOrderedResponse _ _ _ (memAppendLeft _ _ _ h.1) (memAppendLeft _ _ _ h.2.1) h.2.2

theorem successorResponseUnchanged {c : Carrier} (spectrum : Spectrum c) (state before after : State c) :
 (append spectrum state).response before after=spectrum.response before after := rfl

theorem successorBoundary {c : Carrier} (spectrum : Spectrum c) (state : State c) :
 (append spectrum state).method=spectrum.method ∧ (append spectrum state).conditions=spectrum.conditions := ⟨rfl,rfl⟩

theorem firstOrderedPair {c : Carrier} (before after : State c) (order : higher before after=true) :
 transitions [before,after]=[(before,after)] := by
 change ([(before,before),(before,after),(after,before),(after,after)].filter
  (fun p => higher p.1 p.2))=[(before,after)]
 rw [List.filter_cons_of_neg (by rw [noSelfTransition]; intro h; cases h)]
 rw [List.filter_cons_of_pos (p := fun p : State c × State c => higher p.1 p.2) (a := (before,after)) order]
 rw [List.filter_cons_of_neg (by rw [noReverseAbsorption _ _ order]; intro h; cases h)]
 rw [List.filter_cons_of_neg (by rw [noSelfTransition]; intro h; cases h)]
 rfl

def base {c : Carrier} (before after : State c) (responses : State c → State c → Response)
 (method : SFT.Physics.CapabilityValues.HeldLabel) (conditions : Value) : Spectrum c :=
 ⟨[before,after],responses,method,conditions⟩

theorem firstResponse {c : Carrier} (before after : State c) (responses : State c → State c → Response)
 (method : SFT.Physics.CapabilityValues.HeldLabel) (conditions : Value) (order : higher before after=true) :
 pattern (base before after responses method conditions)=[((before,after),responses before after)] := by
 unfold pattern base
 rw [firstOrderedPair before after order]
 rfl

end SFT.Chemistry.UVVis
