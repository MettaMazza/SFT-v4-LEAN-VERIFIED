import SFT.Physics.VacuumCompleteLedger
import SFT.Foundation.CommonRefinement
namespace SFT.Physics.VacuumCompleteLedgerEntryGrammar
open SFT.Foundation
set_option maxRecDepth 20000
set_option maxHeartbeats 20000000

inductive Carrier where
  | rejected | admitted

def carrierName : Carrier → String
  | .rejected => "inert-empty-background"
  | .admitted => "live-exact-positive-vacuum-carrier"

inductive Drive where
  | rejected | admitted

def driveName : Drive → String
  | .rejected => "unrecorded-field-assertion"
  | .admitted => "resonant-source-bound-transition"

inductive Relation where
  | rejected | admitted

def relationName : Relation → String
  | .rejected => "free-response-coefficient"
  | .admitted => "complete-paired-drive-response-restoration-and-information-ledger"

inductive Floor where
  | rejected | admitted

def floorName : Floor → String
  | .rejected => "drive-to-numerical-nothing"
  | .admitted => "positive-finite-depth-floor"

inductive Ledger where
  | rejected | admitted

def ledgerName : Ledger → String
  | .rejected => "outcome-only-ledger"
  | .admitted => "complete-drive-response-restoration-ledger"

inductive Measurement where
  | rejected | admitted

def measurementName : Measurement → String
  | .rejected => "target-selected-channel"
  | .admitted => "formal-seal-before-apparatus-comparison"

inductive Record where
  | rejected | admitted

def recordName : Record → String
  | .rejected => "favourable-only-record"
  | .admitted => "complete-favourable-adverse-unresolved-record"

inductive Extension where
  | rejected | admitted

def extensionName : Extension → String
  | .rejected => "free-extra-rule"
  | .admitted => "no-extra-rule"

set_option genInjectivity false in
structure Candidate where
  carrier : Carrier
  drive : Drive
  relation : Relation
  floor : Floor
  ledger : Ledger
  measurement : Measurement
  record : Record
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


def sourceFields (c : Candidate) : List String := [carrierName c.carrier, driveName c.drive, relationName c.relation, floorName c.floor, ledgerName c.ledger, measurementName c.measurement, recordName c.record, extensionName c.extension]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "carrier=" (carrierName c.carrier), SFT.Host.Text.append "drive=" (driveName c.drive), SFT.Host.Text.append "relation=" (relationName c.relation), SFT.Host.Text.append "floor=" (floorName c.floor), SFT.Host.Text.append "ledger=" (ledgerName c.ledger), SFT.Host.Text.append "measurement=" (measurementName c.measurement), SFT.Host.Text.append "record=" (recordName c.record), SFT.Host.Text.append "extension=" (extensionName c.extension)]
def survivorId : String := "live-exact-positive-vacuum-carrier__resonant-source-bound-transition__complete-paired-drive-response-restoration-and-information-ledger__positive-finite-depth-floor__complete-drive-response-restoration-ledger__formal-seal-before-apparatus-comparison__complete-favourable-adverse-unresolved-record__no-extra-rule"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (carrierName c.carrier) "live-exact-positive-vacuum-carrier" &&
  SFT.Host.Text.equal (driveName c.drive) "resonant-source-bound-transition" &&
  SFT.Host.Text.equal (relationName c.relation) "complete-paired-drive-response-restoration-and-information-ledger" &&
  SFT.Host.Text.equal (floorName c.floor) "positive-finite-depth-floor" &&
  SFT.Host.Text.equal (ledgerName c.ledger) "complete-drive-response-restoration-ledger" &&
  SFT.Host.Text.equal (measurementName c.measurement) "formal-seal-before-apparatus-comparison" &&
  SFT.Host.Text.equal (recordName c.record) "complete-favourable-adverse-unresolved-record" &&
  SFT.Host.Text.equal (extensionName c.extension) "no-extra-rule"

def decisionReason (c : Candidate) : String :=
  if SFT.Host.Text.equal (carrierName c.carrier) "inert-empty-background" then "An inert empty background has no generated state to drive." else
  if SFT.Host.Text.equal (driveName c.drive) "unrecorded-field-assertion" then "An unrecorded assertion supplies no transition or conservation trace." else
  if SFT.Host.Text.equal (relationName c.relation) "free-response-coefficient" then "A free coefficient is an unforced parameter." else
  if SFT.Host.Text.equal (floorName c.floor) "drive-to-numerical-nothing" then "Numerical nothing is not an admitted physical carrier." else
  if SFT.Host.Text.equal (ledgerName c.ledger) "outcome-only-ledger" then "An outcome-only record hides source, loss or restoration cost." else
  if SFT.Host.Text.equal (measurementName c.measurement) "target-selected-channel" then "Target selection is fitting." else
  if SFT.Host.Text.equal (recordName c.record) "favourable-only-record" then "Selective retention cannot test a controversial claim." else
  if SFT.Host.Text.equal (extensionName c.extension) "free-extra-rule" then "An exception or hidden interaction is a parameter." else
  "For every lawful exact driven pair b<a, vacuum and inertia both change by a Take b at exchange ratio One. The outward event retains that positive carrier; exact restoration returns both carriers to a. The complete six-label information trace records initial pair, drive, driven pair, outward transfer, restoration and restored pair. Thus the channel and outward event remain admitted while an unrecorded net-support gain in a fully returned cycle is forbidden."

