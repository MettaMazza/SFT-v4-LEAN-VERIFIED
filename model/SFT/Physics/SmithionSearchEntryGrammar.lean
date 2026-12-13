import SFT.Physics.SmithionSearchSignatures
import SFT.Foundation.CommonRefinement
namespace SFT.Physics.SmithionSearchEntryGrammar
open SFT.Foundation
set_option maxRecDepth 20000
set_option maxHeartbeats 20000000

inductive Predecessor where
  | rejected | admitted

def predecessorName : Predecessor → String
  | .rejected => "rewrite-or-bypass-predecessors"
  | .admitted => "retain-admitted-prime-sector-predecessors"

inductive Sector where
  | rejected | admitted

def sectorName : Sector → String
  | .rejected => "open-or-target-selected-sector"
  | .admitted => "generated-penta-hepta-boundary"

inductive Relation where
  | rejected | admitted

def relationName : Relation → String
  | .rejected => "free-phenotype-or-slope"
  | .admitted => "electromagnetically-dark-no-generated-nuclear-recoil-gravity-and-confining-jet-signatures"

inductive Carrier where
  | rejected | admitted

def carrierName : Carrier → String
  | .rejected => "massive-or-speed-fitted-carrier"
  | .admitted => "empty-mass-One-speed-carrier"

inductive Confinement where
  | rejected | admitted

def confinementName : Confinement → String
  | .rejected => "unbounded-width-or-unpaired-charge"
  | .admitted => "half-One-tube-and-complete-antipodes"

inductive Inventory where
  | rejected | admitted

def inventoryName : Inventory → String
  | .rejected => "mixed-category-or-open-inventory"
  | .admitted => "category-clean-finite-inventory"

inductive Measurement where
  | rejected | admitted

def measurementName : Measurement → String
  | .rejected => "target-selected-survivor"
  | .admitted => "formal-seal-before-observation"

inductive Extension where
  | rejected | admitted

def extensionName : Extension → String
  | .rejected => "free-extra-rule"
  | .admitted => "no-extra-rule"

set_option genInjectivity false in
structure Candidate where
  predecessor : Predecessor
  sector : Sector
  relation : Relation
  carrier : Carrier
  confinement : Confinement
  inventory : Inventory
  measurement : Measurement
  extension : Extension

theorem Candidate.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 y0 y1 y2 y3 y4 y5 y6 y7} (h : Candidate.mk x0 x1 x2 x3 x4 x5 x6 x7 = Candidate.mk y0 y1 y2 y3 y4 y5 y6 y7) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Candidate.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 y0 y1 y2 y3 y4 y5 y6 y7} : Candidate.mk x0 x1 x2 x3 x4 x5 x6 x7 = Candidate.mk y0 y1 y2 y3 y4 y5 y6 y7 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 := by
  constructor
  · exact Candidate.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    cases h7
    rfl


def sourceFields (c : Candidate) : List String := [predecessorName c.predecessor, sectorName c.sector, relationName c.relation, carrierName c.carrier, confinementName c.confinement, inventoryName c.inventory, measurementName c.measurement, extensionName c.extension]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "predecessor=" (predecessorName c.predecessor), SFT.Host.Text.append "sector=" (sectorName c.sector), SFT.Host.Text.append "relation=" (relationName c.relation), SFT.Host.Text.append "carrier=" (carrierName c.carrier), SFT.Host.Text.append "confinement=" (confinementName c.confinement), SFT.Host.Text.append "inventory=" (inventoryName c.inventory), SFT.Host.Text.append "measurement=" (measurementName c.measurement), SFT.Host.Text.append "extension=" (extensionName c.extension)]
def survivorId : String := "retain-admitted-prime-sector-predecessors__generated-penta-hepta-boundary__electromagnetically-dark-no-generated-nuclear-recoil-gravity-and-confining-jet-signatures__empty-mass-One-speed-carrier__half-One-tube-and-complete-antipodes__category-clean-finite-inventory__formal-seal-before-observation__no-extra-rule"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (predecessorName c.predecessor) "retain-admitted-prime-sector-predecessors" &&
  SFT.Host.Text.equal (sectorName c.sector) "generated-penta-hepta-boundary" &&
  SFT.Host.Text.equal (relationName c.relation) "electromagnetically-dark-no-generated-nuclear-recoil-gravity-and-confining-jet-signatures" &&
  SFT.Host.Text.equal (carrierName c.carrier) "empty-mass-One-speed-carrier" &&
  SFT.Host.Text.equal (confinementName c.confinement) "half-One-tube-and-complete-antipodes" &&
  SFT.Host.Text.equal (inventoryName c.inventory) "category-clean-finite-inventory" &&
  SFT.Host.Text.equal (measurementName c.measurement) "formal-seal-before-observation" &&
  SFT.Host.Text.equal (extensionName c.extension) "no-extra-rule"

