import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.DoubleLayerOrganizationGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Interface where
  | rejected | admitted

def interfaceName : Interface → String
  | .rejected => "bulk-charge-number"
  | .admitted => "one-held-electrode-electrolyte-interface"

inductive Support where
  | rejected | admitted

def supportName : Support → String
  | .rejected => "continuum-profile-premise"
  | .admitted => "complete-finite-ordered-interface-layers"

inductive Carrier where
  | rejected | admitted

def carrierName : Carrier → String
  | .rejected => "anonymous-charge-density"
  | .admitted => "held-species-resolved-charge-carriers"

inductive Orientation where
  | rejected | admitted

def orientationName : Orientation → String
  | .rejected => "signed-interfacial-charge"
  | .admitted => "held-opposed-interface-sides"

inductive Potential where
  | rejected | admitted

def potentialName : Potential → String
  | .rejected => "unreferenced-potential"
  | .admitted => "exact-positive-interface-potential-separation"

inductive Capacitance where
  | rejected | admitted

def capacitanceName : Capacitance → String
  | .rejected => "fitted-capacitance-parameter"
  | .admitted => "exact-carrier-per-potential-ratio"

inductive Coincidence where
  | rejected | admitted

def coincidenceName : Coincidence → String
  | .rejected => "numerical-zero-charge-state"
  | .admitted => "structural-EmptyOne-interface-coincidence"

inductive Record where
  | rejected | admitted

def recordName : Record → String
  | .rejected => "selected-capacitance-point"
  | .admitted => "complete-interface-potential-capacitance-vector"

set_option genInjectivity false in
structure Candidate where
  interface : Interface
  support : Support
  carrier : Carrier
  orientation : Orientation
  potential : Potential
  capacitance : Capacitance
  coincidence : Coincidence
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


def sourceFields (c : Candidate) : List String := [interfaceName c.interface, supportName c.support, carrierName c.carrier, orientationName c.orientation, potentialName c.potential, capacitanceName c.capacitance, coincidenceName c.coincidence, recordName c.record]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "interface=" (interfaceName c.interface), SFT.Host.Text.append "support=" (supportName c.support), SFT.Host.Text.append "carrier=" (carrierName c.carrier), SFT.Host.Text.append "orientation=" (orientationName c.orientation), SFT.Host.Text.append "potential=" (potentialName c.potential), SFT.Host.Text.append "capacitance=" (capacitanceName c.capacitance), SFT.Host.Text.append "coincidence=" (coincidenceName c.coincidence), SFT.Host.Text.append "record=" (recordName c.record)]
def survivorId : String := "one-held-electrode-electrolyte-interface__complete-finite-ordered-interface-layers__held-species-resolved-charge-carriers__held-opposed-interface-sides__exact-positive-interface-potential-separation__exact-carrier-per-potential-ratio__structural-EmptyOne-interface-coincidence__complete-interface-potential-capacitance-vector"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (interfaceName c.interface) "one-held-electrode-electrolyte-interface" &&
  SFT.Host.Text.equal (supportName c.support) "complete-finite-ordered-interface-layers" &&
  SFT.Host.Text.equal (carrierName c.carrier) "held-species-resolved-charge-carriers" &&
  SFT.Host.Text.equal (orientationName c.orientation) "held-opposed-interface-sides" &&
  SFT.Host.Text.equal (potentialName c.potential) "exact-positive-interface-potential-separation" &&
  SFT.Host.Text.equal (capacitanceName c.capacitance) "exact-carrier-per-potential-ratio" &&
  SFT.Host.Text.equal (coincidenceName c.coincidence) "structural-EmptyOne-interface-coincidence" &&
  SFT.Host.Text.equal (recordName c.record) "complete-interface-potential-capacitance-vector"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (interfaceName c.interface) "one-held-electrode-electrolyte-interface") then "Bulk charge loses interface identity." else
  if !(SFT.Host.Text.equal (supportName c.support) "complete-finite-ordered-interface-layers") then "Continuum profile is not finite proof support." else
  if !(SFT.Host.Text.equal (carrierName c.carrier) "held-species-resolved-charge-carriers") then "Anonymous density loses carrier identity." else
  if !(SFT.Host.Text.equal (orientationName c.orientation) "held-opposed-interface-sides") then "A sign imports negative magnitude." else
  if !(SFT.Host.Text.equal (potentialName c.potential) "exact-positive-interface-potential-separation") then "Potential needs interfacial separation." else
  if !(SFT.Host.Text.equal (capacitanceName c.capacitance) "exact-carrier-per-potential-ratio") then "A fit does not derive charge custody." else
  if !(SFT.Host.Text.equal (coincidenceName c.coincidence) "structural-EmptyOne-interface-coincidence") then "Numerical zero is not native." else
  if !(SFT.Host.Text.equal (recordName c.record) "complete-interface-potential-capacitance-vector") then "One point hides spatial and composition response." else
  "one-held-electrode-electrolyte-interface__complete-finite-ordered-interface-layers__held-species-resolved-charge-carriers__held-opposed-interface-sides__exact-positive-interface-potential-separation__exact-carrier-per-potential-ratio__structural-EmptyOne-interface-coincidence__complete-interface-potential-capacitance-vector"

