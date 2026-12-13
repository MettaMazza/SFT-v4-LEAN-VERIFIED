import SFT.Chemistry.SmithiumFamilyObservation
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.SmithiumFamilyObservationEntryGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Coordinate where
  | rejected | admitted

def coordinateName : Coordinate → String
  | .rejected => "selected-element-name"
  | .admitted => "sealed-126-184-310-coordinate"

inductive Conservation where
  | rejected | admitted

def conservationName : Conservation → String
  | .rejected => "outcome-only-transformation"
  | .admitted => "complete-positive-carrier-ledger"

inductive Relation where
  | rejected | admitted

def relationName : Relation → String
  | .rejected => "free-or-imported-relation"
  | .admitted => "sealed-seven-law-family-versus-complete-official-source-record"

inductive Enumeration where
  | rejected | admitted

def enumerationName : Enumeration → String
  | .rejected => "selected-favourable-example"
  | .admitted => "complete-declared-product"

inductive Measurement where
  | rejected | admitted

def measurementName : Measurement → String
  | .rejected => "target-before-seal"
  | .admitted => "formal-seal-before-target-access"

inductive Record where
  | rejected | admitted

def recordName : Record → String
  | .rejected => "favourable-only-record"
  | .admitted => "favourable-adverse-absent-unresolved-held"

inductive Absence where
  | rejected | admitted

def absenceName : Absence → String
  | .rejected => "invented-numerical-placeholder"
  | .admitted => "structural-absence-and-explicit-halt"

inductive Extension where
  | rejected | admitted

def extensionName : Extension → String
  | .rejected => "free-extra-rule"
  | .admitted => "no-extra-rule"

set_option genInjectivity false in
structure Candidate where
  coordinate : Coordinate
  conservation : Conservation
  relation : Relation
  enumeration : Enumeration
  measurement : Measurement
  record : Record
  absence : Absence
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


def sourceFields (c : Candidate) : List String := [coordinateName c.coordinate, conservationName c.conservation, relationName c.relation, enumerationName c.enumeration, measurementName c.measurement, recordName c.record, absenceName c.absence, extensionName c.extension]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "coordinate=" (coordinateName c.coordinate), SFT.Host.Text.append "conservation=" (conservationName c.conservation), SFT.Host.Text.append "relation=" (relationName c.relation), SFT.Host.Text.append "enumeration=" (enumerationName c.enumeration), SFT.Host.Text.append "measurement=" (measurementName c.measurement), SFT.Host.Text.append "record=" (recordName c.record), SFT.Host.Text.append "absence=" (absenceName c.absence), SFT.Host.Text.append "extension=" (extensionName c.extension)]
def survivorId : String := "sealed-126-184-310-coordinate__complete-positive-carrier-ledger__sealed-seven-law-family-versus-complete-official-source-record__complete-declared-product__formal-seal-before-target-access__favourable-adverse-absent-unresolved-held__structural-absence-and-explicit-halt__no-extra-rule"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (coordinateName c.coordinate) "sealed-126-184-310-coordinate" &&
  SFT.Host.Text.equal (conservationName c.conservation) "complete-positive-carrier-ledger" &&
  SFT.Host.Text.equal (relationName c.relation) "sealed-seven-law-family-versus-complete-official-source-record" &&
  SFT.Host.Text.equal (enumerationName c.enumeration) "complete-declared-product" &&
  SFT.Host.Text.equal (measurementName c.measurement) "formal-seal-before-target-access" &&
  SFT.Host.Text.equal (recordName c.record) "favourable-adverse-absent-unresolved-held" &&
  SFT.Host.Text.equal (absenceName c.absence) "structural-absence-and-explicit-halt" &&
  SFT.Host.Text.equal (extensionName c.extension) "no-extra-rule"