def decisionReason (c : Candidate) : String :=
  if SFT.Host.Text.equal (predecessorName c.predecessor) "rewrite-or-bypass-predecessors" then "Bypassing predecessors severs the root-directed derivation." else
  if SFT.Host.Text.equal (sectorName c.sector) "open-or-target-selected-sector" then "An open or target-selected sector is a free choice." else
  if SFT.Host.Text.equal (relationName c.relation) "free-phenotype-or-slope" then "A free phenotype or slope is a parameter." else
  if SFT.Host.Text.equal (carrierName c.carrier) "massive-or-speed-fitted-carrier" then "A fitted mass or speed imports an unforced magnitude." else
  if SFT.Host.Text.equal (confinementName c.confinement) "unbounded-width-or-unpaired-charge" then "Unbounded width or an unpaired charge does not close the fibre." else
  if SFT.Host.Text.equal (inventoryName c.inventory) "mixed-category-or-open-inventory" then "Mixed counting or an open list cannot certify completeness." else
  if SFT.Host.Text.equal (measurementName c.measurement) "target-selected-survivor" then "Target selection is fitting." else
  if SFT.Host.Text.equal (extensionName c.extension) "free-extra-rule" then "An exception is an unforced parameter." else
  "For both penta and hepta Smithions, the complete new-sector singlet has an empty-One electromagnetic-charge record and no generated cross-fibre carrier for an ordinary nuclear-recoil interaction. Universal gravitational response remains at the One. If produced in a sufficiently energetic interaction, sector-five and sector-seven carriers form distinct confining classes with 24 and 48 mediator states, neutral 5- and 7-constituent bound states and a lightest neutral missing-carrier record. These are exact search classes; no cross section, threshold, rate or discovery is claimed without an apparatus successor."

def generationRule : String := "Generate the complete eight-axis product for each new sector's fibre, interaction carrier, confinement, category-clean signature inventory, measurement direction and extension."
def grammarBoundary : String := "Both new sectors, their complete neutral singlets, all admitted cross-fibre carrier records, universal gravitational response, 24/48 carrier jet classes, the lightest neutral relic record and all 256 structural alternatives."

def candidates : List Candidate :=
  ([Predecessor.rejected,Predecessor.admitted]).flatMap fun predecessor =>
  ([Sector.rejected,Sector.admitted]).flatMap fun sector =>
  ([Relation.rejected,Relation.admitted]).flatMap fun relation =>
  ([Carrier.rejected,Carrier.admitted]).flatMap fun carrier =>
  ([Confinement.rejected,Confinement.admitted]).flatMap fun confinement =>
  ([Inventory.rejected,Inventory.admitted]).flatMap fun inventory =>
  ([Measurement.rejected,Measurement.admitted]).flatMap fun measurement =>
  ([Extension.rejected,Extension.admitted]).map fun extension =>
  ⟨predecessor,sector,relation,carrier,confinement,inventory,measurement,extension⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk predecessor sector relation carrier confinement inventory measurement extension =>
    have hpredecessor : predecessor ∈ [Predecessor.rejected,Predecessor.admitted] := by
      cases predecessor <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hsector : sector ∈ [Sector.rejected,Sector.admitted] := by
      cases sector <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hrelation : relation ∈ [Relation.rejected,Relation.admitted] := by
      cases relation <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcarrier : carrier ∈ [Carrier.rejected,Carrier.admitted] := by
      cases carrier <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hconfinement : confinement ∈ [Confinement.rejected,Confinement.admitted] := by
      cases confinement <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hinventory : inventory ∈ [Inventory.rejected,Inventory.admitted] := by
      cases inventory <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hmeasurement : measurement ∈ [Measurement.rejected,Measurement.admitted] := by
      cases measurement <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hextension : extension ∈ [Extension.rejected,Extension.admitted] := by
      cases extension <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ predecessor _ hpredecessor
    apply CommonRefinement.memFlatMap _ _ sector _ hsector
    apply CommonRefinement.memFlatMap _ _ relation _ hrelation
    apply CommonRefinement.memFlatMap _ _ carrier _ hcarrier
    apply CommonRefinement.memFlatMap _ _ confinement _ hconfinement
    apply CommonRefinement.memFlatMap _ _ inventory _ hinventory
    apply CommonRefinement.memFlatMap _ _ measurement _ hmeasurement
    exact Count.TraceDerivation.memMap _ extension _ hextension

