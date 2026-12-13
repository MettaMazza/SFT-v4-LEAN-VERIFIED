import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.PolymerPhaseTransitionGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Carrier where
  | rejected | admitted

def carrierName : Carrier → String
  | .rejected => "material-name-only"
  | .admitted => "complete-polymer-molecular-carrier"

inductive States where
  | rejected | admitted

def statesName : States → String
  | .rejected => "single-transition-temperature"
  | .admitted => "ordered-complete-condition-state-record"

inductive Phase where
  | rejected | admitted

def phaseName : Phase → String
  | .rejected => "scalar-property-change-only"
  | .admitted => "held-molecular-phase-label-change"

inductive Composition where
  | rejected | admitted

def compositionName : Composition → String
  | .rejected => "composition-erased"
  | .admitted => "composition-and-architecture-retained"

inductive Direction where
  | rejected | admitted

def directionName : Direction → String
  | .rejected => "heating-cooling-conflated"
  | .admitted => "transition-direction-and-hysteresis-held"

inductive Boundary where
  | rejected | admitted

def boundaryName : Boundary → String
  | .rejected => "bulk-performance-imported"
  | .admitted => "chemistry-transition-materials-performance-separated"

inductive Adverse where
  | rejected | admitted

def adverseName : Adverse → String
  | .rejected => "no-change-row-discarded"
  | .admitted => "all-no-change-and-multiple-change-rows-retained"

inductive Certificate where
  | rejected | admitted

def certificateName : Certificate → String
  | .rejected => "temperature-only-output"
  | .admitted => "carrier-states-label-change-direction-and-ownership-trace"

set_option genInjectivity false in
structure Candidate where
  carrier : Carrier
  states : States
  phase : Phase
  composition : Composition
  direction : Direction
  boundary : Boundary
  adverse : Adverse
  certificate : Certificate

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


def sourceFields (c : Candidate) : List String := [carrierName c.carrier, statesName c.states, phaseName c.phase, compositionName c.composition, directionName c.direction, boundaryName c.boundary, adverseName c.adverse, certificateName c.certificate]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "carrier=" (carrierName c.carrier), SFT.Host.Text.append "states=" (statesName c.states), SFT.Host.Text.append "phase=" (phaseName c.phase), SFT.Host.Text.append "composition=" (compositionName c.composition), SFT.Host.Text.append "direction=" (directionName c.direction), SFT.Host.Text.append "boundary=" (boundaryName c.boundary), SFT.Host.Text.append "adverse=" (adverseName c.adverse), SFT.Host.Text.append "certificate=" (certificateName c.certificate)]
def survivorId : String := "complete-polymer-molecular-carrier__ordered-complete-condition-state-record__held-molecular-phase-label-change__composition-and-architecture-retained__transition-direction-and-hysteresis-held__chemistry-transition-materials-performance-separated__all-no-change-and-multiple-change-rows-retained__carrier-states-label-change-direction-and-ownership-trace"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (carrierName c.carrier) "complete-polymer-molecular-carrier" &&
  SFT.Host.Text.equal (statesName c.states) "ordered-complete-condition-state-record" &&
  SFT.Host.Text.equal (phaseName c.phase) "held-molecular-phase-label-change" &&
  SFT.Host.Text.equal (compositionName c.composition) "composition-and-architecture-retained" &&
  SFT.Host.Text.equal (directionName c.direction) "transition-direction-and-hysteresis-held" &&
  SFT.Host.Text.equal (boundaryName c.boundary) "chemistry-transition-materials-performance-separated" &&
  SFT.Host.Text.equal (adverseName c.adverse) "all-no-change-and-multiple-change-rows-retained" &&
  SFT.Host.Text.equal (certificateName c.certificate) "carrier-states-label-change-direction-and-ownership-trace"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (carrierName c.carrier) "complete-polymer-molecular-carrier") then "material-name-only closes a distinction required by carrier." else
  if !(SFT.Host.Text.equal (statesName c.states) "ordered-complete-condition-state-record") then "single-transition-temperature closes a distinction required by states." else
  if !(SFT.Host.Text.equal (phaseName c.phase) "held-molecular-phase-label-change") then "scalar-property-change-only closes a distinction required by phase." else
  if !(SFT.Host.Text.equal (compositionName c.composition) "composition-and-architecture-retained") then "composition-erased closes a distinction required by composition." else
  if !(SFT.Host.Text.equal (directionName c.direction) "transition-direction-and-hysteresis-held") then "heating-cooling-conflated closes a distinction required by direction." else
  if !(SFT.Host.Text.equal (boundaryName c.boundary) "chemistry-transition-materials-performance-separated") then "bulk-performance-imported closes a distinction required by boundary." else
  if !(SFT.Host.Text.equal (adverseName c.adverse) "all-no-change-and-multiple-change-rows-retained") then "no-change-row-discarded closes a distinction required by adverse." else
  if !(SFT.Host.Text.equal (certificateName c.certificate) "carrier-states-label-change-direction-and-ownership-trace") then "temperature-only-output closes a distinction required by certificate." else
  "complete-polymer-molecular-carrier__ordered-complete-condition-state-record__held-molecular-phase-label-change__composition-and-architecture-retained__transition-direction-and-hysteresis-held__chemistry-transition-materials-performance-separated__all-no-change-and-multiple-change-rows-retained__carrier-states-label-change-direction-and-ownership-trace"

