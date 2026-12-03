import «work».InfraredLineIntensityCarrier2029
import SFT.Foundation.CommonRefinement
namespace SFT.Physics.InfraredLineIntensityGrammar
open SFT.Foundation
set_option maxRecDepth 20000

inductive Carrier where
  | rejected | admitted

def carrierName : Carrier → String
  | .rejected => "detached-ir-number"
  | .admitted => "held-molecule-and-phase"

inductive States where
  | rejected | admitted

def statesName : States → String
  | .rejected => "peak-without-vibrational-states"
  | .admitted => "held-initial-final-vibrational-states"

inductive Coordinate where
  | rejected | admitted

def coordinateName : Coordinate → String
  | .rejected => "signed-floating-wavenumber"
  | .admitted => "exact-positive-line-coordinate-or-EmptyOne"

inductive Response where
  | rejected | admitted

def responseName : Response → String
  | .rejected => "arbitrary-absorbance-height"
  | .admitted => "exact-counted-transmission-response-or-EmptyOne"

inductive Selection where
  | rejected | admitted

def selectionName : Selection → String
  | .rejected => "imported-ir-selection-rule"
  | .admitted => "held-dipole-state-transformation"

inductive Condition where
  | rejected | admitted

def conditionName : Condition → String
  | .rejected => "unconditioned-spectrum"
  | .admitted => "held-complete-measurement-condition"

inductive Custody where
  | rejected | admitted

def custodyName : Custody → String
  | .rejected => "selected-strong-bands"
  | .admitted => "complete-line-error-bound-absence-custody"

inductive Extension where
  | rejected | admitted

def extensionName : Extension → String
  | .rejected => "refitted-added-spectrum"
  | .admitted => "successor-appends-without-changing-prior-lines"

structure Candidate where
  carrier : Carrier
  states : States
  coordinate : Coordinate
  response : Response
  selection : Selection
  condition : Condition
  custody : Custody
  extension : Extension

def sourceFields (c : Candidate) : List String := [carrierName c.carrier, statesName c.states, coordinateName c.coordinate, responseName c.response, selectionName c.selection, conditionName c.condition, custodyName c.custody, extensionName c.extension]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "carrier=" (carrierName c.carrier), SFT.Host.Text.append "states=" (statesName c.states), SFT.Host.Text.append "coordinate=" (coordinateName c.coordinate), SFT.Host.Text.append "response=" (responseName c.response), SFT.Host.Text.append "selection=" (selectionName c.selection), SFT.Host.Text.append "condition=" (conditionName c.condition), SFT.Host.Text.append "custody=" (custodyName c.custody), SFT.Host.Text.append "extension=" (extensionName c.extension)]
def survivorId : String := "held-molecule-and-phase__held-initial-final-vibrational-states__exact-positive-line-coordinate-or-EmptyOne__exact-counted-transmission-response-or-EmptyOne__held-dipole-state-transformation__held-complete-measurement-condition__complete-line-error-bound-absence-custody__successor-appends-without-changing-prior-lines"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (carrierName c.carrier) "held-molecule-and-phase" &&
  SFT.Host.Text.equal (statesName c.states) "held-initial-final-vibrational-states" &&
  SFT.Host.Text.equal (coordinateName c.coordinate) "exact-positive-line-coordinate-or-EmptyOne" &&
  SFT.Host.Text.equal (responseName c.response) "exact-counted-transmission-response-or-EmptyOne" &&
  SFT.Host.Text.equal (selectionName c.selection) "held-dipole-state-transformation" &&
  SFT.Host.Text.equal (conditionName c.condition) "held-complete-measurement-condition" &&
  SFT.Host.Text.equal (custodyName c.custody) "complete-line-error-bound-absence-custody" &&
  SFT.Host.Text.equal (extensionName c.extension) "successor-appends-without-changing-prior-lines"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (carrierName c.carrier) "held-molecule-and-phase") then "A number does not identify its molecule." else
  if !(SFT.Host.Text.equal (statesName c.states) "held-initial-final-vibrational-states") then "A peak alone loses both state endpoints." else
  if !(SFT.Host.Text.equal (coordinateName c.coordinate) "exact-positive-line-coordinate-or-EmptyOne") then "A signed float is not a native coordinate." else
  if !(SFT.Host.Text.equal (responseName c.response) "exact-counted-transmission-response-or-EmptyOne") then "An arbitrary height loses counted comparison support." else
  if !(SFT.Host.Text.equal (selectionName c.selection) "held-dipole-state-transformation") then "A named convention cannot replace the derived state distinction." else
  if !(SFT.Host.Text.equal (conditionName c.condition) "held-complete-measurement-condition") then "Phase, temperature and instrument boundary affect observation." else
  if !(SFT.Host.Text.equal (custodyName c.custody) "complete-line-error-bound-absence-custody") then "Peak selection erases weak and adverse rows." else
  if !(SFT.Host.Text.equal (extensionName c.extension) "successor-appends-without-changing-prior-lines") then "Refitting can change prior evidence." else
  "held-molecule-and-phase__held-initial-final-vibrational-states__exact-positive-line-coordinate-or-EmptyOne__exact-counted-transmission-response-or-EmptyOne__held-dipole-state-transformation__held-complete-measurement-condition__complete-line-error-bound-absence-custody__successor-appends-without-changing-prior-lines"

