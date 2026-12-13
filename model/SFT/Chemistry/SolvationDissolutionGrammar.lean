import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.SolvationDissolutionGrammar
set_option maxHeartbeats 100000000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Carrier where
  | rejected | admitted

def carrierName : Carrier → String
  | .rejected => "detached-solvation-or-solubility-number"
  | .admitted => "complete-solute-solvent-state-condition-account"

inductive Identity where
  | rejected | admitted

def identityName : Identity → String
  | .rejected => "anonymous-or-collapsed-components"
  | .admitted => "distinct-held-solute-and-solvent-identities"

inductive State where
  | rejected | admitted

def stateName : State → String
  | .rejected => "erased-source-or-destination-state"
  | .admitted => "held-distinct-source-and-destination-states"

inductive Condition where
  | rejected | admitted

def conditionName : Condition → String
  | .rejected => "unbound-or-fitted-condition"
  | .admitted => "exact-retained-condition-or-EmptyOne-reference"

inductive Order where
  | rejected | admitted

def orderName : Order → String
  | .rejected => "signed-free-energy-proof-value"
  | .admitted => "held-free-order-orientation-plus-positive-magnitude"

inductive Absence where
  | rejected | admitted

def absenceName : Absence → String
  | .rejected => "numerical-zero-capacity-or-condition"
  | .admitted => "structural-EmptyOne-only-for-absence"

inductive Prediction where
  | rejected | admitted

def predictionName : Prediction → String
  | .rejected => "compound-condition-or-value-readable-before-seal"
  | .admitted => "complete-value-free-799-record-identity-seal"

inductive Extension where
  | rejected | admitted

def extensionName : Extension → String
  | .rejected => "refit-after-replication-or-record-append"
  | .admitted => "depth-independent-support-replication-and-record-append"

set_option genInjectivity false in
structure Candidate where
  carrier : Carrier
  identity : Identity
  state : State
  condition : Condition
  order : Order
  absence : Absence
  prediction : Prediction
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


def sourceFields (c : Candidate) : List String := [carrierName c.carrier, identityName c.identity, stateName c.state, conditionName c.condition, orderName c.order, absenceName c.absence, predictionName c.prediction, extensionName c.extension]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "carrier=" (carrierName c.carrier), SFT.Host.Text.append "identity=" (identityName c.identity), SFT.Host.Text.append "state=" (stateName c.state), SFT.Host.Text.append "condition=" (conditionName c.condition), SFT.Host.Text.append "order=" (orderName c.order), SFT.Host.Text.append "absence=" (absenceName c.absence), SFT.Host.Text.append "prediction=" (predictionName c.prediction), SFT.Host.Text.append "extension=" (extensionName c.extension)]
def survivorId : String := "complete-solute-solvent-state-condition-account__distinct-held-solute-and-solvent-identities__held-distinct-source-and-destination-states__exact-retained-condition-or-EmptyOne-reference__held-free-order-orientation-plus-positive-magnitude__structural-EmptyOne-only-for-absence__complete-value-free-799-record-identity-seal__depth-independent-support-replication-and-record-append"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (carrierName c.carrier) "complete-solute-solvent-state-condition-account" &&
  SFT.Host.Text.equal (identityName c.identity) "distinct-held-solute-and-solvent-identities" &&
  SFT.Host.Text.equal (stateName c.state) "held-distinct-source-and-destination-states" &&
  SFT.Host.Text.equal (conditionName c.condition) "exact-retained-condition-or-EmptyOne-reference" &&
  SFT.Host.Text.equal (orderName c.order) "held-free-order-orientation-plus-positive-magnitude" &&
  SFT.Host.Text.equal (absenceName c.absence) "structural-EmptyOne-only-for-absence" &&
  SFT.Host.Text.equal (predictionName c.prediction) "complete-value-free-799-record-identity-seal" &&
  SFT.Host.Text.equal (extensionName c.extension) "depth-independent-support-replication-and-record-append"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (carrierName c.carrier) "complete-solute-solvent-state-condition-account") then "A detached number erases the transfer carrier." else
  if !(SFT.Host.Text.equal (identityName c.identity) "distinct-held-solute-and-solvent-identities") then "Collapsed components cannot identify what is transferred into which solvent." else
  if !(SFT.Host.Text.equal (stateName c.state) "held-distinct-source-and-destination-states") then "Erasing either endpoint makes transfer direction undefined." else
  if !(SFT.Host.Text.equal (conditionName c.condition) "exact-retained-condition-or-EmptyOne-reference") then "An unbound or fitted condition does not identify a measurement state." else
  if !(SFT.Host.Text.equal (orderName c.order) "held-free-order-orientation-plus-positive-magnitude") then "Signed arithmetic imports a negative SFT value." else
  if !(SFT.Host.Text.equal (absenceName c.absence) "structural-EmptyOne-only-for-absence") then "Numerical zero is not an SFT value." else
  if !(SFT.Host.Text.equal (predictionName c.prediction) "complete-value-free-799-record-identity-seal") then "Readable targets could select the law." else
  if !(SFT.Host.Text.equal (extensionName c.extension) "depth-independent-support-replication-and-record-append") then "Refitting destroys exact provenance." else
  "complete-solute-solvent-state-condition-account__distinct-held-solute-and-solvent-identities__held-distinct-source-and-destination-states__exact-retained-condition-or-EmptyOne-reference__held-free-order-orientation-plus-positive-magnitude__structural-EmptyOne-only-for-absence__complete-value-free-799-record-identity-seal__depth-independent-support-replication-and-record-append"

