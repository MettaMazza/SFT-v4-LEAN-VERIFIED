import SFT.Chemistry.ProtonTransfer
namespace SFT.Chemistry.Amphoteric
open SFT.Foundation.Count.TraceDerivation
set_option genInjectivity false in
structure Raw where
 species : String
 donorEvent : ProtonTransfer.Transfer
 acceptorEvent : ProtonTransfer.Transfer

theorem Raw.mk.inj {x0 x1 x2 y0 y1 y2} (h : Raw.mk x0 x1 x2 = Raw.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Raw.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Raw.mk x0 x1 x2 = Raw.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Raw.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


def admit (raw : Raw) : Except String Raw :=
 if !SourceText.nonblank raw.species || decide (raw.donorEvent.raw.donor≠raw.species) ||
 decide (raw.acceptorEvent.raw.acceptor≠raw.species) then
 .error "an amphoteric record requires the same species in donor and acceptor roles"
 else .ok raw
set_option genInjectivity false in
structure Record where
 raw : Raw
 accepted : admit raw=.ok raw

theorem Record.mk.inj {raw : Raw} {accepted : admit raw = Except.ok raw} {raw_1 : Raw} {accepted_1 : admit raw_1 = Except.ok raw_1} (h : Record.mk raw accepted = Record.mk raw_1 accepted_1) :
    raw = raw_1 := by
  cases h
  exact rfl

theorem Record.mk.inj_iff {raw : Raw} {accepted : admit raw = Except.ok raw} {raw_1 : Raw} {accepted_1 : admit raw_1 = Except.ok raw_1} :
    Record.mk raw accepted = Record.mk raw_1 accepted_1 ↔ raw = raw_1 := by
  constructor
  · exact Record.mk.inj
  · rintro h0
    cases h0
    rfl


theorem donorIsSpecies (record : Record) : record.raw.donorEvent.raw.donor=record.raw.species := by
 by_cases same : record.raw.donorEvent.raw.donor=record.raw.species
 · exact same
 · have h := record.accepted
   unfold admit at h
   rw [decide_eq_true same] at h
   cases n : SourceText.nonblank record.raw.species <;> rw [n] at h <;> cases h

theorem acceptorIsSpecies (record : Record) : record.raw.acceptorEvent.raw.acceptor=record.raw.species := by
 by_cases same : record.raw.acceptorEvent.raw.acceptor=record.raw.species
 · exact same
 · have h := record.accepted
   unfold admit at h
   rw [decide_eq_true same] at h
   cases n : SourceText.nonblank record.raw.species <;>
    cases d : decide (record.raw.donorEvent.raw.donor≠record.raw.species) <;>
    rw [n,d] at h <;> cases h

def contexts (record : Record) := [record.raw.donorEvent,record.raw.acceptorEvent]
def Dual (species : String) (events : List ProtonTransfer.Transfer) :=
 (∃ event∈events, event.raw.donor=species) ∧ (∃ event∈events, event.raw.acceptor=species)
theorem bothRolesRealized (record : Record) : Dual record.raw.species (contexts record) :=
 ⟨⟨record.raw.donorEvent,.head _,donorIsSpecies record⟩,
  ⟨record.raw.acceptorEvent,.tail _ (.head []),acceptorIsSpecies record⟩⟩

theorem eventsDistinct (record : Record) : record.raw.donorEvent≠record.raw.acceptorEvent := by
 intro same
 have donor := donorIsSpecies record
 rw [same] at donor
 exact ProtonTransfer.endpointsDistinct record.raw.acceptorEvent (donor.trans (acceptorIsSpecies record).symm)

def append (events : List ProtonTransfer.Transfer) (event : ProtonTransfer.Transfer) := events++[event]
theorem priorContextRetained (events : List ProtonTransfer.Transfer) (event prior : ProtonTransfer.Transfer)
 (held : prior∈events) : prior∈append events event := memAppendLeft _ _ _ held
theorem dualityPreserved (species : String) (events : List ProtonTransfer.Transfer)
 (event : ProtonTransfer.Transfer) (dual : Dual species events) : Dual species (append events event) := by
 obtain ⟨⟨donor,heldD,roleD⟩,⟨acceptor,heldA,roleA⟩⟩ := dual
 exact ⟨⟨donor,priorContextRetained _ _ _ heldD,roleD⟩,⟨acceptor,priorContextRetained _ _ _ heldA,roleA⟩⟩
theorem closureRequiresBothRoles (species : String) (events : List ProtonTransfer.Transfer) :
 Dual species events ↔ (∃ donor∈events, donor.raw.donor=species) ∧
 (∃ acceptor∈events, acceptor.raw.acceptor=species) := Iff.rfl

theorem contextCarrierConserved (event : ProtonTransfer.Transfer) :
 (ProtonTransfer.input event.raw).1=(ProtonTransfer.output event.raw).1 := ProtonTransfer.carrierConserved event.raw

def secondProton : ProtonTransfer.HeldLabel := ⟨"proton-carrier","context-two-proton",rfl,rfl⟩
def originalDonor : ProtonTransfer.Transfer := ⟨⟨ConjugatePair.originalProton,"dual-role-species","context-one-acceptor"⟩,rfl⟩
def originalAcceptor : ProtonTransfer.Transfer := ⟨⟨secondProton,"context-two-donor","dual-role-species"⟩,rfl⟩
def originalRaw : Raw := ⟨"dual-role-species",originalDonor,originalAcceptor⟩
theorem originalAdmitted : admit originalRaw=.ok originalRaw := rfl
def original : Record := ⟨originalRaw,originalAdmitted⟩
theorem originalDual : Dual original.raw.species (contexts original) := bothRolesRealized original
theorem originalCounterpartiesDistinct : originalDonor.raw.acceptor≠originalAcceptor.raw.donor := by decide
end SFT.Chemistry.Amphoteric
