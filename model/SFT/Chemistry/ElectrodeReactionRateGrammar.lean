import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.ElectrodeReactionRateGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Reaction where
  | rejected | admitted

def reactionName : Reaction → String
  | .rejected => "anonymous-current"
  | .admitted => "complete-reaction-interface-custody"

inductive Events where
  | rejected | admitted

def eventsName : Events → String
  | .rejected => "continuum-current-premise"
  | .admitted => "positive-counted-forward-reverse-events"

inductive Resource where
  | rejected | admitted

def resourceName : Resource → String
  | .rejected => "unbounded-rate"
  | .admitted => "exact-events-per-counted-resource"

inductive Potential where
  | rejected | admitted

def potentialName : Potential → String
  | .rejected => "signed-overpotential-premise"
  | .admitted => "held-potential-orientation"

inductive Net where
  | rejected | admitted

def netName : Net → String
  | .rejected => "subtracted-negative-rate"
  | .admitted => "positive-Take-with-held-rate-direction"

inductive Balance where
  | rejected | admitted

def balanceName : Balance → String
  | .rejected => "numerical-zero-net-current"
  | .admitted => "structural-EmptyOne-balanced-events"

inductive Record where
  | rejected | admitted

def recordName : Record → String
  | .rejected => "selected-current-point"
  | .admitted => "complete-current-potential-condition-vector"

inductive Extension where
  | rejected | admitted

def extensionName : Extension → String
  | .rejected => "fitted-exchange-current-exponential"
  | .admitted => "event-successor-recomputes-exact-rate"

set_option genInjectivity false in
structure Candidate where
  reaction : Reaction
  events : Events
  resource : Resource
  potential : Potential
  net : Net
  balance : Balance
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


def sourceFields (c : Candidate) : List String := [reactionName c.reaction, eventsName c.events, resourceName c.resource, potentialName c.potential, netName c.net, balanceName c.balance, recordName c.record, extensionName c.extension]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "reaction=" (reactionName c.reaction), SFT.Host.Text.append "events=" (eventsName c.events), SFT.Host.Text.append "resource=" (resourceName c.resource), SFT.Host.Text.append "potential=" (potentialName c.potential), SFT.Host.Text.append "net=" (netName c.net), SFT.Host.Text.append "balance=" (balanceName c.balance), SFT.Host.Text.append "record=" (recordName c.record), SFT.Host.Text.append "extension=" (extensionName c.extension)]
def survivorId : String := "complete-reaction-interface-custody__positive-counted-forward-reverse-events__exact-events-per-counted-resource__held-potential-orientation__positive-Take-with-held-rate-direction__structural-EmptyOne-balanced-events__complete-current-potential-condition-vector__event-successor-recomputes-exact-rate"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (reactionName c.reaction) "complete-reaction-interface-custody" &&
  SFT.Host.Text.equal (eventsName c.events) "positive-counted-forward-reverse-events" &&
  SFT.Host.Text.equal (resourceName c.resource) "exact-events-per-counted-resource" &&
  SFT.Host.Text.equal (potentialName c.potential) "held-potential-orientation" &&
  SFT.Host.Text.equal (netName c.net) "positive-Take-with-held-rate-direction" &&
  SFT.Host.Text.equal (balanceName c.balance) "structural-EmptyOne-balanced-events" &&
  SFT.Host.Text.equal (recordName c.record) "complete-current-potential-condition-vector" &&
  SFT.Host.Text.equal (extensionName c.extension) "event-successor-recomputes-exact-rate"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (reactionName c.reaction) "complete-reaction-interface-custody") then "Current alone loses reaction identity." else
  if !(SFT.Host.Text.equal (eventsName c.events) "positive-counted-forward-reverse-events") then "Continuum flow hides event support." else
  if !(SFT.Host.Text.equal (resourceName c.resource) "exact-events-per-counted-resource") then "Rate without resource is undefined." else
  if !(SFT.Host.Text.equal (potentialName c.potential) "held-potential-orientation") then "Signed potential imports negative magnitude." else
  if !(SFT.Host.Text.equal (netName c.net) "positive-Take-with-held-rate-direction") then "Signed subtraction can produce negative proof values." else
  if !(SFT.Host.Text.equal (balanceName c.balance) "structural-EmptyOne-balanced-events") then "Numerical zero is not a native magnitude." else
  if !(SFT.Host.Text.equal (recordName c.record) "complete-current-potential-condition-vector") then "One point hides the curve and conditions." else
  if !(SFT.Host.Text.equal (extensionName c.extension) "event-successor-recomputes-exact-rate") then "A fit imports answer-producing parameters." else
  "complete-reaction-interface-custody__positive-counted-forward-reverse-events__exact-events-per-counted-resource__held-potential-orientation__positive-Take-with-held-rate-direction__structural-EmptyOne-balanced-events__complete-current-potential-condition-vector__event-successor-recomputes-exact-rate"