def generationRule : String := "Generate the literal product of eight registered double-layer decisions."
def grammarBoundary : String := "Eight dimensions exhaust interface, support, carrier, orientation, potential, capacitance, coincidence and record."

def candidates : List Candidate :=
  ([Interface.rejected,Interface.admitted]).flatMap fun interface =>
  ([Support.rejected,Support.admitted]).flatMap fun support =>
  ([Carrier.rejected,Carrier.admitted]).flatMap fun carrier =>
  ([Orientation.rejected,Orientation.admitted]).flatMap fun orientation =>
  ([Potential.rejected,Potential.admitted]).flatMap fun potential =>
  ([Capacitance.rejected,Capacitance.admitted]).flatMap fun capacitance =>
  ([Coincidence.rejected,Coincidence.admitted]).flatMap fun coincidence =>
  ([Record.rejected,Record.admitted]).map fun record =>
  ⟨interface,support,carrier,orientation,potential,capacitance,coincidence,record⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk interface support carrier orientation potential capacitance coincidence record =>
    have hinterface : interface ∈ [Interface.rejected,Interface.admitted] := by
      cases interface <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hsupport : support ∈ [Support.rejected,Support.admitted] := by
      cases support <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcarrier : carrier ∈ [Carrier.rejected,Carrier.admitted] := by
      cases carrier <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have horientation : orientation ∈ [Orientation.rejected,Orientation.admitted] := by
      cases orientation <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hpotential : potential ∈ [Potential.rejected,Potential.admitted] := by
      cases potential <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcapacitance : capacitance ∈ [Capacitance.rejected,Capacitance.admitted] := by
      cases capacitance <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcoincidence : coincidence ∈ [Coincidence.rejected,Coincidence.admitted] := by
      cases coincidence <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hrecord : record ∈ [Record.rejected,Record.admitted] := by
      cases record <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ interface _ hinterface
    apply CommonRefinement.memFlatMap _ _ support _ hsupport
    apply CommonRefinement.memFlatMap _ _ carrier _ hcarrier
    apply CommonRefinement.memFlatMap _ _ orientation _ horientation
    apply CommonRefinement.memFlatMap _ _ potential _ hpotential
    apply CommonRefinement.memFlatMap _ _ capacitance _ hcapacitance
    apply CommonRefinement.memFlatMap _ _ coincidence _ hcoincidence
    exact Count.TraceDerivation.memMap _ record _ hrecord

theorem sourceDecisionBlock0000 (potential : Potential) (capacitance : Capacitance) (coincidence : Coincidence) (record : Record) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,potential,capacitance,coincidence,record⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,potential,capacitance,coincidence,record⟩ := by
 cases potential <;> cases capacitance <;> cases coincidence <;> cases record <;> rfl

theorem sourceDecisionBlock0001 (potential : Potential) (capacitance : Capacitance) (coincidence : Coincidence) (record : Record) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,potential,capacitance,coincidence,record⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,potential,capacitance,coincidence,record⟩ := by
 cases potential <;> cases capacitance <;> cases coincidence <;> cases record <;> rfl

