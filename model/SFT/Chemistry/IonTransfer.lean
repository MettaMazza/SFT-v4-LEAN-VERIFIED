import SFT.Chemistry.ValenceMaximum
import SFT.Physics.FieldElectricDistinction
namespace SFT.Chemistry.IonTransfer
open SFT.Physics
abbrev Held := MechanicalLocation.Held
set_option genInjectivity false in
inductive Carrier where
 | atomic (atom : ElementIdentity.Atom)
 | molecular (first : ElementIdentity.Atom) (rest : List ElementIdentity.Atom) (identity : EntityIdentity.Record)

theorem Carrier.atomic.inj {atom atom_1 : SFT.Chemistry.ElementIdentity.Atom} (h : Carrier.atomic atom = Carrier.atomic atom_1) :
    atom = atom_1 := by
  cases h
  exact rfl

theorem Carrier.atomic.inj_iff {atom atom_1 : SFT.Chemistry.ElementIdentity.Atom} :
    Carrier.atomic atom = Carrier.atomic atom_1 ↔ atom = atom_1 := by
  constructor
  · exact Carrier.atomic.inj
  · rintro h0
    cases h0
    rfl

theorem Carrier.molecular.inj {first : SFT.Chemistry.ElementIdentity.Atom} {rest : List SFT.Chemistry.ElementIdentity.Atom} {identity : SFT.Chemistry.EntityIdentity.Record} {first_1 : SFT.Chemistry.ElementIdentity.Atom} {rest_1 : List SFT.Chemistry.ElementIdentity.Atom} {identity_1 : SFT.Chemistry.EntityIdentity.Record} (h : Carrier.molecular first rest identity = Carrier.molecular first_1 rest_1 identity_1) :
    first = first_1 ∧ rest = rest_1 ∧ identity = identity_1 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Carrier.molecular.inj_iff {first : SFT.Chemistry.ElementIdentity.Atom} {rest : List SFT.Chemistry.ElementIdentity.Atom} {identity : SFT.Chemistry.EntityIdentity.Record} {first_1 : SFT.Chemistry.ElementIdentity.Atom} {rest_1 : List SFT.Chemistry.ElementIdentity.Atom} {identity_1 : SFT.Chemistry.EntityIdentity.Record} :
    Carrier.molecular first rest identity = Carrier.molecular first_1 rest_1 identity_1 ↔ first = first_1 ∧ rest = rest_1 ∧ identity = identity_1 := by
  constructor
  · exact Carrier.molecular.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

inductive Side where
 | particle | boundary
inductive Direction where
 | incoming | outgoing
set_option genInjectivity false in
structure Transfer where
 held : Held
 direction : Direction
 sourceIdentity : String
 sourceTrace : SFT.Host.Canonical.Value

theorem Transfer.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : Transfer.mk x0 x1 x2 x3 = Transfer.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Transfer.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : Transfer.mk x0 x1 x2 x3 = Transfer.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact Transfer.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl


def edge (t : Transfer) : MechanicalConservation.Transfer Side Held :=
 match t.direction with
 | .incoming => ⟨.boundary,.particle,t.held,t.sourceIdentity,t.sourceTrace⟩
 | .outgoing => ⟨.particle,.boundary,t.held,t.sourceIdentity,t.sourceTrace⟩

def contribution (t : Transfer) : Held :=
 match t.direction with
 | .incoming => t.held
 | .outgoing => MechanicalLocation.opposite t.held

set_option genInjectivity false in
structure Counts where
 first : Nat
 second : Nat