def decisionReason (c : Candidate) : String :=
  if SFT.Host.Text.equal (coordinateName c.coordinate) "selected-element-name" then "A selected name does not reconstruct a nuclear/electronic coordinate." else
  if SFT.Host.Text.equal (conservationName c.conservation) "outcome-only-transformation" then "An outcome without the complete carrier ledger can hide loss or invention." else
  if SFT.Host.Text.equal (relationName c.relation) "free-or-imported-relation" then "A free or imported relation is not forced by the dependencies." else
  if SFT.Host.Text.equal (enumerationName c.enumeration) "selected-favourable-example" then "One favourable example cannot establish uniqueness." else
  if SFT.Host.Text.equal (measurementName c.measurement) "target-before-seal" then "Target access before the derivation seal is fitting." else
  if SFT.Host.Text.equal (recordName c.record) "favourable-only-record" then "Selective retention destroys empirical falsifiability." else
  if SFT.Host.Text.equal (absenceName c.absence) "invented-numerical-placeholder" then "A placeholder turns absence into a false number." else
  if SFT.Host.Text.equal (extensionName c.extension) "free-extra-rule" then "An exception is an unforced parameter." else
  "IUPAC's registered record places the current known element boundary at oganesson, Z=118; reports superheavy Z≥104 production by heavy-ion fusion and identification through implanted-residue decay chains with alpha decay and/or spontaneous fission; and NIST records one-electron E1 orbital change by one rank. These externally correspond to the frozen synthesis, decay and spectroscopy classes but do not observe Smithium, select a unique production route, or supply its lifetime, branch fractions or wavelengths. Smithium remains a precise standing prediction."

def generationRule : String := "Generate all 256 complete-family comparison forms before opening the registered IUPAC and NIST snapshots."
def grammarBoundary : String := "All seven formal Smithium successor receipts, the official current element boundary, superheavy production/identification practice, E1 orbital adjacency and favorable/adverse/absent/unresolved status classes."

def candidates : List Candidate :=
  ([Coordinate.rejected,Coordinate.admitted]).flatMap fun coordinate =>
  ([Conservation.rejected,Conservation.admitted]).flatMap fun conservation =>
  ([Relation.rejected,Relation.admitted]).flatMap fun relation =>
  ([Enumeration.rejected,Enumeration.admitted]).flatMap fun enumeration =>
  ([Measurement.rejected,Measurement.admitted]).flatMap fun measurement =>
  ([Record.rejected,Record.admitted]).flatMap fun record =>
  ([Absence.rejected,Absence.admitted]).flatMap fun absence =>
  ([Extension.rejected,Extension.admitted]).map fun extension =>
  ⟨coordinate,conservation,relation,enumeration,measurement,record,absence,extension⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk coordinate conservation relation enumeration measurement record absence extension =>
    have hcoordinate : coordinate ∈ [Coordinate.rejected,Coordinate.admitted] := by
      cases coordinate <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hconservation : conservation ∈ [Conservation.rejected,Conservation.admitted] := by
      cases conservation <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hrelation : relation ∈ [Relation.rejected,Relation.admitted] := by
      cases relation <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have henumeration : enumeration ∈ [Enumeration.rejected,Enumeration.admitted] := by
      cases enumeration <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hmeasurement : measurement ∈ [Measurement.rejected,Measurement.admitted] := by
      cases measurement <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hrecord : record ∈ [Record.rejected,Record.admitted] := by
      cases record <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have habsence : absence ∈ [Absence.rejected,Absence.admitted] := by
      cases absence <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hextension : extension ∈ [Extension.rejected,Extension.admitted] := by
      cases extension <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ coordinate _ hcoordinate
    apply CommonRefinement.memFlatMap _ _ conservation _ hconservation
    apply CommonRefinement.memFlatMap _ _ relation _ hrelation
    apply CommonRefinement.memFlatMap _ _ enumeration _ henumeration
    apply CommonRefinement.memFlatMap _ _ measurement _ hmeasurement
    apply CommonRefinement.memFlatMap _ _ record _ hrecord
    apply CommonRefinement.memFlatMap _ _ absence _ habsence
    exact Count.TraceDerivation.memMap _ extension _ hextension

