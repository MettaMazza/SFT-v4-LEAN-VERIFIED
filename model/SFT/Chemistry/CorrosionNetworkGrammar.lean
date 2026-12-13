import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.CorrosionNetworkGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Material where
  | rejected | admitted

def materialName : Material → String
  | .rejected => "material-free-rate"
  | .admitted => "held-material-environment-custody"

inductive Network where
  | rejected | admitted

def networkName : Network → String
  | .rejected => "single-reaction-answer"
  | .admitted => "complete-anodic-cathodic-network"

inductive Events where
  | rejected | admitted

def eventsName : Events → String
  | .rejected => "continuum-loss-rate"
  | .admitted => "positive-counted-path-events"

inductive Resource where
  | rejected | admitted

def resourceName : Resource → String
  | .rejected => "unbounded-corrosion-rate"
  | .admitted => "exact-events-per-resource-ratio"

inductive Coupling where
  | rejected | admitted

def couplingName : Coupling → String
  | .rejected => "independent-fitted-rates"
  | .admitted => "exact-synchronized-path-rate"

inductive Orientation where
  | rejected | admitted

def orientationName : Orientation → String
  | .rejected => "signed-net-current"
  | .admitted => "held-excess-path-orientation"

inductive Balance where
  | rejected | admitted

def balanceName : Balance → String
  | .rejected => "numerical-zero-corrosion-current"
  | .admitted => "structural-EmptyOne-balanced-excess"

inductive Record where
  | rejected | admitted

def recordName : Record → String
  | .rejected => "selected-corrosion-rate"
  | .admitted => "complete-potential-current-rate-mass-loss-vector"

set_option genInjectivity false in
structure Candidate where
  material : Material
  network : Network
  events : Events
  resource : Resource
  coupling : Coupling
  orientation : Orientation
  balance : Balance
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


def sourceFields (c : Candidate) : List String := [materialName c.material, networkName c.network, eventsName c.events, resourceName c.resource, couplingName c.coupling, orientationName c.orientation, balanceName c.balance, recordName c.record]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "material=" (materialName c.material), SFT.Host.Text.append "network=" (networkName c.network), SFT.Host.Text.append "events=" (eventsName c.events), SFT.Host.Text.append "resource=" (resourceName c.resource), SFT.Host.Text.append "coupling=" (couplingName c.coupling), SFT.Host.Text.append "orientation=" (orientationName c.orientation), SFT.Host.Text.append "balance=" (balanceName c.balance), SFT.Host.Text.append "record=" (recordName c.record)]
def survivorId : String := "held-material-environment-custody__complete-anodic-cathodic-network__positive-counted-path-events__exact-events-per-resource-ratio__exact-synchronized-path-rate__held-excess-path-orientation__structural-EmptyOne-balanced-excess__complete-potential-current-rate-mass-loss-vector"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (materialName c.material) "held-material-environment-custody" &&
  SFT.Host.Text.equal (networkName c.network) "complete-anodic-cathodic-network" &&
  SFT.Host.Text.equal (eventsName c.events) "positive-counted-path-events" &&
  SFT.Host.Text.equal (resourceName c.resource) "exact-events-per-resource-ratio" &&
  SFT.Host.Text.equal (couplingName c.coupling) "exact-synchronized-path-rate" &&
  SFT.Host.Text.equal (orientationName c.orientation) "held-excess-path-orientation" &&
  SFT.Host.Text.equal (balanceName c.balance) "structural-EmptyOne-balanced-excess" &&
  SFT.Host.Text.equal (recordName c.record) "complete-potential-current-rate-mass-loss-vector"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (materialName c.material) "held-material-environment-custody") then "A rate without material is not corrosion identity." else
  if !(SFT.Host.Text.equal (networkName c.network) "complete-anodic-cathodic-network") then "Corrosion requires coupled reactions." else
  if !(SFT.Host.Text.equal (eventsName c.events) "positive-counted-path-events") then "A continuum rate hides events." else
  if !(SFT.Host.Text.equal (resourceName c.resource) "exact-events-per-resource-ratio") then "Rate needs resource support." else
  if !(SFT.Host.Text.equal (couplingName c.coupling) "exact-synchronized-path-rate") then "Independent fits need not conserve current." else
  if !(SFT.Host.Text.equal (orientationName c.orientation) "held-excess-path-orientation") then "A sign imports negative magnitude." else
  if !(SFT.Host.Text.equal (balanceName c.balance) "structural-EmptyOne-balanced-excess") then "Numerical zero is not native balance." else
  if !(SFT.Host.Text.equal (recordName c.record) "complete-potential-current-rate-mass-loss-vector") then "One rate hides potential, mass loss and adverse rows." else
  "held-material-environment-custody__complete-anodic-cathodic-network__positive-counted-path-events__exact-events-per-resource-ratio__exact-synchronized-path-rate__held-excess-path-orientation__structural-EmptyOne-balanced-excess__complete-potential-current-rate-mass-loss-vector"

