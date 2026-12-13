import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.HalfReactionOrientationGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Identity where
  | rejected | admitted

def identityName : Identity → String
  | .rejected => "equation-text-only"
  | .admitted => "exact-half-reaction-identity"

inductive Species where
  | rejected | admitted

def speciesName : Species → String
  | .rejected => "selected-or-unphased-species"
  | .admitted => "complete-species-phase-carrier"

inductive Transfer where
  | rejected | admitted

def transferName : Transfer → String
  | .rejected => "signed-electron-count"
  | .admitted => "positive-count-of-held-electron-carriers"

inductive Orientation where
  | rejected | admitted

def orientationName : Orientation → String
  | .rejected => "sign-as-direction"
  | .admitted => "held-source-terminal-orientation"

inductive Pairing where
  | rejected | admitted

def pairingName : Pairing → String
  | .rejected => "open-oxidation-or-reduction-story"
  | .admitted => "exact-inverse-half-reaction-pair"

inductive Reference where
  | rejected | admitted

def referenceName : Reference → String
  | .rejected => "unbound-potential-answer"
  | .admitted => "held-reference-half-cell-identity"

inductive Record where
  | rejected | admitted

def recordName : Record → String
  | .rejected => "favourable-species-only"
  | .admitted => "complete-half-reaction-record"

inductive Extension where
  | rejected | admitted

def extensionName : Extension → String
  | .rejected => "reaction-specific-exception"
  | .admitted => "fresh-species-successor-preserves-prior-record"

set_option genInjectivity false in
structure Candidate where
  identity : Identity
  species : Species
  transfer : Transfer
  orientation : Orientation
  pairing : Pairing
  reference : Reference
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


def sourceFields (c : Candidate) : List String := [identityName c.identity, speciesName c.species, transferName c.transfer, orientationName c.orientation, pairingName c.pairing, referenceName c.reference, recordName c.record, extensionName c.extension]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "identity=" (identityName c.identity), SFT.Host.Text.append "species=" (speciesName c.species), SFT.Host.Text.append "transfer=" (transferName c.transfer), SFT.Host.Text.append "orientation=" (orientationName c.orientation), SFT.Host.Text.append "pairing=" (pairingName c.pairing), SFT.Host.Text.append "reference=" (referenceName c.reference), SFT.Host.Text.append "record=" (recordName c.record), SFT.Host.Text.append "extension=" (extensionName c.extension)]
def survivorId : String := "exact-half-reaction-identity__complete-species-phase-carrier__positive-count-of-held-electron-carriers__held-source-terminal-orientation__exact-inverse-half-reaction-pair__held-reference-half-cell-identity__complete-half-reaction-record__fresh-species-successor-preserves-prior-record"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (identityName c.identity) "exact-half-reaction-identity" &&
  SFT.Host.Text.equal (speciesName c.species) "complete-species-phase-carrier" &&
  SFT.Host.Text.equal (transferName c.transfer) "positive-count-of-held-electron-carriers" &&
  SFT.Host.Text.equal (orientationName c.orientation) "held-source-terminal-orientation" &&
  SFT.Host.Text.equal (pairingName c.pairing) "exact-inverse-half-reaction-pair" &&
  SFT.Host.Text.equal (referenceName c.reference) "held-reference-half-cell-identity" &&
  SFT.Host.Text.equal (recordName c.record) "complete-half-reaction-record" &&
  SFT.Host.Text.equal (extensionName c.extension) "fresh-species-successor-preserves-prior-record"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (identityName c.identity) "exact-half-reaction-identity") then "Text cannot retain a process identity." else
  if !(SFT.Host.Text.equal (speciesName c.species) "complete-species-phase-carrier") then "Missing species or phase changes the process." else
  if !(SFT.Host.Text.equal (transferName c.transfer) "positive-count-of-held-electron-carriers") then "A negative number hides carrier identity and orientation." else
  if !(SFT.Host.Text.equal (orientationName c.orientation) "held-source-terminal-orientation") then "A sign is not a reversible direction record." else
  if !(SFT.Host.Text.equal (pairingName c.pairing) "exact-inverse-half-reaction-pair") then "An open half cannot identify its inverse." else
  if !(SFT.Host.Text.equal (referenceName c.reference) "held-reference-half-cell-identity") then "Potential is relational and needs its reference." else
  if !(SFT.Host.Text.equal (recordName c.record) "complete-half-reaction-record") then "Deleting species destroys stoichiometric closure." else
  if !(SFT.Host.Text.equal (extensionName c.extension) "fresh-species-successor-preserves-prior-record") then "An exception is an extra rule." else
  "exact-half-reaction-identity__complete-species-phase-carrier__positive-count-of-held-electron-carriers__held-source-terminal-orientation__exact-inverse-half-reaction-pair__held-reference-half-cell-identity__complete-half-reaction-record__fresh-species-successor-preserves-prior-record"

