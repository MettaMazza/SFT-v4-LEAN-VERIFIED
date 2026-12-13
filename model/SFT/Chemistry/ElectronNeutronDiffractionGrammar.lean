import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.ElectronNeutronDiffractionGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Carrier where
  | rejected | admitted

def carrierName : Carrier → String
  | .rejected => "diffraction-without-material"
  | .admitted => "held-material-phase-and-composition"

inductive Probe where
  | rejected | admitted

def probeName : Probe → String
  | .rejected => "probe-agnostic-pattern"
  | .admitted => "held-electron-or-neutron-probe"

inductive Handoff where
  | rejected | admitted

def handoffName : Handoff → String
  | .rejected => "chemistry-invents-probe-law"
  | .admitted => "explicit-physics-scattering-handoff"

inductive Support where
  | rejected | admitted

def supportName : Support → String
  | .rejected => "peaks-without-reciprocal-state"
  | .admitted => "held-reciprocal-and-site-support"

inductive Coordinate where
  | rejected | admitted

def coordinateName : Coordinate → String
  | .rejected => "floating-diffraction-coordinate"
  | .admitted => "exact-positive-diffraction-coordinate-or-EmptyOne"

inductive Correspondence where
  | rejected | admitted

def correspondenceName : Correspondence → String
  | .rejected => "same-response-for-both-probes"
  | .admitted => "probe-specific-structure-response-correspondence"

inductive Custody where
  | rejected | admitted

def custodyName : Custody → String
  | .rejected => "selected-agreeing-reflections"
  | .admitted => "complete-probe-reflection-error-custody"

inductive Extension where
  | rejected | admitted

def extensionName : Extension → String
  | .rejected => "refitted-mixed-probe-pattern"
  | .admitted => "successor-appends-probe-records-without-conflation"

set_option genInjectivity false in
structure Candidate where
  carrier : Carrier
  probe : Probe
  handoff : Handoff
  support : Support
  coordinate : Coordinate
  correspondence : Correspondence
  custody : Custody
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


def sourceFields (c : Candidate) : List String := [carrierName c.carrier, probeName c.probe, handoffName c.handoff, supportName c.support, coordinateName c.coordinate, correspondenceName c.correspondence, custodyName c.custody, extensionName c.extension]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "carrier=" (carrierName c.carrier), SFT.Host.Text.append "probe=" (probeName c.probe), SFT.Host.Text.append "handoff=" (handoffName c.handoff), SFT.Host.Text.append "support=" (supportName c.support), SFT.Host.Text.append "coordinate=" (coordinateName c.coordinate), SFT.Host.Text.append "correspondence=" (correspondenceName c.correspondence), SFT.Host.Text.append "custody=" (custodyName c.custody), SFT.Host.Text.append "extension=" (extensionName c.extension)]
def survivorId : String := "held-material-phase-and-composition__held-electron-or-neutron-probe__explicit-physics-scattering-handoff__held-reciprocal-and-site-support__exact-positive-diffraction-coordinate-or-EmptyOne__probe-specific-structure-response-correspondence__complete-probe-reflection-error-custody__successor-appends-probe-records-without-conflation"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (carrierName c.carrier) "held-material-phase-and-composition" &&
  SFT.Host.Text.equal (probeName c.probe) "held-electron-or-neutron-probe" &&
  SFT.Host.Text.equal (handoffName c.handoff) "explicit-physics-scattering-handoff" &&
  SFT.Host.Text.equal (supportName c.support) "held-reciprocal-and-site-support" &&
  SFT.Host.Text.equal (coordinateName c.coordinate) "exact-positive-diffraction-coordinate-or-EmptyOne" &&
  SFT.Host.Text.equal (correspondenceName c.correspondence) "probe-specific-structure-response-correspondence" &&
  SFT.Host.Text.equal (custodyName c.custody) "complete-probe-reflection-error-custody" &&
  SFT.Host.Text.equal (extensionName c.extension) "successor-appends-probe-records-without-conflation"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (carrierName c.carrier) "held-material-phase-and-composition") then "A pattern alone loses material identity." else
  if !(SFT.Host.Text.equal (probeName c.probe) "held-electron-or-neutron-probe") then "Electron and neutron interactions cannot be conflated." else
  if !(SFT.Host.Text.equal (handoffName c.handoff) "explicit-physics-scattering-handoff") then "Probe scattering belongs to Physics." else
  if !(SFT.Host.Text.equal (supportName c.support) "held-reciprocal-and-site-support") then "Peaks alone lose structural support." else
  if !(SFT.Host.Text.equal (coordinateName c.coordinate) "exact-positive-diffraction-coordinate-or-EmptyOne") then "A float is not native exact support." else
  if !(SFT.Host.Text.equal (correspondenceName c.correspondence) "probe-specific-structure-response-correspondence") then "Different probes retain different response relations." else
  if !(SFT.Host.Text.equal (custodyName c.custody) "complete-probe-reflection-error-custody") then "Agreement selection erases adverse rows." else
  if !(SFT.Host.Text.equal (extensionName c.extension) "successor-appends-probe-records-without-conflation") then "Refitting can change prior evidence." else
  "held-material-phase-and-composition__held-electron-or-neutron-probe__explicit-physics-scattering-handoff__held-reciprocal-and-site-support__exact-positive-diffraction-coordinate-or-EmptyOne__probe-specific-structure-response-correspondence__complete-probe-reflection-error-custody__successor-appends-probe-records-without-conflation"