def generationRule : String := "Generate the literal product of eight registered corrosion-network decisions."
def grammarBoundary : String := "Eight dimensions exhaust material, network, events, resource, coupling, orientation, balance and record."

def candidates : List Candidate :=
  ([Material.rejected,Material.admitted]).flatMap fun material =>
  ([Network.rejected,Network.admitted]).flatMap fun network =>
  ([Events.rejected,Events.admitted]).flatMap fun events =>
  ([Resource.rejected,Resource.admitted]).flatMap fun resource =>
  ([Coupling.rejected,Coupling.admitted]).flatMap fun coupling =>
  ([Orientation.rejected,Orientation.admitted]).flatMap fun orientation =>
  ([Balance.rejected,Balance.admitted]).flatMap fun balance =>
  ([Record.rejected,Record.admitted]).map fun record =>
  ⟨material,network,events,resource,coupling,orientation,balance,record⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk material network events resource coupling orientation balance record =>
    have hmaterial : material ∈ [Material.rejected,Material.admitted] := by
      cases material <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hnetwork : network ∈ [Network.rejected,Network.admitted] := by
      cases network <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hevents : events ∈ [Events.rejected,Events.admitted] := by
      cases events <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hresource : resource ∈ [Resource.rejected,Resource.admitted] := by
      cases resource <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcoupling : coupling ∈ [Coupling.rejected,Coupling.admitted] := by
      cases coupling <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have horientation : orientation ∈ [Orientation.rejected,Orientation.admitted] := by
      cases orientation <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hbalance : balance ∈ [Balance.rejected,Balance.admitted] := by
      cases balance <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hrecord : record ∈ [Record.rejected,Record.admitted] := by
      cases record <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ material _ hmaterial
    apply CommonRefinement.memFlatMap _ _ network _ hnetwork
    apply CommonRefinement.memFlatMap _ _ events _ hevents
    apply CommonRefinement.memFlatMap _ _ resource _ hresource
    apply CommonRefinement.memFlatMap _ _ coupling _ hcoupling
    apply CommonRefinement.memFlatMap _ _ orientation _ horientation
    apply CommonRefinement.memFlatMap _ _ balance _ hbalance
    exact Count.TraceDerivation.memMap _ record _ hrecord

theorem sourceDecisionBlock0000 (coupling : Coupling) (orientation : Orientation) (balance : Balance) (record : Record) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,coupling,orientation,balance,record⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,coupling,orientation,balance,record⟩ := by
 cases coupling <;> cases orientation <;> cases balance <;> cases record <;> rfl

theorem sourceDecisionBlock0001 (coupling : Coupling) (orientation : Orientation) (balance : Balance) (record : Record) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,coupling,orientation,balance,record⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,coupling,orientation,balance,record⟩ := by
 cases coupling <;> cases orientation <;> cases balance <;> cases record <;> rfl