def generationRule : String := "Generate the literal product of eight registered binary half-reaction decisions."
def grammarBoundary : String := "Eight dimensions exhaust identity, species, transfer, orientation, inverse pairing, reference, record and extension."

def candidates : List Candidate :=
  ([Identity.rejected,Identity.admitted]).flatMap fun identity =>
  ([Species.rejected,Species.admitted]).flatMap fun species =>
  ([Transfer.rejected,Transfer.admitted]).flatMap fun transfer =>
  ([Orientation.rejected,Orientation.admitted]).flatMap fun orientation =>
  ([Pairing.rejected,Pairing.admitted]).flatMap fun pairing =>
  ([Reference.rejected,Reference.admitted]).flatMap fun reference =>
  ([Record.rejected,Record.admitted]).flatMap fun record =>
  ([Extension.rejected,Extension.admitted]).map fun extension =>
  ⟨identity,species,transfer,orientation,pairing,reference,record,extension⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk identity species transfer orientation pairing reference record extension =>
    have hidentity : identity ∈ [Identity.rejected,Identity.admitted] := by
      cases identity <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hspecies : species ∈ [Species.rejected,Species.admitted] := by
      cases species <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have htransfer : transfer ∈ [Transfer.rejected,Transfer.admitted] := by
      cases transfer <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have horientation : orientation ∈ [Orientation.rejected,Orientation.admitted] := by
      cases orientation <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hpairing : pairing ∈ [Pairing.rejected,Pairing.admitted] := by
      cases pairing <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hreference : reference ∈ [Reference.rejected,Reference.admitted] := by
      cases reference <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hrecord : record ∈ [Record.rejected,Record.admitted] := by
      cases record <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hextension : extension ∈ [Extension.rejected,Extension.admitted] := by
      cases extension <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ identity _ hidentity
    apply CommonRefinement.memFlatMap _ _ species _ hspecies
    apply CommonRefinement.memFlatMap _ _ transfer _ htransfer
    apply CommonRefinement.memFlatMap _ _ orientation _ horientation
    apply CommonRefinement.memFlatMap _ _ pairing _ hpairing
    apply CommonRefinement.memFlatMap _ _ reference _ hreference
    apply CommonRefinement.memFlatMap _ _ record _ hrecord
    exact Count.TraceDerivation.memMap _ extension _ hextension