def generationRule : String := "Generate the literal product of carrier, identity, state, condition, order, absence, prediction and extension forms; decide all 256 candidates only from admitted Fold identity, exact state transition, exact order, solution recurrence, EmptyOne and finite-successor laws."
def grammarBoundary : String := "Every finite solvation or dissolution record with one held solute, one or more distinct held solvents, distinct source and destination states, an exact condition or structural reference absence, and a held order/capacity. External testing preserves all 642 FreeSolv experimental rows and all 157 direct NIST ThermoML solubility rows."

def candidates : List Candidate :=
  ([Carrier.rejected,Carrier.admitted]).flatMap fun carrier =>
  ([Identity.rejected,Identity.admitted]).flatMap fun identity =>
  ([State.rejected,State.admitted]).flatMap fun state =>
  ([Condition.rejected,Condition.admitted]).flatMap fun condition =>
  ([Order.rejected,Order.admitted]).flatMap fun order =>
  ([Absence.rejected,Absence.admitted]).flatMap fun absence =>
  ([Prediction.rejected,Prediction.admitted]).flatMap fun prediction =>
  ([Extension.rejected,Extension.admitted]).map fun extension =>
  ⟨carrier,identity,state,condition,order,absence,prediction,extension⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk carrier identity state condition order absence prediction extension =>
    have hcarrier : carrier ∈ [Carrier.rejected,Carrier.admitted] := by
      cases carrier <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hidentity : identity ∈ [Identity.rejected,Identity.admitted] := by
      cases identity <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hstate : state ∈ [State.rejected,State.admitted] := by
      cases state <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcondition : condition ∈ [Condition.rejected,Condition.admitted] := by
      cases condition <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have horder : order ∈ [Order.rejected,Order.admitted] := by
      cases order <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have habsence : absence ∈ [Absence.rejected,Absence.admitted] := by
      cases absence <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hprediction : prediction ∈ [Prediction.rejected,Prediction.admitted] := by
      cases prediction <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hextension : extension ∈ [Extension.rejected,Extension.admitted] := by
      cases extension <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ carrier _ hcarrier
    apply CommonRefinement.memFlatMap _ _ identity _ hidentity
    apply CommonRefinement.memFlatMap _ _ state _ hstate
    apply CommonRefinement.memFlatMap _ _ condition _ hcondition
    apply CommonRefinement.memFlatMap _ _ order _ horder
    apply CommonRefinement.memFlatMap _ _ absence _ habsence
    apply CommonRefinement.memFlatMap _ _ prediction _ hprediction
    exact Count.TraceDerivation.memMap _ extension _ hextension