theorem sourceDecisionBlock0000 (confinement : Confinement) (inventory : Inventory) (measurement : Measurement) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,confinement,inventory,measurement,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,confinement,inventory,measurement,extension⟩ := by
 cases confinement <;> cases inventory <;> cases measurement <;> cases extension <;> rfl

theorem sourceDecisionBlock0001 (confinement : Confinement) (inventory : Inventory) (measurement : Measurement) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,confinement,inventory,measurement,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,confinement,inventory,measurement,extension⟩ := by
 cases confinement <;> cases inventory <;> cases measurement <;> cases extension <;> rfl

theorem sourceDecisionBlock0010 (confinement : Confinement) (inventory : Inventory) (measurement : Measurement) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,confinement,inventory,measurement,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,confinement,inventory,measurement,extension⟩ := by
 cases confinement <;> cases inventory <;> cases measurement <;> cases extension <;> rfl

theorem sourceDecisionBlock0011 (confinement : Confinement) (inventory : Inventory) (measurement : Measurement) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,confinement,inventory,measurement,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,confinement,inventory,measurement,extension⟩ := by
 cases confinement <;> cases inventory <;> cases measurement <;> cases extension <;> rfl

theorem sourceDecisionBlock0100 (confinement : Confinement) (inventory : Inventory) (measurement : Measurement) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,confinement,inventory,measurement,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,confinement,inventory,measurement,extension⟩ := by
 cases confinement <;> cases inventory <;> cases measurement <;> cases extension <;> rfl

theorem sourceDecisionBlock0101 (confinement : Confinement) (inventory : Inventory) (measurement : Measurement) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,confinement,inventory,measurement,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,confinement,inventory,measurement,extension⟩ := by
 cases confinement <;> cases inventory <;> cases measurement <;> cases extension <;> rfl

theorem sourceDecisionBlock0110 (confinement : Confinement) (inventory : Inventory) (measurement : Measurement) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,confinement,inventory,measurement,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,confinement,inventory,measurement,extension⟩ := by
 cases confinement <;> cases inventory <;> cases measurement <;> cases extension <;> rfl

theorem sourceDecisionBlock0111 (confinement : Confinement) (inventory : Inventory) (measurement : Measurement) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,confinement,inventory,measurement,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,confinement,inventory,measurement,extension⟩ := by
 cases confinement <;> cases inventory <;> cases measurement <;> cases extension <;> rfl

theorem sourceDecisionBlock1000 (confinement : Confinement) (inventory : Inventory) (measurement : Measurement) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,confinement,inventory,measurement,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,confinement,inventory,measurement,extension⟩ := by
 cases confinement <;> cases inventory <;> cases measurement <;> cases extension <;> rfl

theorem sourceDecisionBlock1001 (confinement : Confinement) (inventory : Inventory) (measurement : Measurement) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,confinement,inventory,measurement,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,confinement,inventory,measurement,extension⟩ := by
 cases confinement <;> cases inventory <;> cases measurement <;> cases extension <;> rfl

theorem sourceDecisionBlock1010 (confinement : Confinement) (inventory : Inventory) (measurement : Measurement) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,confinement,inventory,measurement,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,confinement,inventory,measurement,extension⟩ := by
 cases confinement <;> cases inventory <;> cases measurement <;> cases extension <;> rfl

theorem sourceDecisionBlock1011 (confinement : Confinement) (inventory : Inventory) (measurement : Measurement) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,confinement,inventory,measurement,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,confinement,inventory,measurement,extension⟩ := by
 cases confinement <;> cases inventory <;> cases measurement <;> cases extension <;> rfl

theorem sourceDecisionBlock1100 (confinement : Confinement) (inventory : Inventory) (measurement : Measurement) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,confinement,inventory,measurement,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,confinement,inventory,measurement,extension⟩ := by
 cases confinement <;> cases inventory <;> cases measurement <;> cases extension <;> rfl

theorem sourceDecisionBlock1101 (confinement : Confinement) (inventory : Inventory) (measurement : Measurement) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,confinement,inventory,measurement,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,confinement,inventory,measurement,extension⟩ := by
 cases confinement <;> cases inventory <;> cases measurement <;> cases extension <;> rfl

theorem sourceDecisionBlock1110 (confinement : Confinement) (inventory : Inventory) (measurement : Measurement) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,confinement,inventory,measurement,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,confinement,inventory,measurement,extension⟩ := by
 cases confinement <;> cases inventory <;> cases measurement <;> cases extension <;> rfl

