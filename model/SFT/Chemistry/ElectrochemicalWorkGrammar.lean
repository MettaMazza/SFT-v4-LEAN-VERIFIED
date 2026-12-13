import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.ElectrochemicalWorkGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Custody where
  | rejected | admitted

def custodyName : Custody → String
  | .rejected => "anonymous-energy-number"
  | .admitted => "complete-cell-chemical-electrical-custody"

inductive Carrier where
  | rejected | admitted

def carrierName : Carrier → String
  | .rejected => "uncounted-charge"
  | .admitted => "positive-counted-transfer-carriers"

inductive Potential where
  | rejected | admitted

def potentialName : Potential → String
  | .rejected => "signed-voltage-premise"
  | .admitted => "positive-potential-separation-with-held-direction"

inductive Composition where
  | rejected | admitted

def compositionName : Composition → String
  | .rejected => "free-energy-postulate"
  | .admitted => "exact-carrier-potential-product"

inductive Direction where
  | rejected | admitted

def directionName : Direction → String
  | .rejected => "unoriented-work"
  | .admitted => "held-work-reaction-correspondence"

inductive Equilibrium where
  | rejected | admitted

def equilibriumName : Equilibrium → String
  | .rejected => "numerical-zero-work"
  | .admitted => "structural-EmptyOne-equilibrium"

inductive Record where
  | rejected | admitted

def recordName : Record → String
  | .rejected => "selected-cell-result"
  | .admitted => "complete-cell-work-equilibrium-vector"

inductive Reverse where
  | rejected | admitted

def reverseName : Reverse → String
  | .rejected => "irreversible-sign-change"
  | .admitted => "exact-path-reversal-preserves-positive-work"

set_option genInjectivity false in
structure Candidate where
  custody : Custody
  carrier : Carrier
  potential : Potential
  composition : Composition
  direction : Direction
  equilibrium : Equilibrium
  record : Record
  reverse : Reverse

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


def sourceFields (c : Candidate) : List String := [custodyName c.custody, carrierName c.carrier, potentialName c.potential, compositionName c.composition, directionName c.direction, equilibriumName c.equilibrium, recordName c.record, reverseName c.reverse]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "custody=" (custodyName c.custody), SFT.Host.Text.append "carrier=" (carrierName c.carrier), SFT.Host.Text.append "potential=" (potentialName c.potential), SFT.Host.Text.append "composition=" (compositionName c.composition), SFT.Host.Text.append "direction=" (directionName c.direction), SFT.Host.Text.append "equilibrium=" (equilibriumName c.equilibrium), SFT.Host.Text.append "record=" (recordName c.record), SFT.Host.Text.append "reverse=" (reverseName c.reverse)]
def survivorId : String := "complete-cell-chemical-electrical-custody__positive-counted-transfer-carriers__positive-potential-separation-with-held-direction__exact-carrier-potential-product__held-work-reaction-correspondence__structural-EmptyOne-equilibrium__complete-cell-work-equilibrium-vector__exact-path-reversal-preserves-positive-work"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (custodyName c.custody) "complete-cell-chemical-electrical-custody" &&
  SFT.Host.Text.equal (carrierName c.carrier) "positive-counted-transfer-carriers" &&
  SFT.Host.Text.equal (potentialName c.potential) "positive-potential-separation-with-held-direction" &&
  SFT.Host.Text.equal (compositionName c.composition) "exact-carrier-potential-product" &&
  SFT.Host.Text.equal (directionName c.direction) "held-work-reaction-correspondence" &&
  SFT.Host.Text.equal (equilibriumName c.equilibrium) "structural-EmptyOne-equilibrium" &&
  SFT.Host.Text.equal (recordName c.record) "complete-cell-work-equilibrium-vector" &&
  SFT.Host.Text.equal (reverseName c.reverse) "exact-path-reversal-preserves-positive-work"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (custodyName c.custody) "complete-cell-chemical-electrical-custody") then "An anonymous energy loses its reaction and cell." else
  if !(SFT.Host.Text.equal (carrierName c.carrier) "positive-counted-transfer-carriers") then "Uncounted charge cannot establish chemical work." else
  if !(SFT.Host.Text.equal (potentialName c.potential) "positive-potential-separation-with-held-direction") then "A signed voltage imports negative proof magnitude." else
  if !(SFT.Host.Text.equal (compositionName c.composition) "exact-carrier-potential-product") then "A named free-energy formula does not derive work custody." else
  if !(SFT.Host.Text.equal (directionName c.direction) "held-work-reaction-correspondence") then "Unoriented work cannot determine the reaction path." else
  if !(SFT.Host.Text.equal (equilibriumName c.equilibrium) "structural-EmptyOne-equilibrium") then "Numerical zero is not a native proof magnitude." else
  if !(SFT.Host.Text.equal (recordName c.record) "complete-cell-work-equilibrium-vector") then "A selected result can hide conditions and uncertainty." else
  if !(SFT.Host.Text.equal (reverseName c.reverse) "exact-path-reversal-preserves-positive-work") then "A sign change cannot reconstruct both transfer paths." else
  "complete-cell-chemical-electrical-custody__positive-counted-transfer-carriers__positive-potential-separation-with-held-direction__exact-carrier-potential-product__held-work-reaction-correspondence__structural-EmptyOne-equilibrium__complete-cell-work-equilibrium-vector__exact-path-reversal-preserves-positive-work"