def generationRule : String := "Generate the literal product of eight registered electrode-rate decisions."
def grammarBoundary : String := "Eight dimensions exhaust reaction custody, events, resource, potential, net, balance, record and extension."

def candidates : List Candidate :=
  ([Reaction.rejected,Reaction.admitted]).flatMap fun reaction =>
  ([Events.rejected,Events.admitted]).flatMap fun events =>
  ([Resource.rejected,Resource.admitted]).flatMap fun resource =>
  ([Potential.rejected,Potential.admitted]).flatMap fun potential =>
  ([Net.rejected,Net.admitted]).flatMap fun net =>
  ([Balance.rejected,Balance.admitted]).flatMap fun balance =>
  ([Record.rejected,Record.admitted]).flatMap fun record =>
  ([Extension.rejected,Extension.admitted]).map fun extension =>
  ⟨reaction,events,resource,potential,net,balance,record,extension⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk reaction events resource potential net balance record extension =>
    have hreaction : reaction ∈ [Reaction.rejected,Reaction.admitted] := by
      cases reaction <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hevents : events ∈ [Events.rejected,Events.admitted] := by
      cases events <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hresource : resource ∈ [Resource.rejected,Resource.admitted] := by
      cases resource <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hpotential : potential ∈ [Potential.rejected,Potential.admitted] := by
      cases potential <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hnet : net ∈ [Net.rejected,Net.admitted] := by
      cases net <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hbalance : balance ∈ [Balance.rejected,Balance.admitted] := by
      cases balance <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hrecord : record ∈ [Record.rejected,Record.admitted] := by
      cases record <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hextension : extension ∈ [Extension.rejected,Extension.admitted] := by
      cases extension <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ reaction _ hreaction
    apply CommonRefinement.memFlatMap _ _ events _ hevents
    apply CommonRefinement.memFlatMap _ _ resource _ hresource
    apply CommonRefinement.memFlatMap _ _ potential _ hpotential
    apply CommonRefinement.memFlatMap _ _ net _ hnet
    apply CommonRefinement.memFlatMap _ _ balance _ hbalance
    apply CommonRefinement.memFlatMap _ _ record _ hrecord
    exact Count.TraceDerivation.memMap _ extension _ hextension