theorem sourceDecisionBlock0010 (coupling : Coupling) (orientation : Orientation) (balance : Balance) (record : Record) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,coupling,orientation,balance,record⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,coupling,orientation,balance,record⟩ := by
 cases coupling <;> cases orientation <;> cases balance <;> cases record <;> rfl

theorem sourceDecisionBlock0011 (coupling : Coupling) (orientation : Orientation) (balance : Balance) (record : Record) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,coupling,orientation,balance,record⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,coupling,orientation,balance,record⟩ := by
 cases coupling <;> cases orientation <;> cases balance <;> cases record <;> rfl

theorem sourceDecisionBlock0100 (coupling : Coupling) (orientation : Orientation) (balance : Balance) (record : Record) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,coupling,orientation,balance,record⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,coupling,orientation,balance,record⟩ := by
 cases coupling <;> cases orientation <;> cases balance <;> cases record <;> rfl

theorem sourceDecisionBlock0101 (coupling : Coupling) (orientation : Orientation) (balance : Balance) (record : Record) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,coupling,orientation,balance,record⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,coupling,orientation,balance,record⟩ := by
 cases coupling <;> cases orientation <;> cases balance <;> cases record <;> rfl

theorem sourceDecisionBlock0110 (coupling : Coupling) (orientation : Orientation) (balance : Balance) (record : Record) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,coupling,orientation,balance,record⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,coupling,orientation,balance,record⟩ := by
 cases coupling <;> cases orientation <;> cases balance <;> cases record <;> rfl

theorem sourceDecisionBlock0111 (coupling : Coupling) (orientation : Orientation) (balance : Balance) (record : Record) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,coupling,orientation,balance,record⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,coupling,orientation,balance,record⟩ := by
 cases coupling <;> cases orientation <;> cases balance <;> cases record <;> rfl

theorem sourceDecisionBlock1000 (coupling : Coupling) (orientation : Orientation) (balance : Balance) (record : Record) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,coupling,orientation,balance,record⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,coupling,orientation,balance,record⟩ := by
 cases coupling <;> cases orientation <;> cases balance <;> cases record <;> rfl

theorem sourceDecisionBlock1001 (coupling : Coupling) (orientation : Orientation) (balance : Balance) (record : Record) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,coupling,orientation,balance,record⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,coupling,orientation,balance,record⟩ := by
 cases coupling <;> cases orientation <;> cases balance <;> cases record <;> rfl

theorem sourceDecisionBlock1010 (coupling : Coupling) (orientation : Orientation) (balance : Balance) (record : Record) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,coupling,orientation,balance,record⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,coupling,orientation,balance,record⟩ := by
 cases coupling <;> cases orientation <;> cases balance <;> cases record <;> rfl

theorem sourceDecisionBlock1011 (coupling : Coupling) (orientation : Orientation) (balance : Balance) (record : Record) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,coupling,orientation,balance,record⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,coupling,orientation,balance,record⟩ := by
 cases coupling <;> cases orientation <;> cases balance <;> cases record <;> rfl

theorem sourceDecisionBlock1100 (coupling : Coupling) (orientation : Orientation) (balance : Balance) (record : Record) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,coupling,orientation,balance,record⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,coupling,orientation,balance,record⟩ := by
 cases coupling <;> cases orientation <;> cases balance <;> cases record <;> rfl

theorem sourceDecisionBlock1101 (coupling : Coupling) (orientation : Orientation) (balance : Balance) (record : Record) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,coupling,orientation,balance,record⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,coupling,orientation,balance,record⟩ := by
 cases coupling <;> cases orientation <;> cases balance <;> cases record <;> rfl

theorem sourceDecisionBlock1110 (coupling : Coupling) (orientation : Orientation) (balance : Balance) (record : Record) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,coupling,orientation,balance,record⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,coupling,orientation,balance,record⟩ := by
 cases coupling <;> cases orientation <;> cases balance <;> cases record <;> rfl