def generationRule : String := "Generate the literal product of the eight frozen ANAL-012 custody decisions."
def grammarBoundary : String := "Eight binary dimensions exhaust the registered ANAL-012 carrier, relation, exact-support, condition, custody and extension forms; 2^8 = 256 generated candidates."

def candidates : List Candidate :=
  ([Carrier.rejected,Carrier.admitted]).flatMap fun carrier =>
  ([States.rejected,States.admitted]).flatMap fun states =>
  ([Coordinate.rejected,Coordinate.admitted]).flatMap fun coordinate =>
  ([Response.rejected,Response.admitted]).flatMap fun response =>
  ([Selection.rejected,Selection.admitted]).flatMap fun selection =>
  ([Condition.rejected,Condition.admitted]).flatMap fun condition =>
  ([Custody.rejected,Custody.admitted]).flatMap fun custody =>
  ([Extension.rejected,Extension.admitted]).map fun extension =>
  ⟨carrier,states,coordinate,response,selection,condition,custody,extension⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk carrier states coordinate response selection condition custody extension =>
    have hcarrier : carrier ∈ [Carrier.rejected,Carrier.admitted] := by
      cases carrier <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hstates : states ∈ [States.rejected,States.admitted] := by
      cases states <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcoordinate : coordinate ∈ [Coordinate.rejected,Coordinate.admitted] := by
      cases coordinate <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hresponse : response ∈ [Response.rejected,Response.admitted] := by
      cases response <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hselection : selection ∈ [Selection.rejected,Selection.admitted] := by
      cases selection <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcondition : condition ∈ [Condition.rejected,Condition.admitted] := by
      cases condition <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcustody : custody ∈ [Custody.rejected,Custody.admitted] := by
      cases custody <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hextension : extension ∈ [Extension.rejected,Extension.admitted] := by
      cases extension <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ carrier _ hcarrier
    apply CommonRefinement.memFlatMap _ _ states _ hstates
    apply CommonRefinement.memFlatMap _ _ coordinate _ hcoordinate
    apply CommonRefinement.memFlatMap _ _ response _ hresponse
    apply CommonRefinement.memFlatMap _ _ selection _ hselection
    apply CommonRefinement.memFlatMap _ _ condition _ hcondition
    apply CommonRefinement.memFlatMap _ _ custody _ hcustody
    exact Count.TraceDerivation.memMap _ extension _ hextension

set_option maxHeartbeats 20000000 in
theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
  cases c with
  | mk carrier states coordinate response selection condition custody extension =>
    cases carrier <;> cases states <;> cases coordinate <;> cases response <;> cases selection <;> cases condition <;> cases custody <;> cases extension
    all_goals rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  cases c with
  | mk carrier states coordinate response selection condition custody extension =>
    cases carrier <;> cases states <;> cases coordinate <;> cases response <;> cases selection <;> cases condition <;> cases custody <;> cases extension
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.carrier = .admitted ∧ c.states = .admitted ∧ c.coordinate = .admitted ∧ c.response = .admitted ∧ c.selection = .admitted ∧ c.condition = .admitted ∧ c.custody = .admitted ∧ c.extension = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk carrier states coordinate response selection condition custody extension =>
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

theorem coordinate_rejected_rejected (c : Candidate) (h : c.coordinate = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.coordinate eq
    rw [h] at field
    cases field

theorem response_rejected_rejected (c : Candidate) (h : c.response = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.response eq
    rw [h] at field
    cases field

theorem selection_rejected_rejected (c : Candidate) (h : c.selection = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.selection eq
    rw [h] at field
    cases field

theorem condition_rejected_rejected (c : Candidate) (h : c.condition = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.condition eq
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

end SFT.Physics.InfraredLineIntensityGrammar