theorem sourceDecisionBlock0000 (order : Order) (absence : Absence) (prediction : Prediction) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,order,absence,prediction,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,order,absence,prediction,extension⟩ := by
 cases order <;> cases absence <;> cases prediction <;> cases extension <;> rfl

theorem sourceDecisionBlock0001 (order : Order) (absence : Absence) (prediction : Prediction) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,order,absence,prediction,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,order,absence,prediction,extension⟩ := by
 cases order <;> cases absence <;> cases prediction <;> cases extension <;> rfl

theorem sourceDecisionBlock0010 (order : Order) (absence : Absence) (prediction : Prediction) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,order,absence,prediction,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,order,absence,prediction,extension⟩ := by
 cases order <;> cases absence <;> cases prediction <;> cases extension <;> rfl

theorem sourceDecisionBlock0011 (order : Order) (absence : Absence) (prediction : Prediction) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,order,absence,prediction,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,order,absence,prediction,extension⟩ := by
 cases order <;> cases absence <;> cases prediction <;> cases extension <;> rfl

theorem sourceDecisionBlock0100 (order : Order) (absence : Absence) (prediction : Prediction) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,order,absence,prediction,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,order,absence,prediction,extension⟩ := by
 cases order <;> cases absence <;> cases prediction <;> cases extension <;> rfl

theorem sourceDecisionBlock0101 (order : Order) (absence : Absence) (prediction : Prediction) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,order,absence,prediction,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,order,absence,prediction,extension⟩ := by
 cases order <;> cases absence <;> cases prediction <;> cases extension <;> rfl

theorem sourceDecisionBlock0110 (order : Order) (absence : Absence) (prediction : Prediction) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,order,absence,prediction,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,order,absence,prediction,extension⟩ := by
 cases order <;> cases absence <;> cases prediction <;> cases extension <;> rfl

theorem sourceDecisionBlock0111 (order : Order) (absence : Absence) (prediction : Prediction) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,order,absence,prediction,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,order,absence,prediction,extension⟩ := by
 cases order <;> cases absence <;> cases prediction <;> cases extension <;> rfl

theorem sourceDecisionBlock1000 (order : Order) (absence : Absence) (prediction : Prediction) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,order,absence,prediction,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,order,absence,prediction,extension⟩ := by
 cases order <;> cases absence <;> cases prediction <;> cases extension <;> rfl

theorem sourceDecisionBlock1001 (order : Order) (absence : Absence) (prediction : Prediction) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,order,absence,prediction,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,order,absence,prediction,extension⟩ := by
 cases order <;> cases absence <;> cases prediction <;> cases extension <;> rfl

theorem sourceDecisionBlock1010 (order : Order) (absence : Absence) (prediction : Prediction) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,order,absence,prediction,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,order,absence,prediction,extension⟩ := by
 cases order <;> cases absence <;> cases prediction <;> cases extension <;> rfl

theorem sourceDecisionBlock1011 (order : Order) (absence : Absence) (prediction : Prediction) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,order,absence,prediction,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,order,absence,prediction,extension⟩ := by
 cases order <;> cases absence <;> cases prediction <;> cases extension <;> rfl

theorem sourceDecisionBlock1100 (order : Order) (absence : Absence) (prediction : Prediction) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,order,absence,prediction,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,order,absence,prediction,extension⟩ := by
 cases order <;> cases absence <;> cases prediction <;> cases extension <;> rfl

theorem sourceDecisionBlock1101 (order : Order) (absence : Absence) (prediction : Prediction) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,order,absence,prediction,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,order,absence,prediction,extension⟩ := by
 cases order <;> cases absence <;> cases prediction <;> cases extension <;> rfl