theorem sourceDecisionBlock0000 (pairing : Pairing) (reference : Reference) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,pairing,reference,record,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,pairing,reference,record,extension⟩ := by
 cases pairing <;> cases reference <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock0001 (pairing : Pairing) (reference : Reference) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,pairing,reference,record,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,pairing,reference,record,extension⟩ := by
 cases pairing <;> cases reference <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock0010 (pairing : Pairing) (reference : Reference) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,pairing,reference,record,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,pairing,reference,record,extension⟩ := by
 cases pairing <;> cases reference <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock0011 (pairing : Pairing) (reference : Reference) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,pairing,reference,record,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,pairing,reference,record,extension⟩ := by
 cases pairing <;> cases reference <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock0100 (pairing : Pairing) (reference : Reference) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,pairing,reference,record,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,pairing,reference,record,extension⟩ := by
 cases pairing <;> cases reference <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock0101 (pairing : Pairing) (reference : Reference) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,pairing,reference,record,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,pairing,reference,record,extension⟩ := by
 cases pairing <;> cases reference <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock0110 (pairing : Pairing) (reference : Reference) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,pairing,reference,record,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,pairing,reference,record,extension⟩ := by
 cases pairing <;> cases reference <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock0111 (pairing : Pairing) (reference : Reference) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,pairing,reference,record,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,pairing,reference,record,extension⟩ := by
 cases pairing <;> cases reference <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1000 (pairing : Pairing) (reference : Reference) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,pairing,reference,record,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,pairing,reference,record,extension⟩ := by
 cases pairing <;> cases reference <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1001 (pairing : Pairing) (reference : Reference) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,pairing,reference,record,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,pairing,reference,record,extension⟩ := by
 cases pairing <;> cases reference <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1010 (pairing : Pairing) (reference : Reference) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,pairing,reference,record,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,pairing,reference,record,extension⟩ := by
 cases pairing <;> cases reference <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1011 (pairing : Pairing) (reference : Reference) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,pairing,reference,record,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,pairing,reference,record,extension⟩ := by
 cases pairing <;> cases reference <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1100 (pairing : Pairing) (reference : Reference) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,pairing,reference,record,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,pairing,reference,record,extension⟩ := by
 cases pairing <;> cases reference <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1101 (pairing : Pairing) (reference : Reference) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,pairing,reference,record,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,pairing,reference,record,extension⟩ := by
 cases pairing <;> cases reference <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1110 (pairing : Pairing) (reference : Reference) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,pairing,reference,record,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,pairing,reference,record,extension⟩ := by
 cases pairing <;> cases reference <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1111 (pairing : Pairing) (reference : Reference) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,pairing,reference,record,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,pairing,reference,record,extension⟩ := by
 cases pairing <;> cases reference <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk identity species transfer orientation pairing reference record extension =>
  cases identity <;> cases species <;> cases transfer <;> cases orientation
  · exact sourceDecisionBlock0000 pairing reference record extension
  · exact sourceDecisionBlock0001 pairing reference record extension
  · exact sourceDecisionBlock0010 pairing reference record extension
  · exact sourceDecisionBlock0011 pairing reference record extension
  · exact sourceDecisionBlock0100 pairing reference record extension
  · exact sourceDecisionBlock0101 pairing reference record extension
  · exact sourceDecisionBlock0110 pairing reference record extension
  · exact sourceDecisionBlock0111 pairing reference record extension
  · exact sourceDecisionBlock1000 pairing reference record extension
  · exact sourceDecisionBlock1001 pairing reference record extension
  · exact sourceDecisionBlock1010 pairing reference record extension
  · exact sourceDecisionBlock1011 pairing reference record extension
  · exact sourceDecisionBlock1100 pairing reference record extension
  · exact sourceDecisionBlock1101 pairing reference record extension
  · exact sourceDecisionBlock1110 pairing reference record extension
  · exact sourceDecisionBlock1111 pairing reference record extension

theorem identityCriterion (value : Identity) : SFT.Host.Text.equal (identityName value) "exact-half-reaction-identity" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem speciesCriterion (value : Species) : SFT.Host.Text.equal (speciesName value) "complete-species-phase-carrier" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem transferCriterion (value : Transfer) : SFT.Host.Text.equal (transferName value) "positive-count-of-held-electron-carriers" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem orientationCriterion (value : Orientation) : SFT.Host.Text.equal (orientationName value) "held-source-terminal-orientation" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem pairingCriterion (value : Pairing) : SFT.Host.Text.equal (pairingName value) "exact-inverse-half-reaction-pair" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem referenceCriterion (value : Reference) : SFT.Host.Text.equal (referenceName value) "held-reference-half-cell-identity" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem recordCriterion (value : Record) : SFT.Host.Text.equal (recordName value) "complete-half-reaction-record" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem extensionCriterion (value : Extension) : SFT.Host.Text.equal (extensionName value) "fresh-species-successor-preserves-prior-record" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [identityCriterion, speciesCriterion, transferCriterion, orientationCriterion, pairingCriterion, referenceCriterion, recordCriterion, extensionCriterion]
  cases c with
  | mk identity species transfer orientation pairing reference record extension =>
    cases identity <;> cases species <;> cases transfer <;> cases orientation <;> cases pairing <;> cases reference <;> cases record <;> cases extension
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.identity = .admitted ∧ c.species = .admitted ∧ c.transfer = .admitted ∧ c.orientation = .admitted ∧ c.pairing = .admitted ∧ c.reference = .admitted ∧ c.record = .admitted ∧ c.extension = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk identity species transfer orientation pairing reference record extension =>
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

theorem species_rejected_rejected (c : Candidate) (h : c.species = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.species eq
    rw [h] at field
    cases field

theorem transfer_rejected_rejected (c : Candidate) (h : c.transfer = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.transfer eq
    rw [h] at field
    cases field

theorem orientation_rejected_rejected (c : Candidate) (h : c.orientation = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.orientation eq
    rw [h] at field
    cases field

theorem pairing_rejected_rejected (c : Candidate) (h : c.pairing = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.pairing eq
    rw [h] at field
    cases field

theorem reference_rejected_rejected (c : Candidate) (h : c.reference = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.reference eq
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

end SFT.Chemistry.HalfReactionOrientationGrammar