def generationRule : String := "Generate the literal product of the eight frozen ANAL-017 custody decisions."
def grammarBoundary : String := "Eight binary dimensions exhaust the registered ANAL-017 carrier, relation, exact-support, condition, custody and extension forms; 2^8 = 256 generated candidates."

def candidates : List Candidate :=
  ([Carrier.rejected,Carrier.admitted]).flatMap fun carrier =>
  ([Probe.rejected,Probe.admitted]).flatMap fun probe =>
  ([Handoff.rejected,Handoff.admitted]).flatMap fun handoff =>
  ([Support.rejected,Support.admitted]).flatMap fun support =>
  ([Coordinate.rejected,Coordinate.admitted]).flatMap fun coordinate =>
  ([Correspondence.rejected,Correspondence.admitted]).flatMap fun correspondence =>
  ([Custody.rejected,Custody.admitted]).flatMap fun custody =>
  ([Extension.rejected,Extension.admitted]).map fun extension =>
  ⟨carrier,probe,handoff,support,coordinate,correspondence,custody,extension⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk carrier probe handoff support coordinate correspondence custody extension =>
    have hcarrier : carrier ∈ [Carrier.rejected,Carrier.admitted] := by
      cases carrier <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hprobe : probe ∈ [Probe.rejected,Probe.admitted] := by
      cases probe <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hhandoff : handoff ∈ [Handoff.rejected,Handoff.admitted] := by
      cases handoff <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hsupport : support ∈ [Support.rejected,Support.admitted] := by
      cases support <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcoordinate : coordinate ∈ [Coordinate.rejected,Coordinate.admitted] := by
      cases coordinate <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcorrespondence : correspondence ∈ [Correspondence.rejected,Correspondence.admitted] := by
      cases correspondence <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcustody : custody ∈ [Custody.rejected,Custody.admitted] := by
      cases custody <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hextension : extension ∈ [Extension.rejected,Extension.admitted] := by
      cases extension <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ carrier _ hcarrier
    apply CommonRefinement.memFlatMap _ _ probe _ hprobe
    apply CommonRefinement.memFlatMap _ _ handoff _ hhandoff
    apply CommonRefinement.memFlatMap _ _ support _ hsupport
    apply CommonRefinement.memFlatMap _ _ coordinate _ hcoordinate
    apply CommonRefinement.memFlatMap _ _ correspondence _ hcorrespondence
    apply CommonRefinement.memFlatMap _ _ custody _ hcustody
    exact Count.TraceDerivation.memMap _ extension _ hextension

