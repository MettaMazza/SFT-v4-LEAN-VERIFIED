import SFT.Physics.CapabilityValues
namespace SFT.Chemistry.PolymerMaterialsHandoff
open SFT.Physics.CapabilityValues
def pairedLabel : HeldLabel := ⟨"polymer-handoff","complete-paired-records",rfl,rfl⟩
abbrev Result := HeldLabel × String × String
def result : Result := (pairedLabel,"chemistry","materials")
-- Original opaque record contents are retained at arbitrary types. The source
-- operation inspects only whether both record tuples are nonempty.
def handoff {α β : Type} (chemical : List α) (bulk : List β) : Except String Result :=
 if chemical.isEmpty || bulk.isEmpty then
 .error "polymer handoff requires complete paired records"
 else .ok result
theorem emptyChemicalRejected {α β : Type} (bulk : List β) :
 handoff ([] : List α) bulk=.error "polymer handoff requires complete paired records" := rfl
theorem emptyBulkRejected {α β : Type} (chemical : List α) :
 handoff chemical ([] : List β)=.error "polymer handoff requires complete paired records" := by
 cases chemical <;> rfl
theorem pairedAccepted {α β : Type} (c : α) (cs : List α) (b : β) (bs : List β) :
 handoff (c::cs) (b::bs)=.ok result := rfl
theorem acceptanceRequiresBoth {α β : Type} (chemical : List α) (bulk : List β)
 (accepted : handoff chemical bulk=.ok result) : chemical≠[] ∧ bulk≠[] := by
 cases chemical with
 | nil=>cases accepted
 | cons c cs=>
  cases bulk with
  | nil=>cases accepted
  | cons b bs=>
   constructor <;> intro h <;> cases h
theorem exactOwners : result.2=("chemistry","materials") := rfl
theorem originalHandoff : handoff ["architecture","phase"] ["strength","strain"] = .ok result := rfl
end SFT.Chemistry.PolymerMaterialsHandoff