theorem sourceDecisionBlock1111 (confinement : Confinement) (inventory : Inventory) (measurement : Measurement) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,confinement,inventory,measurement,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,confinement,inventory,measurement,extension⟩ := by
 cases confinement <;> cases inventory <;> cases measurement <;> cases extension <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk predecessor sector relation carrier confinement inventory measurement extension =>
  cases predecessor <;> cases sector <;> cases relation <;> cases carrier
  · exact sourceDecisionBlock0000 confinement inventory measurement extension
  · exact sourceDecisionBlock0001 confinement inventory measurement extension
  · exact sourceDecisionBlock0010 confinement inventory measurement extension
  · exact sourceDecisionBlock0011 confinement inventory measurement extension
  · exact sourceDecisionBlock0100 confinement inventory measurement extension
  · exact sourceDecisionBlock0101 confinement inventory measurement extension
  · exact sourceDecisionBlock0110 confinement inventory measurement extension
  · exact sourceDecisionBlock0111 confinement inventory measurement extension
  · exact sourceDecisionBlock1000 confinement inventory measurement extension
  · exact sourceDecisionBlock1001 confinement inventory measurement extension
  · exact sourceDecisionBlock1010 confinement inventory measurement extension
  · exact sourceDecisionBlock1011 confinement inventory measurement extension
  · exact sourceDecisionBlock1100 confinement inventory measurement extension
  · exact sourceDecisionBlock1101 confinement inventory measurement extension
  · exact sourceDecisionBlock1110 confinement inventory measurement extension
  · exact sourceDecisionBlock1111 confinement inventory measurement extension

theorem predecessorCriterion (value : Predecessor) : SFT.Host.Text.equal (predecessorName value) "retain-admitted-prime-sector-predecessors" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem sectorCriterion (value : Sector) : SFT.Host.Text.equal (sectorName value) "generated-penta-hepta-boundary" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem relationCriterion (value : Relation) : SFT.Host.Text.equal (relationName value) "electromagnetically-dark-no-generated-nuclear-recoil-gravity-and-confining-jet-signatures" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem carrierCriterion (value : Carrier) : SFT.Host.Text.equal (carrierName value) "empty-mass-One-speed-carrier" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem confinementCriterion (value : Confinement) : SFT.Host.Text.equal (confinementName value) "half-One-tube-and-complete-antipodes" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem inventoryCriterion (value : Inventory) : SFT.Host.Text.equal (inventoryName value) "category-clean-finite-inventory" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem measurementCriterion (value : Measurement) : SFT.Host.Text.equal (measurementName value) "formal-seal-before-observation" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem extensionCriterion (value : Extension) : SFT.Host.Text.equal (extensionName value) "no-extra-rule" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [predecessorCriterion, sectorCriterion, relationCriterion, carrierCriterion, confinementCriterion, inventoryCriterion, measurementCriterion, extensionCriterion]
  cases c with
  | mk predecessor sector relation carrier confinement inventory measurement extension =>
    cases predecessor <;> cases sector <;> cases relation <;> cases carrier <;> cases confinement <;> cases inventory <;> cases measurement <;> cases extension
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.predecessor = .admitted ∧ c.sector = .admitted ∧ c.relation = .admitted ∧ c.carrier = .admitted ∧ c.confinement = .admitted ∧ c.inventory = .admitted ∧ c.measurement = .admitted ∧ c.extension = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk predecessor sector relation carrier confinement inventory measurement extension =>
      obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩ := h
      cases h0; cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7
      rfl

theorem predecessor_rejected_rejected (c : Candidate) (h : c.predecessor = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.predecessor eq
    rw [h] at field
    cases field

theorem sector_rejected_rejected (c : Candidate) (h : c.sector = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.sector eq
    rw [h] at field
    cases field

theorem relation_rejected_rejected (c : Candidate) (h : c.relation = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.relation eq
    rw [h] at field
    cases field

theorem carrier_rejected_rejected (c : Candidate) (h : c.carrier = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.carrier eq
    rw [h] at field
    cases field

theorem confinement_rejected_rejected (c : Candidate) (h : c.confinement = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.confinement eq
    rw [h] at field
    cases field

theorem inventory_rejected_rejected (c : Candidate) (h : c.inventory = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.inventory eq
    rw [h] at field
    cases field

theorem measurement_rejected_rejected (c : Candidate) (h : c.measurement = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.measurement eq
    rw [h] at field
    cases field

theorem extension_rejected_rejected (c : Candidate) (h : c.extension = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.extension eq
    rw [h] at field
    cases field

end SFT.Physics.SmithionSearchEntryGrammar
