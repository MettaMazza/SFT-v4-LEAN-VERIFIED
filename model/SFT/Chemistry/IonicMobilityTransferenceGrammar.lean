import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.IonicMobilityTransferenceGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Identity where
  | rejected | admitted

def identityName : Identity → String
  | .rejected => "anonymous-mobile-charge"
  | .admitted => "complete-held-ionic-species-identity"

inductive Direction where
  | rejected | admitted

def directionName : Direction → String
  | .rejected => "signed-mobility"
  | .admitted => "held-species-mobility-direction"

inductive Mobility where
  | rejected | admitted

def mobilityName : Mobility → String
  | .rejected => "continuum-velocity-field-quotient"
  | .admitted => "exact-traversal-per-carrier-resource-ratio"

inductive Composition where
  | rejected | admitted

def compositionName : Composition → String
  | .rejected => "isolated-ion-answer"
  | .admitted => "common-composition-condition-path"

inductive Partition where
  | rejected | admitted

def partitionName : Partition → String
  | .rejected => "independent-fitted-transport-numbers"
  | .admitted => "exact-species-contribution-partition"

inductive Whole where
  | rejected | admitted

def wholeName : Whole → String
  | .rejected => "approximately-normalized-sum"
  | .admitted => "transference-parts-sum-exactly-to-One"

inductive Absence where
  | rejected | admitted

def absenceName : Absence → String
  | .rejected => "numerical-zero-absent-ion"
  | .admitted => "structural-EmptyOne-absent-species"

inductive Record where
  | rejected | admitted

def recordName : Record → String
  | .rejected => "selected-transport-number"
  | .admitted => "complete-mobility-transference-vector"

set_option genInjectivity false in
structure Candidate where
  identity : Identity
  direction : Direction
  mobility : Mobility
  composition : Composition
  partition : Partition
  whole : Whole
  absence : Absence
  record : Record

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


def sourceFields (c : Candidate) : List String := [identityName c.identity, directionName c.direction, mobilityName c.mobility, compositionName c.composition, partitionName c.partition, wholeName c.whole, absenceName c.absence, recordName c.record]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "identity=" (identityName c.identity), SFT.Host.Text.append "direction=" (directionName c.direction), SFT.Host.Text.append "mobility=" (mobilityName c.mobility), SFT.Host.Text.append "composition=" (compositionName c.composition), SFT.Host.Text.append "partition=" (partitionName c.partition), SFT.Host.Text.append "whole=" (wholeName c.whole), SFT.Host.Text.append "absence=" (absenceName c.absence), SFT.Host.Text.append "record=" (recordName c.record)]
def survivorId : String := "complete-held-ionic-species-identity__held-species-mobility-direction__exact-traversal-per-carrier-resource-ratio__common-composition-condition-path__exact-species-contribution-partition__transference-parts-sum-exactly-to-One__structural-EmptyOne-absent-species__complete-mobility-transference-vector"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (identityName c.identity) "complete-held-ionic-species-identity" &&
  SFT.Host.Text.equal (directionName c.direction) "held-species-mobility-direction" &&
  SFT.Host.Text.equal (mobilityName c.mobility) "exact-traversal-per-carrier-resource-ratio" &&
  SFT.Host.Text.equal (compositionName c.composition) "common-composition-condition-path" &&
  SFT.Host.Text.equal (partitionName c.partition) "exact-species-contribution-partition" &&
  SFT.Host.Text.equal (wholeName c.whole) "transference-parts-sum-exactly-to-One" &&
  SFT.Host.Text.equal (absenceName c.absence) "structural-EmptyOne-absent-species" &&
  SFT.Host.Text.equal (recordName c.record) "complete-mobility-transference-vector"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (identityName c.identity) "complete-held-ionic-species-identity") then "Anonymous charge loses chemical carrier identity." else
  if !(SFT.Host.Text.equal (directionName c.direction) "held-species-mobility-direction") then "A sign imports negative proof magnitude." else
  if !(SFT.Host.Text.equal (mobilityName c.mobility) "exact-traversal-per-carrier-resource-ratio") then "A continuum derivative is not a counted transport proof." else
  if !(SFT.Host.Text.equal (compositionName c.composition) "common-composition-condition-path") then "An isolated answer loses the complete electrolyte." else
  if !(SFT.Host.Text.equal (partitionName c.partition) "exact-species-contribution-partition") then "Independent fits need not conserve the whole current." else
  if !(SFT.Host.Text.equal (wholeName c.whole) "transference-parts-sum-exactly-to-One") then "Approximate normalization can hide lost current." else
  if !(SFT.Host.Text.equal (absenceName c.absence) "structural-EmptyOne-absent-species") then "Numerical zero conflates absence with a measured response." else
  if !(SFT.Host.Text.equal (recordName c.record) "complete-mobility-transference-vector") then "A selected result can hide concentration change and anomalies." else
  "complete-held-ionic-species-identity__held-species-mobility-direction__exact-traversal-per-carrier-resource-ratio__common-composition-condition-path__exact-species-contribution-partition__transference-parts-sum-exactly-to-One__structural-EmptyOne-absent-species__complete-mobility-transference-vector"