theorem sourceDecisionBlock1111 (coupling : Coupling) (orientation : Orientation) (balance : Balance) (record : Record) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,coupling,orientation,balance,record⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,coupling,orientation,balance,record⟩ := by
 cases coupling <;> cases orientation <;> cases balance <;> cases record <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk material network events resource coupling orientation balance record =>
  cases material <;> cases network <;> cases events <;> cases resource
  · exact sourceDecisionBlock0000 coupling orientation balance record
  · exact sourceDecisionBlock0001 coupling orientation balance record
  · exact sourceDecisionBlock0010 coupling orientation balance record
  · exact sourceDecisionBlock0011 coupling orientation balance record
  · exact sourceDecisionBlock0100 coupling orientation balance record
  · exact sourceDecisionBlock0101 coupling orientation balance record
  · exact sourceDecisionBlock0110 coupling orientation balance record
  · exact sourceDecisionBlock0111 coupling orientation balance record
  · exact sourceDecisionBlock1000 coupling orientation balance record
  · exact sourceDecisionBlock1001 coupling orientation balance record
  · exact sourceDecisionBlock1010 coupling orientation balance record
  · exact sourceDecisionBlock1011 coupling orientation balance record
  · exact sourceDecisionBlock1100 coupling orientation balance record
  · exact sourceDecisionBlock1101 coupling orientation balance record
  · exact sourceDecisionBlock1110 coupling orientation balance record
  · exact sourceDecisionBlock1111 coupling orientation balance record

theorem materialCriterion (value : Material) : SFT.Host.Text.equal (materialName value) "held-material-environment-custody" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem networkCriterion (value : Network) : SFT.Host.Text.equal (networkName value) "complete-anodic-cathodic-network" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem eventsCriterion (value : Events) : SFT.Host.Text.equal (eventsName value) "positive-counted-path-events" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem resourceCriterion (value : Resource) : SFT.Host.Text.equal (resourceName value) "exact-events-per-resource-ratio" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem couplingCriterion (value : Coupling) : SFT.Host.Text.equal (couplingName value) "exact-synchronized-path-rate" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem orientationCriterion (value : Orientation) : SFT.Host.Text.equal (orientationName value) "held-excess-path-orientation" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem balanceCriterion (value : Balance) : SFT.Host.Text.equal (balanceName value) "structural-EmptyOne-balanced-excess" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem recordCriterion (value : Record) : SFT.Host.Text.equal (recordName value) "complete-potential-current-rate-mass-loss-vector" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [materialCriterion, networkCriterion, eventsCriterion, resourceCriterion, couplingCriterion, orientationCriterion, balanceCriterion, recordCriterion]
  cases c with
  | mk material network events resource coupling orientation balance record =>
    cases material <;> cases network <;> cases events <;> cases resource <;> cases coupling <;> cases orientation <;> cases balance <;> cases record
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.material = .admitted ∧ c.network = .admitted ∧ c.events = .admitted ∧ c.resource = .admitted ∧ c.coupling = .admitted ∧ c.orientation = .admitted ∧ c.balance = .admitted ∧ c.record = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk material network events resource coupling orientation balance record =>
      obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩ := h
      cases h0; cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7
      rfl

theorem material_rejected_rejected (c : Candidate) (h : c.material = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.material eq
    rw [h] at field
    cases field

theorem network_rejected_rejected (c : Candidate) (h : c.network = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.network eq
    rw [h] at field
    cases field

theorem events_rejected_rejected (c : Candidate) (h : c.events = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.events eq
    rw [h] at field
    cases field

theorem resource_rejected_rejected (c : Candidate) (h : c.resource = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.resource eq
    rw [h] at field
    cases field

theorem coupling_rejected_rejected (c : Candidate) (h : c.coupling = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.coupling eq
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

theorem balance_rejected_rejected (c : Candidate) (h : c.balance = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.balance eq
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

end SFT.Chemistry.CorrosionNetworkGrammar