theorem sourceDecisionBlock0000 (measurement : Measurement) (record : Record) (absence : Absence) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,measurement,record,absence,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,measurement,record,absence,extension⟩ := by
 cases measurement <;> cases record <;> cases absence <;> cases extension <;> rfl

theorem sourceDecisionBlock0001 (measurement : Measurement) (record : Record) (absence : Absence) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,measurement,record,absence,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,measurement,record,absence,extension⟩ := by
 cases measurement <;> cases record <;> cases absence <;> cases extension <;> rfl

theorem sourceDecisionBlock0010 (measurement : Measurement) (record : Record) (absence : Absence) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,measurement,record,absence,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,measurement,record,absence,extension⟩ := by
 cases measurement <;> cases record <;> cases absence <;> cases extension <;> rfl

theorem sourceDecisionBlock0011 (measurement : Measurement) (record : Record) (absence : Absence) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,measurement,record,absence,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,measurement,record,absence,extension⟩ := by
 cases measurement <;> cases record <;> cases absence <;> cases extension <;> rfl

theorem sourceDecisionBlock0100 (measurement : Measurement) (record : Record) (absence : Absence) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,measurement,record,absence,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,measurement,record,absence,extension⟩ := by
 cases measurement <;> cases record <;> cases absence <;> cases extension <;> rfl

theorem sourceDecisionBlock0101 (measurement : Measurement) (record : Record) (absence : Absence) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,measurement,record,absence,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,measurement,record,absence,extension⟩ := by
 cases measurement <;> cases record <;> cases absence <;> cases extension <;> rfl

theorem sourceDecisionBlock0110 (measurement : Measurement) (record : Record) (absence : Absence) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,measurement,record,absence,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,measurement,record,absence,extension⟩ := by
 cases measurement <;> cases record <;> cases absence <;> cases extension <;> rfl

theorem sourceDecisionBlock0111 (measurement : Measurement) (record : Record) (absence : Absence) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,measurement,record,absence,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,measurement,record,absence,extension⟩ := by
 cases measurement <;> cases record <;> cases absence <;> cases extension <;> rfl

theorem sourceDecisionBlock1000 (measurement : Measurement) (record : Record) (absence : Absence) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,measurement,record,absence,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,measurement,record,absence,extension⟩ := by
 cases measurement <;> cases record <;> cases absence <;> cases extension <;> rfl

theorem sourceDecisionBlock1001 (measurement : Measurement) (record : Record) (absence : Absence) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,measurement,record,absence,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,measurement,record,absence,extension⟩ := by
 cases measurement <;> cases record <;> cases absence <;> cases extension <;> rfl

theorem sourceDecisionBlock1010 (measurement : Measurement) (record : Record) (absence : Absence) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,measurement,record,absence,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,measurement,record,absence,extension⟩ := by
 cases measurement <;> cases record <;> cases absence <;> cases extension <;> rfl

theorem sourceDecisionBlock1011 (measurement : Measurement) (record : Record) (absence : Absence) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,measurement,record,absence,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,measurement,record,absence,extension⟩ := by
 cases measurement <;> cases record <;> cases absence <;> cases extension <;> rfl

theorem sourceDecisionBlock1100 (measurement : Measurement) (record : Record) (absence : Absence) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,measurement,record,absence,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,measurement,record,absence,extension⟩ := by
 cases measurement <;> cases record <;> cases absence <;> cases extension <;> rfl

theorem sourceDecisionBlock1101 (measurement : Measurement) (record : Record) (absence : Absence) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,measurement,record,absence,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,measurement,record,absence,extension⟩ := by
 cases measurement <;> cases record <;> cases absence <;> cases extension <;> rfl

theorem sourceDecisionBlock1110 (measurement : Measurement) (record : Record) (absence : Absence) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,measurement,record,absence,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,measurement,record,absence,extension⟩ := by
 cases measurement <;> cases record <;> cases absence <;> cases extension <;> rfl