def generationRule : String := "Generate the literal product of eight registered mobility-transference decisions."
def grammarBoundary : String := "Eight dimensions exhaust identity, direction, mobility, composition, partition, whole, absence and record."

def candidates : List Candidate :=
  ([Identity.rejected,Identity.admitted]).flatMap fun identity =>
  ([Direction.rejected,Direction.admitted]).flatMap fun direction =>
  ([Mobility.rejected,Mobility.admitted]).flatMap fun mobility =>
  ([Composition.rejected,Composition.admitted]).flatMap fun composition =>
  ([Partition.rejected,Partition.admitted]).flatMap fun partition =>
  ([Whole.rejected,Whole.admitted]).flatMap fun whole =>
  ([Absence.rejected,Absence.admitted]).flatMap fun absence =>
  ([Record.rejected,Record.admitted]).map fun record =>
  ⟨identity,direction,mobility,composition,partition,whole,absence,record⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk identity direction mobility composition partition whole absence record =>
    have hidentity : identity ∈ [Identity.rejected,Identity.admitted] := by
      cases identity <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hdirection : direction ∈ [Direction.rejected,Direction.admitted] := by
      cases direction <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hmobility : mobility ∈ [Mobility.rejected,Mobility.admitted] := by
      cases mobility <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcomposition : composition ∈ [Composition.rejected,Composition.admitted] := by
      cases composition <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hpartition : partition ∈ [Partition.rejected,Partition.admitted] := by
      cases partition <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hwhole : whole ∈ [Whole.rejected,Whole.admitted] := by
      cases whole <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have habsence : absence ∈ [Absence.rejected,Absence.admitted] := by
      cases absence <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hrecord : record ∈ [Record.rejected,Record.admitted] := by
      cases record <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ identity _ hidentity
    apply CommonRefinement.memFlatMap _ _ direction _ hdirection
    apply CommonRefinement.memFlatMap _ _ mobility _ hmobility
    apply CommonRefinement.memFlatMap _ _ composition _ hcomposition
    apply CommonRefinement.memFlatMap _ _ partition _ hpartition
    apply CommonRefinement.memFlatMap _ _ whole _ hwhole
    apply CommonRefinement.memFlatMap _ _ absence _ habsence
    exact Count.TraceDerivation.memMap _ record _ hrecord

theorem sourceDecisionBlock0000 (partition : Partition) (whole : Whole) (absence : Absence) (record : Record) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,partition,whole,absence,record⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,partition,whole,absence,record⟩ := by
 cases partition <;> cases whole <;> cases absence <;> cases record <;> rfl

theorem sourceDecisionBlock0001 (partition : Partition) (whole : Whole) (absence : Absence) (record : Record) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,partition,whole,absence,record⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,partition,whole,absence,record⟩ := by
 cases partition <;> cases whole <;> cases absence <;> cases record <;> rfl

theorem sourceDecisionBlock0010 (partition : Partition) (whole : Whole) (absence : Absence) (record : Record) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,partition,whole,absence,record⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,partition,whole,absence,record⟩ := by
 cases partition <;> cases whole <;> cases absence <;> cases record <;> rfl

theorem sourceDecisionBlock0011 (partition : Partition) (whole : Whole) (absence : Absence) (record : Record) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,partition,whole,absence,record⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,partition,whole,absence,record⟩ := by
 cases partition <;> cases whole <;> cases absence <;> cases record <;> rfl

theorem sourceDecisionBlock0100 (partition : Partition) (whole : Whole) (absence : Absence) (record : Record) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,partition,whole,absence,record⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,partition,whole,absence,record⟩ := by
 cases partition <;> cases whole <;> cases absence <;> cases record <;> rfl

theorem sourceDecisionBlock0101 (partition : Partition) (whole : Whole) (absence : Absence) (record : Record) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,partition,whole,absence,record⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,partition,whole,absence,record⟩ := by
 cases partition <;> cases whole <;> cases absence <;> cases record <;> rfl

theorem sourceDecisionBlock0110 (partition : Partition) (whole : Whole) (absence : Absence) (record : Record) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,partition,whole,absence,record⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,partition,whole,absence,record⟩ := by
 cases partition <;> cases whole <;> cases absence <;> cases record <;> rfl

theorem sourceDecisionBlock0111 (partition : Partition) (whole : Whole) (absence : Absence) (record : Record) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,partition,whole,absence,record⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,partition,whole,absence,record⟩ := by
 cases partition <;> cases whole <;> cases absence <;> cases record <;> rfl

theorem sourceDecisionBlock1000 (partition : Partition) (whole : Whole) (absence : Absence) (record : Record) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,partition,whole,absence,record⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,partition,whole,absence,record⟩ := by
 cases partition <;> cases whole <;> cases absence <;> cases record <;> rfl

theorem sourceDecisionBlock1001 (partition : Partition) (whole : Whole) (absence : Absence) (record : Record) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,partition,whole,absence,record⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,partition,whole,absence,record⟩ := by
 cases partition <;> cases whole <;> cases absence <;> cases record <;> rfl