def generationRule : String := "Generate the complete eight-axis product of local carrier, resonant drive, unity response, positive floor, complete drive/response/restoration ledger, measurement direction, record and extension forms."
def grammarBoundary : String := "Every lawful ordered initial/driven exact pair, equal vacuum/inertia response, outward and restoration transfer, complete six-label information trace and all 256 structural alternatives."

def candidates : List Candidate :=
  ([Carrier.rejected,Carrier.admitted]).flatMap fun carrier =>
  ([Drive.rejected,Drive.admitted]).flatMap fun drive =>
  ([Relation.rejected,Relation.admitted]).flatMap fun relation =>
  ([Floor.rejected,Floor.admitted]).flatMap fun floor =>
  ([Ledger.rejected,Ledger.admitted]).flatMap fun ledger =>
  ([Measurement.rejected,Measurement.admitted]).flatMap fun measurement =>
  ([Record.rejected,Record.admitted]).flatMap fun record =>
  ([Extension.rejected,Extension.admitted]).map fun extension =>
  ⟨carrier,drive,relation,floor,ledger,measurement,record,extension⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk carrier drive relation floor ledger measurement record extension =>
    have hcarrier : carrier ∈ [Carrier.rejected,Carrier.admitted] := by
      cases carrier <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hdrive : drive ∈ [Drive.rejected,Drive.admitted] := by
      cases drive <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hrelation : relation ∈ [Relation.rejected,Relation.admitted] := by
      cases relation <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hfloor : floor ∈ [Floor.rejected,Floor.admitted] := by
      cases floor <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hledger : ledger ∈ [Ledger.rejected,Ledger.admitted] := by
      cases ledger <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hmeasurement : measurement ∈ [Measurement.rejected,Measurement.admitted] := by
      cases measurement <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hrecord : record ∈ [Record.rejected,Record.admitted] := by
      cases record <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hextension : extension ∈ [Extension.rejected,Extension.admitted] := by
      cases extension <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ carrier _ hcarrier
    apply CommonRefinement.memFlatMap _ _ drive _ hdrive
    apply CommonRefinement.memFlatMap _ _ relation _ hrelation
    apply CommonRefinement.memFlatMap _ _ floor _ hfloor
    apply CommonRefinement.memFlatMap _ _ ledger _ hledger
    apply CommonRefinement.memFlatMap _ _ measurement _ hmeasurement
    apply CommonRefinement.memFlatMap _ _ record _ hrecord
    exact Count.TraceDerivation.memMap _ extension _ hextension