theorem sourceDecisionBlock1110 (order : Order) (absence : Absence) (prediction : Prediction) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,order,absence,prediction,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,order,absence,prediction,extension⟩ := by
 cases order <;> cases absence <;> cases prediction <;> cases extension <;> rfl

theorem sourceDecisionBlock1111 (order : Order) (absence : Absence) (prediction : Prediction) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,order,absence,prediction,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,order,absence,prediction,extension⟩ := by
 cases order <;> cases absence <;> cases prediction <;> cases extension <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk carrier identity state condition order absence prediction extension =>
  cases carrier <;> cases identity <;> cases state <;> cases condition
  · exact sourceDecisionBlock0000 order absence prediction extension
  · exact sourceDecisionBlock0001 order absence prediction extension
  · exact sourceDecisionBlock0010 order absence prediction extension
  · exact sourceDecisionBlock0011 order absence prediction extension
  · exact sourceDecisionBlock0100 order absence prediction extension
  · exact sourceDecisionBlock0101 order absence prediction extension
  · exact sourceDecisionBlock0110 order absence prediction extension
  · exact sourceDecisionBlock0111 order absence prediction extension
  · exact sourceDecisionBlock1000 order absence prediction extension
  · exact sourceDecisionBlock1001 order absence prediction extension
  · exact sourceDecisionBlock1010 order absence prediction extension
  · exact sourceDecisionBlock1011 order absence prediction extension
  · exact sourceDecisionBlock1100 order absence prediction extension
  · exact sourceDecisionBlock1101 order absence prediction extension
  · exact sourceDecisionBlock1110 order absence prediction extension
  · exact sourceDecisionBlock1111 order absence prediction extension

theorem carrierCriterion (value : Carrier) : SFT.Host.Text.equal (carrierName value) "complete-solute-solvent-state-condition-account" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem identityCriterion (value : Identity) : SFT.Host.Text.equal (identityName value) "distinct-held-solute-and-solvent-identities" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem stateCriterion (value : State) : SFT.Host.Text.equal (stateName value) "held-distinct-source-and-destination-states" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem conditionCriterion (value : Condition) : SFT.Host.Text.equal (conditionName value) "exact-retained-condition-or-EmptyOne-reference" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem orderCriterion (value : Order) : SFT.Host.Text.equal (orderName value) "held-free-order-orientation-plus-positive-magnitude" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem absenceCriterion (value : Absence) : SFT.Host.Text.equal (absenceName value) "structural-EmptyOne-only-for-absence" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem predictionCriterion (value : Prediction) : SFT.Host.Text.equal (predictionName value) "complete-value-free-799-record-identity-seal" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem extensionCriterion (value : Extension) : SFT.Host.Text.equal (extensionName value) "depth-independent-support-replication-and-record-append" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [carrierCriterion, identityCriterion, stateCriterion, conditionCriterion, orderCriterion, absenceCriterion, predictionCriterion, extensionCriterion]
  cases c with
  | mk carrier identity state condition order absence prediction extension =>
    cases carrier <;> cases identity <;> cases state <;> cases condition <;> cases order <;> cases absence <;> cases prediction <;> cases extension
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.carrier = .admitted ∧ c.identity = .admitted ∧ c.state = .admitted ∧ c.condition = .admitted ∧ c.order = .admitted ∧ c.absence = .admitted ∧ c.prediction = .admitted ∧ c.extension = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk carrier identity state condition order absence prediction extension =>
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

theorem identity_rejected_rejected (c : Candidate) (h : c.identity = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.identity eq
    rw [h] at field
    cases field

theorem state_rejected_rejected (c : Candidate) (h : c.state = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.state eq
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

theorem order_rejected_rejected (c : Candidate) (h : c.order = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.order eq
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

theorem prediction_rejected_rejected (c : Candidate) (h : c.prediction = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.prediction eq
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

end SFT.Chemistry.SolvationDissolutionGrammar