def generationRule : String := "Generate the literal product of eight registered electrochemical-work decisions."
def grammarBoundary : String := "Eight dimensions exhaust custody, carrier, potential, composition, direction, equilibrium, record and reversal."

def candidates : List Candidate :=
  ([Custody.rejected,Custody.admitted]).flatMap fun custody =>
  ([Carrier.rejected,Carrier.admitted]).flatMap fun carrier =>
  ([Potential.rejected,Potential.admitted]).flatMap fun potential =>
  ([Composition.rejected,Composition.admitted]).flatMap fun composition =>
  ([Direction.rejected,Direction.admitted]).flatMap fun direction =>
  ([Equilibrium.rejected,Equilibrium.admitted]).flatMap fun equilibrium =>
  ([Record.rejected,Record.admitted]).flatMap fun record =>
  ([Reverse.rejected,Reverse.admitted]).map fun reverse =>
  ⟨custody,carrier,potential,composition,direction,equilibrium,record,reverse⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk custody carrier potential composition direction equilibrium record reverse =>
    have hcustody : custody ∈ [Custody.rejected,Custody.admitted] := by
      cases custody <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcarrier : carrier ∈ [Carrier.rejected,Carrier.admitted] := by
      cases carrier <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hpotential : potential ∈ [Potential.rejected,Potential.admitted] := by
      cases potential <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcomposition : composition ∈ [Composition.rejected,Composition.admitted] := by
      cases composition <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hdirection : direction ∈ [Direction.rejected,Direction.admitted] := by
      cases direction <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hequilibrium : equilibrium ∈ [Equilibrium.rejected,Equilibrium.admitted] := by
      cases equilibrium <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hrecord : record ∈ [Record.rejected,Record.admitted] := by
      cases record <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hreverse : reverse ∈ [Reverse.rejected,Reverse.admitted] := by
      cases reverse <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ custody _ hcustody
    apply CommonRefinement.memFlatMap _ _ carrier _ hcarrier
    apply CommonRefinement.memFlatMap _ _ potential _ hpotential
    apply CommonRefinement.memFlatMap _ _ composition _ hcomposition
    apply CommonRefinement.memFlatMap _ _ direction _ hdirection
    apply CommonRefinement.memFlatMap _ _ equilibrium _ hequilibrium
    apply CommonRefinement.memFlatMap _ _ record _ hrecord
    exact Count.TraceDerivation.memMap _ reverse _ hreverse

theorem sourceDecisionBlock0000 (direction : Direction) (equilibrium : Equilibrium) (record : Record) (reverse : Reverse) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,direction,equilibrium,record,reverse⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,direction,equilibrium,record,reverse⟩ := by
 cases direction <;> cases equilibrium <;> cases record <;> cases reverse <;> rfl

theorem sourceDecisionBlock0001 (direction : Direction) (equilibrium : Equilibrium) (record : Record) (reverse : Reverse) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,direction,equilibrium,record,reverse⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,direction,equilibrium,record,reverse⟩ := by
 cases direction <;> cases equilibrium <;> cases record <;> cases reverse <;> rfl