theorem sourceDecisionBlock0000 (ledger : Ledger) (measurement : Measurement) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,ledger,measurement,record,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,ledger,measurement,record,extension⟩ := by
 cases ledger <;> cases measurement <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock0001 (ledger : Ledger) (measurement : Measurement) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,ledger,measurement,record,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,ledger,measurement,record,extension⟩ := by
 cases ledger <;> cases measurement <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock0010 (ledger : Ledger) (measurement : Measurement) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,ledger,measurement,record,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,ledger,measurement,record,extension⟩ := by
 cases ledger <;> cases measurement <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock0011 (ledger : Ledger) (measurement : Measurement) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,ledger,measurement,record,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,ledger,measurement,record,extension⟩ := by
 cases ledger <;> cases measurement <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock0100 (ledger : Ledger) (measurement : Measurement) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,ledger,measurement,record,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,ledger,measurement,record,extension⟩ := by
 cases ledger <;> cases measurement <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock0101 (ledger : Ledger) (measurement : Measurement) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,ledger,measurement,record,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,ledger,measurement,record,extension⟩ := by
 cases ledger <;> cases measurement <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock0110 (ledger : Ledger) (measurement : Measurement) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,ledger,measurement,record,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,ledger,measurement,record,extension⟩ := by
 cases ledger <;> cases measurement <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock0111 (ledger : Ledger) (measurement : Measurement) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,ledger,measurement,record,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,ledger,measurement,record,extension⟩ := by
 cases ledger <;> cases measurement <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1000 (ledger : Ledger) (measurement : Measurement) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,ledger,measurement,record,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,ledger,measurement,record,extension⟩ := by
 cases ledger <;> cases measurement <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1001 (ledger : Ledger) (measurement : Measurement) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,ledger,measurement,record,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,ledger,measurement,record,extension⟩ := by
 cases ledger <;> cases measurement <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1010 (ledger : Ledger) (measurement : Measurement) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,ledger,measurement,record,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,ledger,measurement,record,extension⟩ := by
 cases ledger <;> cases measurement <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1011 (ledger : Ledger) (measurement : Measurement) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,ledger,measurement,record,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,ledger,measurement,record,extension⟩ := by
 cases ledger <;> cases measurement <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1100 (ledger : Ledger) (measurement : Measurement) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,ledger,measurement,record,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,ledger,measurement,record,extension⟩ := by
 cases ledger <;> cases measurement <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1101 (ledger : Ledger) (measurement : Measurement) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,ledger,measurement,record,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,ledger,measurement,record,extension⟩ := by
 cases ledger <;> cases measurement <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1110 (ledger : Ledger) (measurement : Measurement) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,ledger,measurement,record,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,ledger,measurement,record,extension⟩ := by
 cases ledger <;> cases measurement <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1111 (ledger : Ledger) (measurement : Measurement) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,ledger,measurement,record,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,ledger,measurement,record,extension⟩ := by
 cases ledger <;> cases measurement <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk carrier drive relation floor ledger measurement record extension =>
  cases carrier <;> cases drive <;> cases relation <;> cases floor
  · exact sourceDecisionBlock0000 ledger measurement record extension
  · exact sourceDecisionBlock0001 ledger measurement record extension
  · exact sourceDecisionBlock0010 ledger measurement record extension
  · exact sourceDecisionBlock0011 ledger measurement record extension
  · exact sourceDecisionBlock0100 ledger measurement record extension
  · exact sourceDecisionBlock0101 ledger measurement record extension
  · exact sourceDecisionBlock0110 ledger measurement record extension
  · exact sourceDecisionBlock0111 ledger measurement record extension
  · exact sourceDecisionBlock1000 ledger measurement record extension
  · exact sourceDecisionBlock1001 ledger measurement record extension
  · exact sourceDecisionBlock1010 ledger measurement record extension
  · exact sourceDecisionBlock1011 ledger measurement record extension
  · exact sourceDecisionBlock1100 ledger measurement record extension
  · exact sourceDecisionBlock1101 ledger measurement record extension
  · exact sourceDecisionBlock1110 ledger measurement record extension
  · exact sourceDecisionBlock1111 ledger measurement record extension

theorem carrierCriterion (value : Carrier) : SFT.Host.Text.equal (carrierName value) "live-exact-positive-vacuum-carrier" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem driveCriterion (value : Drive) : SFT.Host.Text.equal (driveName value) "resonant-source-bound-transition" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem relationCriterion (value : Relation) : SFT.Host.Text.equal (relationName value) "complete-paired-drive-response-restoration-and-information-ledger" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem floorCriterion (value : Floor) : SFT.Host.Text.equal (floorName value) "positive-finite-depth-floor" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem ledgerCriterion (value : Ledger) : SFT.Host.Text.equal (ledgerName value) "complete-drive-response-restoration-ledger" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem measurementCriterion (value : Measurement) : SFT.Host.Text.equal (measurementName value) "formal-seal-before-apparatus-comparison" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem recordCriterion (value : Record) : SFT.Host.Text.equal (recordName value) "complete-favourable-adverse-unresolved-record" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem extensionCriterion (value : Extension) : SFT.Host.Text.equal (extensionName value) "no-extra-rule" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [carrierCriterion, driveCriterion, relationCriterion, floorCriterion, ledgerCriterion, measurementCriterion, recordCriterion, extensionCriterion]
  cases c with
  | mk carrier drive relation floor ledger measurement record extension =>
    cases carrier <;> cases drive <;> cases relation <;> cases floor <;> cases ledger <;> cases measurement <;> cases record <;> cases extension
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.carrier = .admitted ∧ c.drive = .admitted ∧ c.relation = .admitted ∧ c.floor = .admitted ∧ c.ledger = .admitted ∧ c.measurement = .admitted ∧ c.record = .admitted ∧ c.extension = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk carrier drive relation floor ledger measurement record extension =>
      obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩ := h
      cases h0; cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7
      rfl

theorem carrier_rejected_rejected (c : Candidate) (h : c.carrier = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.carrier eq
    rw [h] at field
    cases field

theorem drive_rejected_rejected (c : Candidate) (h : c.drive = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.drive eq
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

theorem floor_rejected_rejected (c : Candidate) (h : c.floor = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.floor eq
    rw [h] at field
    cases field

theorem ledger_rejected_rejected (c : Candidate) (h : c.ledger = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.ledger eq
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

theorem extension_rejected_rejected (c : Candidate) (h : c.extension = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.extension eq
    rw [h] at field
    cases field

end SFT.Physics.VacuumCompleteLedgerEntryGrammar