theorem sourceDecisionBlock0010 (potential : Potential) (capacitance : Capacitance) (coincidence : Coincidence) (record : Record) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,potential,capacitance,coincidence,record⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,potential,capacitance,coincidence,record⟩ := by
 cases potential <;> cases capacitance <;> cases coincidence <;> cases record <;> rfl

theorem sourceDecisionBlock0011 (potential : Potential) (capacitance : Capacitance) (coincidence : Coincidence) (record : Record) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,potential,capacitance,coincidence,record⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,potential,capacitance,coincidence,record⟩ := by
 cases potential <;> cases capacitance <;> cases coincidence <;> cases record <;> rfl

theorem sourceDecisionBlock0100 (potential : Potential) (capacitance : Capacitance) (coincidence : Coincidence) (record : Record) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,potential,capacitance,coincidence,record⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,potential,capacitance,coincidence,record⟩ := by
 cases potential <;> cases capacitance <;> cases coincidence <;> cases record <;> rfl

theorem sourceDecisionBlock0101 (potential : Potential) (capacitance : Capacitance) (coincidence : Coincidence) (record : Record) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,potential,capacitance,coincidence,record⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,potential,capacitance,coincidence,record⟩ := by
 cases potential <;> cases capacitance <;> cases coincidence <;> cases record <;> rfl

theorem sourceDecisionBlock0110 (potential : Potential) (capacitance : Capacitance) (coincidence : Coincidence) (record : Record) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,potential,capacitance,coincidence,record⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,potential,capacitance,coincidence,record⟩ := by
 cases potential <;> cases capacitance <;> cases coincidence <;> cases record <;> rfl

theorem sourceDecisionBlock0111 (potential : Potential) (capacitance : Capacitance) (coincidence : Coincidence) (record : Record) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,potential,capacitance,coincidence,record⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,potential,capacitance,coincidence,record⟩ := by
 cases potential <;> cases capacitance <;> cases coincidence <;> cases record <;> rfl

theorem sourceDecisionBlock1000 (potential : Potential) (capacitance : Capacitance) (coincidence : Coincidence) (record : Record) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,potential,capacitance,coincidence,record⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,potential,capacitance,coincidence,record⟩ := by
 cases potential <;> cases capacitance <;> cases coincidence <;> cases record <;> rfl

theorem sourceDecisionBlock1001 (potential : Potential) (capacitance : Capacitance) (coincidence : Coincidence) (record : Record) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,potential,capacitance,coincidence,record⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,potential,capacitance,coincidence,record⟩ := by
 cases potential <;> cases capacitance <;> cases coincidence <;> cases record <;> rfl

theorem sourceDecisionBlock1010 (potential : Potential) (capacitance : Capacitance) (coincidence : Coincidence) (record : Record) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,potential,capacitance,coincidence,record⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,potential,capacitance,coincidence,record⟩ := by
 cases potential <;> cases capacitance <;> cases coincidence <;> cases record <;> rfl

theorem sourceDecisionBlock1011 (potential : Potential) (capacitance : Capacitance) (coincidence : Coincidence) (record : Record) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,potential,capacitance,coincidence,record⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,potential,capacitance,coincidence,record⟩ := by
 cases potential <;> cases capacitance <;> cases coincidence <;> cases record <;> rfl

theorem sourceDecisionBlock1100 (potential : Potential) (capacitance : Capacitance) (coincidence : Coincidence) (record : Record) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,potential,capacitance,coincidence,record⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,potential,capacitance,coincidence,record⟩ := by
 cases potential <;> cases capacitance <;> cases coincidence <;> cases record <;> rfl

theorem sourceDecisionBlock1101 (potential : Potential) (capacitance : Capacitance) (coincidence : Coincidence) (record : Record) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,potential,capacitance,coincidence,record⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,potential,capacitance,coincidence,record⟩ := by
 cases potential <;> cases capacitance <;> cases coincidence <;> cases record <;> rfl

theorem sourceDecisionBlock1110 (potential : Potential) (capacitance : Capacitance) (coincidence : Coincidence) (record : Record) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,potential,capacitance,coincidence,record⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,potential,capacitance,coincidence,record⟩ := by
 cases potential <;> cases capacitance <;> cases coincidence <;> cases record <;> rfl