theorem sourceDecisionBlock0010 (direction : Direction) (equilibrium : Equilibrium) (record : Record) (reverse : Reverse) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,direction,equilibrium,record,reverse⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,direction,equilibrium,record,reverse⟩ := by
 cases direction <;> cases equilibrium <;> cases record <;> cases reverse <;> rfl

theorem sourceDecisionBlock0011 (direction : Direction) (equilibrium : Equilibrium) (record : Record) (reverse : Reverse) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,direction,equilibrium,record,reverse⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,direction,equilibrium,record,reverse⟩ := by
 cases direction <;> cases equilibrium <;> cases record <;> cases reverse <;> rfl

theorem sourceDecisionBlock0100 (direction : Direction) (equilibrium : Equilibrium) (record : Record) (reverse : Reverse) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,direction,equilibrium,record,reverse⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,direction,equilibrium,record,reverse⟩ := by
 cases direction <;> cases equilibrium <;> cases record <;> cases reverse <;> rfl

theorem sourceDecisionBlock0101 (direction : Direction) (equilibrium : Equilibrium) (record : Record) (reverse : Reverse) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,direction,equilibrium,record,reverse⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,direction,equilibrium,record,reverse⟩ := by
 cases direction <;> cases equilibrium <;> cases record <;> cases reverse <;> rfl

theorem sourceDecisionBlock0110 (direction : Direction) (equilibrium : Equilibrium) (record : Record) (reverse : Reverse) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,direction,equilibrium,record,reverse⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,direction,equilibrium,record,reverse⟩ := by
 cases direction <;> cases equilibrium <;> cases record <;> cases reverse <;> rfl

theorem sourceDecisionBlock0111 (direction : Direction) (equilibrium : Equilibrium) (record : Record) (reverse : Reverse) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,direction,equilibrium,record,reverse⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,direction,equilibrium,record,reverse⟩ := by
 cases direction <;> cases equilibrium <;> cases record <;> cases reverse <;> rfl

theorem sourceDecisionBlock1000 (direction : Direction) (equilibrium : Equilibrium) (record : Record) (reverse : Reverse) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,direction,equilibrium,record,reverse⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,direction,equilibrium,record,reverse⟩ := by
 cases direction <;> cases equilibrium <;> cases record <;> cases reverse <;> rfl

theorem sourceDecisionBlock1001 (direction : Direction) (equilibrium : Equilibrium) (record : Record) (reverse : Reverse) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,direction,equilibrium,record,reverse⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,direction,equilibrium,record,reverse⟩ := by
 cases direction <;> cases equilibrium <;> cases record <;> cases reverse <;> rfl

theorem sourceDecisionBlock1010 (direction : Direction) (equilibrium : Equilibrium) (record : Record) (reverse : Reverse) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,direction,equilibrium,record,reverse⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,direction,equilibrium,record,reverse⟩ := by
 cases direction <;> cases equilibrium <;> cases record <;> cases reverse <;> rfl

theorem sourceDecisionBlock1011 (direction : Direction) (equilibrium : Equilibrium) (record : Record) (reverse : Reverse) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,direction,equilibrium,record,reverse⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,direction,equilibrium,record,reverse⟩ := by
 cases direction <;> cases equilibrium <;> cases record <;> cases reverse <;> rfl

theorem sourceDecisionBlock1100 (direction : Direction) (equilibrium : Equilibrium) (record : Record) (reverse : Reverse) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,direction,equilibrium,record,reverse⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,direction,equilibrium,record,reverse⟩ := by
 cases direction <;> cases equilibrium <;> cases record <;> cases reverse <;> rfl

theorem sourceDecisionBlock1101 (direction : Direction) (equilibrium : Equilibrium) (record : Record) (reverse : Reverse) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,direction,equilibrium,record,reverse⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,direction,equilibrium,record,reverse⟩ := by
 cases direction <;> cases equilibrium <;> cases record <;> cases reverse <;> rfl

theorem sourceDecisionBlock1110 (direction : Direction) (equilibrium : Equilibrium) (record : Record) (reverse : Reverse) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,direction,equilibrium,record,reverse⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,direction,equilibrium,record,reverse⟩ := by
 cases direction <;> cases equilibrium <;> cases record <;> cases reverse <;> rfl

