import «work».RotationalSpectrumLineCarrier2035
import SFT.Foundation.CommonRefinement
namespace SFT.Physics.RotationalSpectrumLineGrammar
open SFT.Foundation
set_option maxRecDepth 20000

inductive Carrier where
  | rejected | admitted

def carrierName : Carrier → String
  | .rejected => "detached-microwave-line"
  | .admitted => "held-molecule-geometry-isotopologue"

inductive States where
  | rejected | admitted

def statesName : States → String
  | .rejected => "line-without-rotational-states"
  | .admitted => "held-initial-final-rotational-states"

inductive Axis where
  | rejected | admitted

def axisName : Axis → String
  | .rejected => "axis-free-rotational-number"
  | .admitted => "held-molecular-axis-and-symmetry"

inductive Coordinate where
  | rejected | admitted

def coordinateName : Coordinate → String
  | .rejected => "floating-frequency"
  | .admitted => "exact-positive-frequency-or-EmptyOne"

inductive Response where
  | rejected | admitted

def responseName : Response → String
  | .rejected => "arbitrary-line-strength"
  | .admitted => "exact-positive-line-response-or-EmptyOne"

inductive Condition where
  | rejected | admitted

def conditionName : Condition → String
  | .rejected => "unconditioned-catalog-line"
  | .admitted => "held-energy-temperature-unit-condition"

inductive Custody where
  | rejected | admitted

def custodyName : Custody → String
  | .rejected => "selected-detected-lines"
  | .admitted => "complete-frequency-error-intensity-state-custody"

inductive Extension where
  | rejected | admitted

def extensionName : Extension → String
  | .rejected => "refitted-catalog-extension"
  | .admitted => "successor-appends-without-changing-prior-lines"

structure Candidate where
  carrier : Carrier
  states : States
  axis : Axis
  coordinate : Coordinate
  response : Response
  condition : Condition
  custody : Custody
  extension : Extension

def sourceFields (c : Candidate) : List String := [carrierName c.carrier, statesName c.states, axisName c.axis, coordinateName c.coordinate, responseName c.response, conditionName c.condition, custodyName c.custody, extensionName c.extension]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "carrier=" (carrierName c.carrier), SFT.Host.Text.append "states=" (statesName c.states), SFT.Host.Text.append "axis=" (axisName c.axis), SFT.Host.Text.append "coordinate=" (coordinateName c.coordinate), SFT.Host.Text.append "response=" (responseName c.response), SFT.Host.Text.append "condition=" (conditionName c.condition), SFT.Host.Text.append "custody=" (custodyName c.custody), SFT.Host.Text.append "extension=" (extensionName c.extension)]
def survivorId : String := "held-molecule-geometry-isotopologue__held-initial-final-rotational-states__held-molecular-axis-and-symmetry__exact-positive-frequency-or-EmptyOne__exact-positive-line-response-or-EmptyOne__held-energy-temperature-unit-condition__complete-frequency-error-intensity-state-custody__successor-appends-without-changing-prior-lines"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (carrierName c.carrier) "held-molecule-geometry-isotopologue" &&
  SFT.Host.Text.equal (statesName c.states) "held-initial-final-rotational-states" &&
  SFT.Host.Text.equal (axisName c.axis) "held-molecular-axis-and-symmetry" &&
  SFT.Host.Text.equal (coordinateName c.coordinate) "exact-positive-frequency-or-EmptyOne" &&
  SFT.Host.Text.equal (responseName c.response) "exact-positive-line-response-or-EmptyOne" &&
  SFT.Host.Text.equal (conditionName c.condition) "held-energy-temperature-unit-condition" &&
  SFT.Host.Text.equal (custodyName c.custody) "complete-frequency-error-intensity-state-custody" &&
  SFT.Host.Text.equal (extensionName c.extension) "successor-appends-without-changing-prior-lines"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (carrierName c.carrier) "held-molecule-geometry-isotopologue") then "A line does not identify its molecule." else
  if !(SFT.Host.Text.equal (statesName c.states) "held-initial-final-rotational-states") then "A line alone loses quantum-state endpoints." else
  if !(SFT.Host.Text.equal (axisName c.axis) "held-molecular-axis-and-symmetry") then "Geometry-dependent rotation needs a held axis." else
  if !(SFT.Host.Text.equal (coordinateName c.coordinate) "exact-positive-frequency-or-EmptyOne") then "A float is not native exact support." else
  if !(SFT.Host.Text.equal (responseName c.response) "exact-positive-line-response-or-EmptyOne") then "An arbitrary strength loses event support." else
  if !(SFT.Host.Text.equal (conditionName c.condition) "held-energy-temperature-unit-condition") then "Temperature and state-energy boundary matter." else
  if !(SFT.Host.Text.equal (custodyName c.custody) "complete-frequency-error-intensity-state-custody") then "Selection erases errors and predicted/unresolved rows." else
  if !(SFT.Host.Text.equal (extensionName c.extension) "successor-appends-without-changing-prior-lines") then "Refitting can change earlier lines." else
  "held-molecule-geometry-isotopologue__held-initial-final-rotational-states__held-molecular-axis-and-symmetry__exact-positive-frequency-or-EmptyOne__exact-positive-line-response-or-EmptyOne__held-energy-temperature-unit-condition__complete-frequency-error-intensity-state-custody__successor-appends-without-changing-prior-lines"