theorem Counts.mk.inj {x0 x1 y0 y1} (h : Counts.mk x0 x1 = Counts.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem Counts.mk.inj_iff {x0 x1 y0 y1} : Counts.mk x0 x1 = Counts.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact Counts.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl


def add (counts : Counts) (held : Held) : Counts :=
 match held with
 | .first => ⟨counts.first+1,counts.second⟩
 | .second => ⟨counts.first,counts.second+1⟩

def account : Counts → List Transfer → Counts
 | counts, [] => counts
 | counts, t :: rest => account (add counts (contribution t)) rest

set_option genInjectivity false in
inductive Net where
 | neutral
 | charged (held : Held) (count : Nat) (positive : 0 < count)

theorem Net.charged.inj {held : Held} {count : Nat} {positive : 0 < count} {held_1 : Held} {count_1 : Nat} {positive_1 : 0 < count_1} (h : Net.charged held count positive = Net.charged held_1 count_1 positive_1) :
    held = held_1 ∧ count = count_1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem Net.charged.inj_iff {held : Held} {count : Nat} {positive : 0 < count} {held_1 : Held} {count_1 : Nat} {positive_1 : 0 < count_1} :
    Net.charged held count positive = Net.charged held_1 count_1 positive_1 ↔ held = held_1 ∧ count = count_1 := by
  constructor
  · exact Net.charged.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl


def net (counts : Counts) : Net :=
 if h : counts.second < counts.first then
  .charged .first (counts.first-counts.second) (SFT.Foundation.ExactCast.subtractPositive _ _ h)
 else if h : counts.first < counts.second then
  .charged .second (counts.second-counts.first) (SFT.Foundation.ExactCast.subtractPositive _ _ h)
 else .neutral

set_option genInjectivity false in
structure State where
 carrier : Carrier
 initial : Counts
 transfers : List Transfer

theorem State.mk.inj {x0 x1 x2 y0 y1 y2} (h : State.mk x0 x1 x2 = State.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem State.mk.inj_iff {x0 x1 x2 y0 y1 y2} : State.mk x0 x1 x2 = State.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact State.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


def charge (state : State) := net (account state.initial state.transfers)
def isIon (state : State) : Prop := charge state ≠ .neutral

def append (state : State) (transfer : Transfer) : State :=
 {state with transfers := state.transfers ++ [transfer]}

theorem accountAppend (counts : Counts) (history : List Transfer) (transfer : Transfer) :
 account counts (history ++ [transfer]) = add (account counts history) (contribution transfer) := by
 induction history generalizing counts with
 | nil => rfl
 | cons t rest ih => exact ih (add counts (contribution t))

theorem chargeSuccessor (state : State) (transfer : Transfer) :
 charge (append state transfer) = net (add (account state.initial state.transfers) (contribution transfer)) :=
 congrArg net (accountAppend _ _ _)

theorem carrierRetained (state : State) (transfer : Transfer) : (append state transfer).carrier = state.carrier := rfl

theorem priorTransfersRetained (state : State) (transfer prior : Transfer) (held : prior ∈ state.transfers) :
 prior ∈ (append state transfer).transfers := SFT.Foundation.Count.TraceDerivation.memAppendLeft _ _ _ held

theorem closedTransferConservation (history : List Transfer) :
 MechanicalConservation.outgoingSupport (history.map edge) = MechanicalConservation.incomingSupport (history.map edge) :=
 MechanicalConservation.completeConservation _

theorem transferredHeldRetained (transfer : Transfer) : (edge transfer).carrier = transfer.held := by
 cases transfer with
 | mk held direction source trace => cases direction <;> rfl

theorem incomingCount (counts : Counts) (transfer : Transfer) (direction : transfer.direction = .incoming) :
 add counts (contribution transfer) = add counts transfer.held := by
 unfold contribution
 rw [direction]

theorem outgoingCount (counts : Counts) (transfer : Transfer) (direction : transfer.direction = .outgoing) :
 add counts (contribution transfer) = add counts (MechanicalLocation.opposite transfer.held) := by
 unfold contribution
 rw [direction]

theorem neutralExactly (counts : Counts) : net counts = .neutral ↔ counts.first = counts.second := by
 unfold net
 split
 · rename_i h
   constructor
   · intro impossible; cases impossible
   · intro same; exact False.elim (Nat.ne_of_lt h same.symm)
 · rename_i first
   split
   · rename_i second
     constructor
     · intro impossible; cases impossible
     · intro same; exact False.elim (Nat.ne_of_lt second same)
   · rename_i second
     exact ⟨fun _ => Nat.le_antisymm (Nat.le_of_not_gt first) (Nat.le_of_not_gt second),fun _ => rfl⟩

theorem ionExactly (state : State) : isIon state ↔
 (account state.initial state.transfers).first ≠ (account state.initial state.transfers).second :=
 ⟨fun charged same => charged ((neutralExactly _).mpr same),
 fun different neutral => different ((neutralExactly _).mp neutral)⟩

theorem firstBase (carrier : Carrier) : isIon ⟨carrier,⟨1,0⟩,[]⟩ := by
 apply (ionExactly _).mpr
 intro impossible
 cases impossible

theorem secondBase (carrier : Carrier) : isIon ⟨carrier,⟨0,1⟩,[]⟩ := by
 apply (ionExactly _).mpr
 intro impossible
 cases impossible

theorem nuclearIdentityRetained (atom : ElementIdentity.Atom) (electrons : List String) :
 ElementIdentity.identity (ElementIdentity.changeElectrons atom electrons) = ElementIdentity.identity atom :=
 (ElementIdentity.electronIdentity _ _).symm

theorem positiveCharge (held : Held) (count : Nat) (positive : 0 < count) :
 (Net.charged held count positive) ≠ .neutral := by intro h; cases h
end SFT.Chemistry.IonTransfer