theorem sourceDecisionBlock0000 (net : Net) (balance : Balance) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,net,balance,record,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,net,balance,record,extension⟩ := by
 cases net <;> cases balance <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock0001 (net : Net) (balance : Balance) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,net,balance,record,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,net,balance,record,extension⟩ := by
 cases net <;> cases balance <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock0010 (net : Net) (balance : Balance) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,net,balance,record,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,net,balance,record,extension⟩ := by
 cases net <;> cases balance <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock0011 (net : Net) (balance : Balance) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,net,balance,record,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,net,balance,record,extension⟩ := by
 cases net <;> cases balance <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock0100 (net : Net) (balance : Balance) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,net,balance,record,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,net,balance,record,extension⟩ := by
 cases net <;> cases balance <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock0101 (net : Net) (balance : Balance) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,net,balance,record,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,net,balance,record,extension⟩ := by
 cases net <;> cases balance <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock0110 (net : Net) (balance : Balance) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,net,balance,record,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,net,balance,record,extension⟩ := by
 cases net <;> cases balance <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock0111 (net : Net) (balance : Balance) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,net,balance,record,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,net,balance,record,extension⟩ := by
 cases net <;> cases balance <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1000 (net : Net) (balance : Balance) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,net,balance,record,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,net,balance,record,extension⟩ := by
 cases net <;> cases balance <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1001 (net : Net) (balance : Balance) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,net,balance,record,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,net,balance,record,extension⟩ := by
 cases net <;> cases balance <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1010 (net : Net) (balance : Balance) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,net,balance,record,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,net,balance,record,extension⟩ := by
 cases net <;> cases balance <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1011 (net : Net) (balance : Balance) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,net,balance,record,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,net,balance,record,extension⟩ := by
 cases net <;> cases balance <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1100 (net : Net) (balance : Balance) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,net,balance,record,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,net,balance,record,extension⟩ := by
 cases net <;> cases balance <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1101 (net : Net) (balance : Balance) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,net,balance,record,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,net,balance,record,extension⟩ := by
 cases net <;> cases balance <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1110 (net : Net) (balance : Balance) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,net,balance,record,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,net,balance,record,extension⟩ := by
 cases net <;> cases balance <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1111 (net : Net) (balance : Balance) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,net,balance,record,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,net,balance,record,extension⟩ := by
 cases net <;> cases balance <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk reaction events resource potential net balance record extension =>
  cases reaction <;> cases events <;> cases resource <;> cases potential
  · exact sourceDecisionBlock0000 net balance record extension
  · exact sourceDecisionBlock0001 net balance record extension
  · exact sourceDecisionBlock0010 net balance record extension
  · exact sourceDecisionBlock0011 net balance record extension
  · exact sourceDecisionBlock0100 net balance record extension
  · exact sourceDecisionBlock0101 net balance record extension
  · exact sourceDecisionBlock0110 net balance record extension
  · exact sourceDecisionBlock0111 net balance record extension
  · exact sourceDecisionBlock1000 net balance record extension
  · exact sourceDecisionBlock1001 net balance record extension
  · exact sourceDecisionBlock1010 net balance record extension
  · exact sourceDecisionBlock1011 net balance record extension
  · exact sourceDecisionBlock1100 net balance record extension
  · exact sourceDecisionBlock1101 net balance record extension
  · exact sourceDecisionBlock1110 net balance record extension
  · exact sourceDecisionBlock1111 net balance record extension

theorem reactionCriterion (value : Reaction) : SFT.Host.Text.equal (reactionName value) "complete-reaction-interface-custody" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem eventsCriterion (value : Events) : SFT.Host.Text.equal (eventsName value) "positive-counted-forward-reverse-events" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem resourceCriterion (value : Resource) : SFT.Host.Text.equal (resourceName value) "exact-events-per-counted-resource" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem potentialCriterion (value : Potential) : SFT.Host.Text.equal (potentialName value) "held-potential-orientation" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem netCriterion (value : Net) : SFT.Host.Text.equal (netName value) "positive-Take-with-held-rate-direction" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem balanceCriterion (value : Balance) : SFT.Host.Text.equal (balanceName value) "structural-EmptyOne-balanced-events" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem recordCriterion (value : Record) : SFT.Host.Text.equal (recordName value) "complete-current-potential-condition-vector" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem extensionCriterion (value : Extension) : SFT.Host.Text.equal (extensionName value) "event-successor-recomputes-exact-rate" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [reactionCriterion, eventsCriterion, resourceCriterion, potentialCriterion, netCriterion, balanceCriterion, recordCriterion, extensionCriterion]
  cases c with
  | mk reaction events resource potential net balance record extension =>
    cases reaction <;> cases events <;> cases resource <;> cases potential <;> cases net <;> cases balance <;> cases record <;> cases extension
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.reaction = .admitted ∧ c.events = .admitted ∧ c.resource = .admitted ∧ c.potential = .admitted ∧ c.net = .admitted ∧ c.balance = .admitted ∧ c.record = .admitted ∧ c.extension = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk reaction events resource potential net balance record extension =>
      obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩ := h
      cases h0; cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7
      rfl

theorem reaction_rejected_rejected (c : Candidate) (h : c.reaction = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.reaction eq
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

theorem potential_rejected_rejected (c : Candidate) (h : c.potential = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.potential eq
    rw [h] at field
    cases field

theorem net_rejected_rejected (c : Candidate) (h : c.net = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.net eq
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

theorem extension_rejected_rejected (c : Candidate) (h : c.extension = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.extension eq
    rw [h] at field
    cases field

end SFT.Chemistry.ElectrodeReactionRateGrammar