theorem sourceDecisionBlock1111 (measurement : Measurement) (record : Record) (absence : Absence) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,measurement,record,absence,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,measurement,record,absence,extension⟩ := by
 cases measurement <;> cases record <;> cases absence <;> cases extension <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk coordinate conservation relation enumeration measurement record absence extension =>
  cases coordinate <;> cases conservation <;> cases relation <;> cases enumeration
  · exact sourceDecisionBlock0000 measurement record absence extension
  · exact sourceDecisionBlock0001 measurement record absence extension
  · exact sourceDecisionBlock0010 measurement record absence extension
  · exact sourceDecisionBlock0011 measurement record absence extension
  · exact sourceDecisionBlock0100 measurement record absence extension
  · exact sourceDecisionBlock0101 measurement record absence extension
  · exact sourceDecisionBlock0110 measurement record absence extension
  · exact sourceDecisionBlock0111 measurement record absence extension
  · exact sourceDecisionBlock1000 measurement record absence extension
  · exact sourceDecisionBlock1001 measurement record absence extension
  · exact sourceDecisionBlock1010 measurement record absence extension
  · exact sourceDecisionBlock1011 measurement record absence extension
  · exact sourceDecisionBlock1100 measurement record absence extension
  · exact sourceDecisionBlock1101 measurement record absence extension
  · exact sourceDecisionBlock1110 measurement record absence extension
  · exact sourceDecisionBlock1111 measurement record absence extension

theorem coordinateCriterion (value : Coordinate) : SFT.Host.Text.equal (coordinateName value) "sealed-126-184-310-coordinate" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem conservationCriterion (value : Conservation) : SFT.Host.Text.equal (conservationName value) "complete-positive-carrier-ledger" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem relationCriterion (value : Relation) : SFT.Host.Text.equal (relationName value) "sealed-seven-law-family-versus-complete-official-source-record" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem enumerationCriterion (value : Enumeration) : SFT.Host.Text.equal (enumerationName value) "complete-declared-product" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem measurementCriterion (value : Measurement) : SFT.Host.Text.equal (measurementName value) "formal-seal-before-target-access" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem recordCriterion (value : Record) : SFT.Host.Text.equal (recordName value) "favourable-adverse-absent-unresolved-held" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem absenceCriterion (value : Absence) : SFT.Host.Text.equal (absenceName value) "structural-absence-and-explicit-halt" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem extensionCriterion (value : Extension) : SFT.Host.Text.equal (extensionName value) "no-extra-rule" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [coordinateCriterion, conservationCriterion, relationCriterion, enumerationCriterion, measurementCriterion, recordCriterion, absenceCriterion, extensionCriterion]
  cases c with
  | mk coordinate conservation relation enumeration measurement record absence extension =>
    cases coordinate <;> cases conservation <;> cases relation <;> cases enumeration <;> cases measurement <;> cases record <;> cases absence <;> cases extension
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.coordinate = .admitted ∧ c.conservation = .admitted ∧ c.relation = .admitted ∧ c.enumeration = .admitted ∧ c.measurement = .admitted ∧ c.record = .admitted ∧ c.absence = .admitted ∧ c.extension = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk coordinate conservation relation enumeration measurement record absence extension =>
      obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩ := h
      cases h0; cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7
      rfl

theorem coordinate_rejected_rejected (c : Candidate) (h : c.coordinate = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.coordinate eq
    rw [h] at field
    cases field

theorem conservation_rejected_rejected (c : Candidate) (h : c.conservation = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.conservation eq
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

theorem enumeration_rejected_rejected (c : Candidate) (h : c.enumeration = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.enumeration eq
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

theorem record_rejected_rejected (c : Candidate) (h : c.record = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.record eq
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

theorem extension_rejected_rejected (c : Candidate) (h : c.extension = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.extension eq
    rw [h] at field
    cases field

end SFT.Chemistry.SmithiumFamilyObservationEntryGrammar