theorem sourceDecisionBlock1111 (potential : Potential) (capacitance : Capacitance) (coincidence : Coincidence) (record : Record) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,potential,capacitance,coincidence,record⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,potential,capacitance,coincidence,record⟩ := by
 cases potential <;> cases capacitance <;> cases coincidence <;> cases record <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk interface support carrier orientation potential capacitance coincidence record =>
  cases interface <;> cases support <;> cases carrier <;> cases orientation
  · exact sourceDecisionBlock0000 potential capacitance coincidence record
  · exact sourceDecisionBlock0001 potential capacitance coincidence record
  · exact sourceDecisionBlock0010 potential capacitance coincidence record
  · exact sourceDecisionBlock0011 potential capacitance coincidence record
  · exact sourceDecisionBlock0100 potential capacitance coincidence record
  · exact sourceDecisionBlock0101 potential capacitance coincidence record
  · exact sourceDecisionBlock0110 potential capacitance coincidence record
  · exact sourceDecisionBlock0111 potential capacitance coincidence record
  · exact sourceDecisionBlock1000 potential capacitance coincidence record
  · exact sourceDecisionBlock1001 potential capacitance coincidence record
  · exact sourceDecisionBlock1010 potential capacitance coincidence record
  · exact sourceDecisionBlock1011 potential capacitance coincidence record
  · exact sourceDecisionBlock1100 potential capacitance coincidence record
  · exact sourceDecisionBlock1101 potential capacitance coincidence record
  · exact sourceDecisionBlock1110 potential capacitance coincidence record
  · exact sourceDecisionBlock1111 potential capacitance coincidence record

theorem interfaceCriterion (value : Interface) : SFT.Host.Text.equal (interfaceName value) "one-held-electrode-electrolyte-interface" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem supportCriterion (value : Support) : SFT.Host.Text.equal (supportName value) "complete-finite-ordered-interface-layers" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem carrierCriterion (value : Carrier) : SFT.Host.Text.equal (carrierName value) "held-species-resolved-charge-carriers" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem orientationCriterion (value : Orientation) : SFT.Host.Text.equal (orientationName value) "held-opposed-interface-sides" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem potentialCriterion (value : Potential) : SFT.Host.Text.equal (potentialName value) "exact-positive-interface-potential-separation" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem capacitanceCriterion (value : Capacitance) : SFT.Host.Text.equal (capacitanceName value) "exact-carrier-per-potential-ratio" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem coincidenceCriterion (value : Coincidence) : SFT.Host.Text.equal (coincidenceName value) "structural-EmptyOne-interface-coincidence" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem recordCriterion (value : Record) : SFT.Host.Text.equal (recordName value) "complete-interface-potential-capacitance-vector" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [interfaceCriterion, supportCriterion, carrierCriterion, orientationCriterion, potentialCriterion, capacitanceCriterion, coincidenceCriterion, recordCriterion]
  cases c with
  | mk interface support carrier orientation potential capacitance coincidence record =>
    cases interface <;> cases support <;> cases carrier <;> cases orientation <;> cases potential <;> cases capacitance <;> cases coincidence <;> cases record
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.interface = .admitted ∧ c.support = .admitted ∧ c.carrier = .admitted ∧ c.orientation = .admitted ∧ c.potential = .admitted ∧ c.capacitance = .admitted ∧ c.coincidence = .admitted ∧ c.record = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk interface support carrier orientation potential capacitance coincidence record =>
      obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩ := h
      cases h0; cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7
      rfl

theorem interface_rejected_rejected (c : Candidate) (h : c.interface = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.interface eq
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

theorem carrier_rejected_rejected (c : Candidate) (h : c.carrier = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.carrier eq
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

theorem potential_rejected_rejected (c : Candidate) (h : c.potential = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.potential eq
    rw [h] at field
    cases field

theorem capacitance_rejected_rejected (c : Candidate) (h : c.capacitance = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.capacitance eq
    rw [h] at field
    cases field

theorem coincidence_rejected_rejected (c : Candidate) (h : c.coincidence = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.coincidence eq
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

end SFT.Chemistry.DoubleLayerOrganizationGrammar