def generationRule : String := "Generate the literal product of the eight frozen POLY-011 decisions."
def grammarBoundary : String := "The eight POLY-011 dimensions exhaust the registered carrier, operation, boundary and certificate distinctions."

def candidates : List Candidate :=
  ([Carrier.rejected,Carrier.admitted]).flatMap fun carrier =>
  ([States.rejected,States.admitted]).flatMap fun states =>
  ([Phase.rejected,Phase.admitted]).flatMap fun phase =>
  ([Composition.rejected,Composition.admitted]).flatMap fun composition =>
  ([Direction.rejected,Direction.admitted]).flatMap fun direction =>
  ([Boundary.rejected,Boundary.admitted]).flatMap fun boundary =>
  ([Adverse.rejected,Adverse.admitted]).flatMap fun adverse =>
  ([Certificate.rejected,Certificate.admitted]).map fun certificate =>
  ⟨carrier,states,phase,composition,direction,boundary,adverse,certificate⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk carrier states phase composition direction boundary adverse certificate =>
    have hcarrier : carrier ∈ [Carrier.rejected,Carrier.admitted] := by
      cases carrier <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hstates : states ∈ [States.rejected,States.admitted] := by
      cases states <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hphase : phase ∈ [Phase.rejected,Phase.admitted] := by
      cases phase <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcomposition : composition ∈ [Composition.rejected,Composition.admitted] := by
      cases composition <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hdirection : direction ∈ [Direction.rejected,Direction.admitted] := by
      cases direction <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hboundary : boundary ∈ [Boundary.rejected,Boundary.admitted] := by
      cases boundary <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hadverse : adverse ∈ [Adverse.rejected,Adverse.admitted] := by
      cases adverse <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcertificate : certificate ∈ [Certificate.rejected,Certificate.admitted] := by
      cases certificate <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ carrier _ hcarrier
    apply CommonRefinement.memFlatMap _ _ states _ hstates
    apply CommonRefinement.memFlatMap _ _ phase _ hphase
    apply CommonRefinement.memFlatMap _ _ composition _ hcomposition
    apply CommonRefinement.memFlatMap _ _ direction _ hdirection
    apply CommonRefinement.memFlatMap _ _ boundary _ hboundary
    apply CommonRefinement.memFlatMap _ _ adverse _ hadverse
    exact Count.TraceDerivation.memMap _ certificate _ hcertificate