theorem sourceDecisionBlock1010 (partition : Partition) (whole : Whole) (absence : Absence) (record : Record) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,partition,whole,absence,record⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,partition,whole,absence,record⟩ := by
 cases partition <;> cases whole <;> cases absence <;> cases record <;> rfl

theorem sourceDecisionBlock1011 (partition : Partition) (whole : Whole) (absence : Absence) (record : Record) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,partition,whole,absence,record⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,partition,whole,absence,record⟩ := by
 cases partition <;> cases whole <;> cases absence <;> cases record <;> rfl

theorem sourceDecisionBlock1100 (partition : Partition) (whole : Whole) (absence : Absence) (record : Record) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,partition,whole,absence,record⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,partition,whole,absence,record⟩ := by
 cases partition <;> cases whole <;> cases absence <;> cases record <;> rfl

theorem sourceDecisionBlock1101 (partition : Partition) (whole : Whole) (absence : Absence) (record : Record) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,partition,whole,absence,record⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,partition,whole,absence,record⟩ := by
 cases partition <;> cases whole <;> cases absence <;> cases record <;> rfl

theorem sourceDecisionBlock1110 (partition : Partition) (whole : Whole) (absence : Absence) (record : Record) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,partition,whole,absence,record⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,partition,whole,absence,record⟩ := by
 cases partition <;> cases whole <;> cases absence <;> cases record <;> rfl

theorem sourceDecisionBlock1111 (partition : Partition) (whole : Whole) (absence : Absence) (record : Record) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,partition,whole,absence,record⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,partition,whole,absence,record⟩ := by
 cases partition <;> cases whole <;> cases absence <;> cases record <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk identity direction mobility composition partition whole absence record =>
  cases identity <;> cases direction <;> cases mobility <;> cases composition
  · exact sourceDecisionBlock0000 partition whole absence record
  · exact sourceDecisionBlock0001 partition whole absence record
  · exact sourceDecisionBlock0010 partition whole absence record
  · exact sourceDecisionBlock0011 partition whole absence record
  · exact sourceDecisionBlock0100 partition whole absence record
  · exact sourceDecisionBlock0101 partition whole absence record
  · exact sourceDecisionBlock0110 partition whole absence record
  · exact sourceDecisionBlock0111 partition whole absence record
  · exact sourceDecisionBlock1000 partition whole absence record
  · exact sourceDecisionBlock1001 partition whole absence record
  · exact sourceDecisionBlock1010 partition whole absence record
  · exact sourceDecisionBlock1011 partition whole absence record
  · exact sourceDecisionBlock1100 partition whole absence record
  · exact sourceDecisionBlock1101 partition whole absence record
  · exact sourceDecisionBlock1110 partition whole absence record
  · exact sourceDecisionBlock1111 partition whole absence record

theorem identityCriterion (value : Identity) : SFT.Host.Text.equal (identityName value) "complete-held-ionic-species-identity" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem directionCriterion (value : Direction) : SFT.Host.Text.equal (directionName value) "held-species-mobility-direction" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem mobilityCriterion (value : Mobility) : SFT.Host.Text.equal (mobilityName value) "exact-traversal-per-carrier-resource-ratio" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem compositionCriterion (value : Composition) : SFT.Host.Text.equal (compositionName value) "common-composition-condition-path" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem partitionCriterion (value : Partition) : SFT.Host.Text.equal (partitionName value) "exact-species-contribution-partition" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem wholeCriterion (value : Whole) : SFT.Host.Text.equal (wholeName value) "transference-parts-sum-exactly-to-One" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem absenceCriterion (value : Absence) : SFT.Host.Text.equal (absenceName value) "structural-EmptyOne-absent-species" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem recordCriterion (value : Record) : SFT.Host.Text.equal (recordName value) "complete-mobility-transference-vector" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [identityCriterion, directionCriterion, mobilityCriterion, compositionCriterion, partitionCriterion, wholeCriterion, absenceCriterion, recordCriterion]
  cases c with
  | mk identity direction mobility composition partition whole absence record =>
    cases identity <;> cases direction <;> cases mobility <;> cases composition <;> cases partition <;> cases whole <;> cases absence <;> cases record
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.identity = .admitted ∧ c.direction = .admitted ∧ c.mobility = .admitted ∧ c.composition = .admitted ∧ c.partition = .admitted ∧ c.whole = .admitted ∧ c.absence = .admitted ∧ c.record = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk identity direction mobility composition partition whole absence record =>
      obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩ := h
      cases h0; cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7
      rfl

theorem identity_rejected_rejected (c : Candidate) (h : c.identity = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.identity eq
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

theorem mobility_rejected_rejected (c : Candidate) (h : c.mobility = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.mobility eq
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

theorem partition_rejected_rejected (c : Candidate) (h : c.partition = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.partition eq
    rw [h] at field
    cases field

theorem whole_rejected_rejected (c : Candidate) (h : c.whole = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.whole eq
    rw [h] at field
    cases field

theorem absence_rejected_rejected (c : Candidate) (h : c.absence = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.absence eq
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

end SFT.Chemistry.IonicMobilityTransferenceGrammar