def generationRule : String := "Generate the literal product of the eight frozen ANAL-015 custody decisions."
def grammarBoundary : String := "Eight binary dimensions exhaust the registered ANAL-015 carrier, relation, exact-support, condition, custody and extension forms; 2^8 = 256 generated candidates."

def candidates : List Candidate :=
  ([Carrier.rejected,Carrier.admitted]).flatMap fun carrier =>
  ([States.rejected,States.admitted]).flatMap fun states =>
  ([Axis.rejected,Axis.admitted]).flatMap fun axis =>
  ([Coordinate.rejected,Coordinate.admitted]).flatMap fun coordinate =>
  ([Response.rejected,Response.admitted]).flatMap fun response =>
  ([Condition.rejected,Condition.admitted]).flatMap fun condition =>
  ([Custody.rejected,Custody.admitted]).flatMap fun custody =>
  ([Extension.rejected,Extension.admitted]).map fun extension =>
  ⟨carrier,states,axis,coordinate,response,condition,custody,extension⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk carrier states axis coordinate response condition custody extension =>
    have hcarrier : carrier ∈ [Carrier.rejected,Carrier.admitted] := by
      cases carrier <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hstates : states ∈ [States.rejected,States.admitted] := by
      cases states <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have haxis : axis ∈ [Axis.rejected,Axis.admitted] := by
      cases axis <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcoordinate : coordinate ∈ [Coordinate.rejected,Coordinate.admitted] := by
      cases coordinate <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hresponse : response ∈ [Response.rejected,Response.admitted] := by
      cases response <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcondition : condition ∈ [Condition.rejected,Condition.admitted] := by
      cases condition <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcustody : custody ∈ [Custody.rejected,Custody.admitted] := by
      cases custody <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hextension : extension ∈ [Extension.rejected,Extension.admitted] := by
      cases extension <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ carrier _ hcarrier
    apply CommonRefinement.memFlatMap _ _ states _ hstates
    apply CommonRefinement.memFlatMap _ _ axis _ haxis
    apply CommonRefinement.memFlatMap _ _ coordinate _ hcoordinate
    apply CommonRefinement.memFlatMap _ _ response _ hresponse
    apply CommonRefinement.memFlatMap _ _ condition _ hcondition
    apply CommonRefinement.memFlatMap _ _ custody _ hcustody
    exact Count.TraceDerivation.memMap _ extension _ hextension

set_option maxHeartbeats 20000000 in
theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
  cases c with
  | mk carrier states axis coordinate response condition custody extension =>
    cases carrier <;> cases states <;> cases axis <;> cases coordinate <;> cases response <;> cases condition <;> cases custody <;> cases extension
    all_goals rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  cases c with
  | mk carrier states axis coordinate response condition custody extension =>
    cases carrier <;> cases states <;> cases axis <;> cases coordinate <;> cases response <;> cases condition <;> cases custody <;> cases extension
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.carrier = .admitted ∧ c.states = .admitted ∧ c.axis = .admitted ∧ c.coordinate = .admitted ∧ c.response = .admitted ∧ c.condition = .admitted ∧ c.custody = .admitted ∧ c.extension = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk carrier states axis coordinate response condition custody extension =>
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

theorem axis_rejected_rejected (c : Candidate) (h : c.axis = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.axis eq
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

end SFT.Physics.RotationalSpectrumLineGrammar