theorem sourceDecisionBlock0000 (direction : Direction) (boundary : Boundary) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,direction,boundary,adverse,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,direction,boundary,adverse,certificate⟩ := by
 cases direction <;> cases boundary <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock0001 (direction : Direction) (boundary : Boundary) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,direction,boundary,adverse,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,direction,boundary,adverse,certificate⟩ := by
 cases direction <;> cases boundary <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock0010 (direction : Direction) (boundary : Boundary) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,direction,boundary,adverse,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,direction,boundary,adverse,certificate⟩ := by
 cases direction <;> cases boundary <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock0011 (direction : Direction) (boundary : Boundary) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,direction,boundary,adverse,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,direction,boundary,adverse,certificate⟩ := by
 cases direction <;> cases boundary <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock0100 (direction : Direction) (boundary : Boundary) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,direction,boundary,adverse,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,direction,boundary,adverse,certificate⟩ := by
 cases direction <;> cases boundary <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock0101 (direction : Direction) (boundary : Boundary) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,direction,boundary,adverse,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,direction,boundary,adverse,certificate⟩ := by
 cases direction <;> cases boundary <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock0110 (direction : Direction) (boundary : Boundary) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,direction,boundary,adverse,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,direction,boundary,adverse,certificate⟩ := by
 cases direction <;> cases boundary <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock0111 (direction : Direction) (boundary : Boundary) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,direction,boundary,adverse,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,direction,boundary,adverse,certificate⟩ := by
 cases direction <;> cases boundary <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock1000 (direction : Direction) (boundary : Boundary) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,direction,boundary,adverse,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,direction,boundary,adverse,certificate⟩ := by
 cases direction <;> cases boundary <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock1001 (direction : Direction) (boundary : Boundary) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,direction,boundary,adverse,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,direction,boundary,adverse,certificate⟩ := by
 cases direction <;> cases boundary <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock1010 (direction : Direction) (boundary : Boundary) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,direction,boundary,adverse,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,direction,boundary,adverse,certificate⟩ := by
 cases direction <;> cases boundary <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock1011 (direction : Direction) (boundary : Boundary) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,direction,boundary,adverse,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,direction,boundary,adverse,certificate⟩ := by
 cases direction <;> cases boundary <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock1100 (direction : Direction) (boundary : Boundary) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,direction,boundary,adverse,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,direction,boundary,adverse,certificate⟩ := by
 cases direction <;> cases boundary <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock1101 (direction : Direction) (boundary : Boundary) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,direction,boundary,adverse,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,direction,boundary,adverse,certificate⟩ := by
 cases direction <;> cases boundary <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock1110 (direction : Direction) (boundary : Boundary) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,direction,boundary,adverse,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,direction,boundary,adverse,certificate⟩ := by
 cases direction <;> cases boundary <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock1111 (direction : Direction) (boundary : Boundary) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,direction,boundary,adverse,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,direction,boundary,adverse,certificate⟩ := by
 cases direction <;> cases boundary <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk carrier states phase composition direction boundary adverse certificate =>
  cases carrier <;> cases states <;> cases phase <;> cases composition
  · exact sourceDecisionBlock0000 direction boundary adverse certificate
  · exact sourceDecisionBlock0001 direction boundary adverse certificate
  · exact sourceDecisionBlock0010 direction boundary adverse certificate
  · exact sourceDecisionBlock0011 direction boundary adverse certificate
  · exact sourceDecisionBlock0100 direction boundary adverse certificate
  · exact sourceDecisionBlock0101 direction boundary adverse certificate
  · exact sourceDecisionBlock0110 direction boundary adverse certificate
  · exact sourceDecisionBlock0111 direction boundary adverse certificate
  · exact sourceDecisionBlock1000 direction boundary adverse certificate
  · exact sourceDecisionBlock1001 direction boundary adverse certificate
  · exact sourceDecisionBlock1010 direction boundary adverse certificate
  · exact sourceDecisionBlock1011 direction boundary adverse certificate
  · exact sourceDecisionBlock1100 direction boundary adverse certificate
  · exact sourceDecisionBlock1101 direction boundary adverse certificate
  · exact sourceDecisionBlock1110 direction boundary adverse certificate
  · exact sourceDecisionBlock1111 direction boundary adverse certificate

theorem carrierCriterion (value : Carrier) : SFT.Host.Text.equal (carrierName value) "complete-polymer-molecular-carrier" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem statesCriterion (value : States) : SFT.Host.Text.equal (statesName value) "ordered-complete-condition-state-record" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem phaseCriterion (value : Phase) : SFT.Host.Text.equal (phaseName value) "held-molecular-phase-label-change" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem compositionCriterion (value : Composition) : SFT.Host.Text.equal (compositionName value) "composition-and-architecture-retained" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem directionCriterion (value : Direction) : SFT.Host.Text.equal (directionName value) "transition-direction-and-hysteresis-held" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem boundaryCriterion (value : Boundary) : SFT.Host.Text.equal (boundaryName value) "chemistry-transition-materials-performance-separated" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem adverseCriterion (value : Adverse) : SFT.Host.Text.equal (adverseName value) "all-no-change-and-multiple-change-rows-retained" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem certificateCriterion (value : Certificate) : SFT.Host.Text.equal (certificateName value) "carrier-states-label-change-direction-and-ownership-trace" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [carrierCriterion, statesCriterion, phaseCriterion, compositionCriterion, directionCriterion, boundaryCriterion, adverseCriterion, certificateCriterion]
  cases c with
  | mk carrier states phase composition direction boundary adverse certificate =>
    cases carrier <;> cases states <;> cases phase <;> cases composition <;> cases direction <;> cases boundary <;> cases adverse <;> cases certificate
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.carrier = .admitted ∧ c.states = .admitted ∧ c.phase = .admitted ∧ c.composition = .admitted ∧ c.direction = .admitted ∧ c.boundary = .admitted ∧ c.adverse = .admitted ∧ c.certificate = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk carrier states phase composition direction boundary adverse certificate =>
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

theorem states_rejected_rejected (c : Candidate) (h : c.states = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.states eq
    rw [h] at field
    cases field

theorem phase_rejected_rejected (c : Candidate) (h : c.phase = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.phase eq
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

theorem boundary_rejected_rejected (c : Candidate) (h : c.boundary = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.boundary eq
    rw [h] at field
    cases field

theorem adverse_rejected_rejected (c : Candidate) (h : c.adverse = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.adverse eq
    rw [h] at field
    cases field

theorem certificate_rejected_rejected (c : Candidate) (h : c.certificate = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.certificate eq
    rw [h] at field
    cases field

end SFT.Chemistry.PolymerPhaseTransitionGrammar