theorem sourceDecisionBlock1111 (direction : Direction) (equilibrium : Equilibrium) (record : Record) (reverse : Reverse) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,direction,equilibrium,record,reverse⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,direction,equilibrium,record,reverse⟩ := by
 cases direction <;> cases equilibrium <;> cases record <;> cases reverse <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk custody carrier potential composition direction equilibrium record reverse =>
  cases custody <;> cases carrier <;> cases potential <;> cases composition
  · exact sourceDecisionBlock0000 direction equilibrium record reverse
  · exact sourceDecisionBlock0001 direction equilibrium record reverse
  · exact sourceDecisionBlock0010 direction equilibrium record reverse
  · exact sourceDecisionBlock0011 direction equilibrium record reverse
  · exact sourceDecisionBlock0100 direction equilibrium record reverse
  · exact sourceDecisionBlock0101 direction equilibrium record reverse
  · exact sourceDecisionBlock0110 direction equilibrium record reverse
  · exact sourceDecisionBlock0111 direction equilibrium record reverse
  · exact sourceDecisionBlock1000 direction equilibrium record reverse
  · exact sourceDecisionBlock1001 direction equilibrium record reverse
  · exact sourceDecisionBlock1010 direction equilibrium record reverse
  · exact sourceDecisionBlock1011 direction equilibrium record reverse
  · exact sourceDecisionBlock1100 direction equilibrium record reverse
  · exact sourceDecisionBlock1101 direction equilibrium record reverse
  · exact sourceDecisionBlock1110 direction equilibrium record reverse
  · exact sourceDecisionBlock1111 direction equilibrium record reverse

theorem custodyCriterion (value : Custody) : SFT.Host.Text.equal (custodyName value) "complete-cell-chemical-electrical-custody" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem carrierCriterion (value : Carrier) : SFT.Host.Text.equal (carrierName value) "positive-counted-transfer-carriers" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem potentialCriterion (value : Potential) : SFT.Host.Text.equal (potentialName value) "positive-potential-separation-with-held-direction" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem compositionCriterion (value : Composition) : SFT.Host.Text.equal (compositionName value) "exact-carrier-potential-product" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem directionCriterion (value : Direction) : SFT.Host.Text.equal (directionName value) "held-work-reaction-correspondence" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem equilibriumCriterion (value : Equilibrium) : SFT.Host.Text.equal (equilibriumName value) "structural-EmptyOne-equilibrium" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem recordCriterion (value : Record) : SFT.Host.Text.equal (recordName value) "complete-cell-work-equilibrium-vector" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem reverseCriterion (value : Reverse) : SFT.Host.Text.equal (reverseName value) "exact-path-reversal-preserves-positive-work" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [custodyCriterion, carrierCriterion, potentialCriterion, compositionCriterion, directionCriterion, equilibriumCriterion, recordCriterion, reverseCriterion]
  cases c with
  | mk custody carrier potential composition direction equilibrium record reverse =>
    cases custody <;> cases carrier <;> cases potential <;> cases composition <;> cases direction <;> cases equilibrium <;> cases record <;> cases reverse
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.custody = .admitted ∧ c.carrier = .admitted ∧ c.potential = .admitted ∧ c.composition = .admitted ∧ c.direction = .admitted ∧ c.equilibrium = .admitted ∧ c.record = .admitted ∧ c.reverse = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk custody carrier potential composition direction equilibrium record reverse =>
      obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩ := h
      cases h0; cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7
      rfl

theorem custody_rejected_rejected (c : Candidate) (h : c.custody = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.custody eq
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

theorem potential_rejected_rejected (c : Candidate) (h : c.potential = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.potential eq
    rw [h] at field
    cases field

theorem composition_rejected_rejected (c : Candidate) (h : c.composition = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.composition eq
    rw [h] at field
    cases field

theorem direction_rejected_rejected (c : Candidate) (h : c.direction = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.direction eq
    rw [h] at field
    cases field

theorem equilibrium_rejected_rejected (c : Candidate) (h : c.equilibrium = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.equilibrium eq
    rw [h] at field
    cases field

theorem record_rejected_rejected (c : Candidate) (h : c.record = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.record eq
    rw [h] at field
    cases field

theorem reverse_rejected_rejected (c : Candidate) (h : c.reverse = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.reverse eq
    rw [h] at field
    cases field

end SFT.Chemistry.ElectrochemicalWorkGrammar