theorem sourceDecisionBlock0000 (coordinate : Coordinate) (correspondence : Correspondence) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,coordinate,correspondence,custody,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,coordinate,correspondence,custody,extension⟩ := by
 cases coordinate <;> cases correspondence <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock0001 (coordinate : Coordinate) (correspondence : Correspondence) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,coordinate,correspondence,custody,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,coordinate,correspondence,custody,extension⟩ := by
 cases coordinate <;> cases correspondence <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock0010 (coordinate : Coordinate) (correspondence : Correspondence) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,coordinate,correspondence,custody,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,coordinate,correspondence,custody,extension⟩ := by
 cases coordinate <;> cases correspondence <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock0011 (coordinate : Coordinate) (correspondence : Correspondence) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,coordinate,correspondence,custody,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,coordinate,correspondence,custody,extension⟩ := by
 cases coordinate <;> cases correspondence <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock0100 (coordinate : Coordinate) (correspondence : Correspondence) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,coordinate,correspondence,custody,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,coordinate,correspondence,custody,extension⟩ := by
 cases coordinate <;> cases correspondence <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock0101 (coordinate : Coordinate) (correspondence : Correspondence) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,coordinate,correspondence,custody,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,coordinate,correspondence,custody,extension⟩ := by
 cases coordinate <;> cases correspondence <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock0110 (coordinate : Coordinate) (correspondence : Correspondence) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,coordinate,correspondence,custody,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,coordinate,correspondence,custody,extension⟩ := by
 cases coordinate <;> cases correspondence <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock0111 (coordinate : Coordinate) (correspondence : Correspondence) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,coordinate,correspondence,custody,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,coordinate,correspondence,custody,extension⟩ := by
 cases coordinate <;> cases correspondence <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1000 (coordinate : Coordinate) (correspondence : Correspondence) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,coordinate,correspondence,custody,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,coordinate,correspondence,custody,extension⟩ := by
 cases coordinate <;> cases correspondence <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1001 (coordinate : Coordinate) (correspondence : Correspondence) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,coordinate,correspondence,custody,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,coordinate,correspondence,custody,extension⟩ := by
 cases coordinate <;> cases correspondence <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1010 (coordinate : Coordinate) (correspondence : Correspondence) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,coordinate,correspondence,custody,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,coordinate,correspondence,custody,extension⟩ := by
 cases coordinate <;> cases correspondence <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1011 (coordinate : Coordinate) (correspondence : Correspondence) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,coordinate,correspondence,custody,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,coordinate,correspondence,custody,extension⟩ := by
 cases coordinate <;> cases correspondence <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1100 (coordinate : Coordinate) (correspondence : Correspondence) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,coordinate,correspondence,custody,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,coordinate,correspondence,custody,extension⟩ := by
 cases coordinate <;> cases correspondence <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1101 (coordinate : Coordinate) (correspondence : Correspondence) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,coordinate,correspondence,custody,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,coordinate,correspondence,custody,extension⟩ := by
 cases coordinate <;> cases correspondence <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1110 (coordinate : Coordinate) (correspondence : Correspondence) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,coordinate,correspondence,custody,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,coordinate,correspondence,custody,extension⟩ := by
 cases coordinate <;> cases correspondence <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1111 (coordinate : Coordinate) (correspondence : Correspondence) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,coordinate,correspondence,custody,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,coordinate,correspondence,custody,extension⟩ := by
 cases coordinate <;> cases correspondence <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk carrier probe handoff support coordinate correspondence custody extension =>
  cases carrier <;> cases probe <;> cases handoff <;> cases support
  · exact sourceDecisionBlock0000 coordinate correspondence custody extension
  · exact sourceDecisionBlock0001 coordinate correspondence custody extension
  · exact sourceDecisionBlock0010 coordinate correspondence custody extension
  · exact sourceDecisionBlock0011 coordinate correspondence custody extension
  · exact sourceDecisionBlock0100 coordinate correspondence custody extension
  · exact sourceDecisionBlock0101 coordinate correspondence custody extension
  · exact sourceDecisionBlock0110 coordinate correspondence custody extension
  · exact sourceDecisionBlock0111 coordinate correspondence custody extension
  · exact sourceDecisionBlock1000 coordinate correspondence custody extension
  · exact sourceDecisionBlock1001 coordinate correspondence custody extension
  · exact sourceDecisionBlock1010 coordinate correspondence custody extension
  · exact sourceDecisionBlock1011 coordinate correspondence custody extension
  · exact sourceDecisionBlock1100 coordinate correspondence custody extension
  · exact sourceDecisionBlock1101 coordinate correspondence custody extension
  · exact sourceDecisionBlock1110 coordinate correspondence custody extension
  · exact sourceDecisionBlock1111 coordinate correspondence custody extension

theorem carrierCriterion (value : Carrier) : SFT.Host.Text.equal (carrierName value) "held-material-phase-and-composition" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem probeCriterion (value : Probe) : SFT.Host.Text.equal (probeName value) "held-electron-or-neutron-probe" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem handoffCriterion (value : Handoff) : SFT.Host.Text.equal (handoffName value) "explicit-physics-scattering-handoff" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem supportCriterion (value : Support) : SFT.Host.Text.equal (supportName value) "held-reciprocal-and-site-support" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem coordinateCriterion (value : Coordinate) : SFT.Host.Text.equal (coordinateName value) "exact-positive-diffraction-coordinate-or-EmptyOne" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem correspondenceCriterion (value : Correspondence) : SFT.Host.Text.equal (correspondenceName value) "probe-specific-structure-response-correspondence" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem custodyCriterion (value : Custody) : SFT.Host.Text.equal (custodyName value) "complete-probe-reflection-error-custody" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem extensionCriterion (value : Extension) : SFT.Host.Text.equal (extensionName value) "successor-appends-probe-records-without-conflation" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [carrierCriterion, probeCriterion, handoffCriterion, supportCriterion, coordinateCriterion, correspondenceCriterion, custodyCriterion, extensionCriterion]
  cases c with
  | mk carrier probe handoff support coordinate correspondence custody extension =>
    cases carrier <;> cases probe <;> cases handoff <;> cases support <;> cases coordinate <;> cases correspondence <;> cases custody <;> cases extension
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.carrier = .admitted ∧ c.probe = .admitted ∧ c.handoff = .admitted ∧ c.support = .admitted ∧ c.coordinate = .admitted ∧ c.correspondence = .admitted ∧ c.custody = .admitted ∧ c.extension = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk carrier probe handoff support coordinate correspondence custody extension =>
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

theorem probe_rejected_rejected (c : Candidate) (h : c.probe = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.probe eq
    rw [h] at field
    cases field

theorem handoff_rejected_rejected (c : Candidate) (h : c.handoff = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.handoff eq
    rw [h] at field
    cases field

theorem support_rejected_rejected (c : Candidate) (h : c.support = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.support eq
    rw [h] at field
    cases field

theorem coordinate_rejected_rejected (c : Candidate) (h : c.coordinate = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.coordinate eq
    rw [h] at field
    cases field

theorem correspondence_rejected_rejected (c : Candidate) (h : c.correspondence = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.correspondence eq
    rw [h] at field
    cases field

theorem custody_rejected_rejected (c : Candidate) (h : c.custody = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.custody eq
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

end SFT.Chemistry.ElectronNeutronDiffractionGrammar
