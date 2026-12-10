import SFT.EngineeringTranslation.VacuumRecurrenceProtocolEntryWitnesses
import SFT.Host.Text
namespace SFT.EngineeringTranslation.VacuumRecurrenceProtocol
open VacuumRecurrenceProtocolEntryWitnesses

def protocol := "Fold-recurrence-mediated-half-One-work-cycle"
def upstream := ["SFT-PHYS-VACUUM-FOLD-RECURRENCE-WORK-CYCLE-096",
 "SFT-PHYS-VACUUM-RECURRENCE-CYCLE-BOUNDARY-097","SFT-ENG-VACUUM-BEAT-RESTORATION-PROTOCOL-002"]
def acceptance := ["both-one-sixth-structural-relations-resolved",
 "initial-final-cyclic-subsystem-indistinguishable-within-preregistered-uncertainty",
 "all-dimensional-input-output-loss-and-switching-carriers-closed","all-adverse-controls-retained"]
def resultClasses := ["favourable","adverse","absent","unresolved"]

def distinct : List String → Bool
 | [] => true
 | a::as => !(as.any (SFT.Host.Text.equal a)) && distinct as

theorem distinctFields :
 distinct required_states = true ∧ distinct independent_ledgers = true ∧
 distinct controls = true ∧ distinct stop_conditions = true ∧
 distinct acceptance = true ∧ distinct resultClasses = true := by
 repeat' first | constructor | rfl

-- A stop flag always blocks acceptance, including when all other conditions hold.
def eligible (stops criteria : List Bool) : Bool :=
 stops.length == stop_conditions.length && criteria.length == acceptance.length &&
 !(stops.any id) && criteria.all id

theorem stopBlocks (h : stops.any id = true) (criteria : List Bool) :
 eligible stops criteria = false := by
 unfold eligible
 rw [h]
 cases stops.length == stop_conditions.length <;>
   cases criteria.length == acceptance.length <;> rfl

theorem incomplete :
 eligible [] [true,true,true,true] = false ∧
 eligible (List.replicate 7 false) [true,true,true] = false ∧
 eligible (List.replicate 7 false) [true,false,true,true] = false ∧
 eligible (List.replicate 7 false) [true,true,true,true] = true := ⟨rfl,rfl,rfl,rfl⟩

theorem unperformed :
 status = "unperformed-until-source-custodied-apparatus-data-are-attached" := rfl
end SFT.EngineeringTranslation.VacuumRecurrenceProtocol
