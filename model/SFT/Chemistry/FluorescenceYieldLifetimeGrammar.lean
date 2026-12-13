import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.FluorescenceYieldLifetimeGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Carrier where
  | rejected | admitted

def carrierName : Carrier → String
  | .rejected => "detached-fluorescence-number"
  | .admitted => "held-molecular-carrier-and-excitation"

inductive Transition where
  | rejected | admitted

def transitionName : Transition → String
  | .rejected => "emission-peak-without-states"
  | .admitted => "held-initial-and-final-molecular-states"

inductive Channels where
  | rejected | admitted

def channelsName : Channels → String
  | .rejected => "radiative-channel-only"
  | .admitted => "complete-radiative-nonradiative-partition"

inductive Emission where
  | rejected | admitted

def emissionName : Emission → String
  | .rejected => "signed-floating-emission-value"
  | .admitted => "exact-positive-emission-support-or-EmptyOne"

inductive Yield where
  | rejected | admitted

def yieldName : Yield → String
  | .rejected => "fitted-quantum-yield"
  | .admitted => "exact-outcome-over-excitation-ratio"

inductive Lifetime where
  | rejected | admitted

def lifetimeName : Lifetime → String
  | .rejected => "imported-continuous-decay-law"
  | .admitted => "exact-positive-observation-lifetime-or-EmptyOne"

inductive Custody where
  | rejected | admitted

def custodyName : Custody → String
  | .rejected => "selected-bright-favorable-records"
  | .admitted => "complete-emission-yield-lifetime-condition-custody"

inductive Extension where
  | rejected | admitted

def extensionName : Extension → String
  | .rejected => "refitted-added-channel"
  | .admitted => "successor-retains-and-repartitions-complete-counts"

set_option genInjectivity false in
structure Candidate where
  carrier : Carrier
  transition : Transition
  channels : Channels
  emission : Emission
  yield : Yield
  lifetime : Lifetime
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


def sourceFields (c : Candidate) : List String := [carrierName c.carrier, transitionName c.transition, channelsName c.channels, emissionName c.emission, yieldName c.yield, lifetimeName c.lifetime, custodyName c.custody, extensionName c.extension]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "carrier=" (carrierName c.carrier), SFT.Host.Text.append "transition=" (transitionName c.transition), SFT.Host.Text.append "channels=" (channelsName c.channels), SFT.Host.Text.append "emission=" (emissionName c.emission), SFT.Host.Text.append "yield=" (yieldName c.yield), SFT.Host.Text.append "lifetime=" (lifetimeName c.lifetime), SFT.Host.Text.append "custody=" (custodyName c.custody), SFT.Host.Text.append "extension=" (extensionName c.extension)]
def survivorId : String := "held-molecular-carrier-and-excitation__held-initial-and-final-molecular-states__complete-radiative-nonradiative-partition__exact-positive-emission-support-or-EmptyOne__exact-outcome-over-excitation-ratio__exact-positive-observation-lifetime-or-EmptyOne__complete-emission-yield-lifetime-condition-custody__successor-retains-and-repartitions-complete-counts"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (carrierName c.carrier) "held-molecular-carrier-and-excitation" &&
  SFT.Host.Text.equal (transitionName c.transition) "held-initial-and-final-molecular-states" &&
  SFT.Host.Text.equal (channelsName c.channels) "complete-radiative-nonradiative-partition" &&
  SFT.Host.Text.equal (emissionName c.emission) "exact-positive-emission-support-or-EmptyOne" &&
  SFT.Host.Text.equal (yieldName c.yield) "exact-outcome-over-excitation-ratio" &&
  SFT.Host.Text.equal (lifetimeName c.lifetime) "exact-positive-observation-lifetime-or-EmptyOne" &&
  SFT.Host.Text.equal (custodyName c.custody) "complete-emission-yield-lifetime-condition-custody" &&
  SFT.Host.Text.equal (extensionName c.extension) "successor-retains-and-repartitions-complete-counts"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (carrierName c.carrier) "held-molecular-carrier-and-excitation") then "A number cannot identify the emitting molecule." else
  if !(SFT.Host.Text.equal (transitionName c.transition) "held-initial-and-final-molecular-states") then "A peak alone loses its transition endpoints." else
  if !(SFT.Host.Text.equal (channelsName c.channels) "complete-radiative-nonradiative-partition") then "Ignoring nonradiative outcomes inflates yield." else
  if !(SFT.Host.Text.equal (emissionName c.emission) "exact-positive-emission-support-or-EmptyOne") then "A signed float is not a native emission relation." else
  if !(SFT.Host.Text.equal (yieldName c.yield) "exact-outcome-over-excitation-ratio") then "A fitted scalar can hide omitted outcomes." else
  if !(SFT.Host.Text.equal (lifetimeName c.lifetime) "exact-positive-observation-lifetime-or-EmptyOne") then "A continuum decay form cannot force a finite observation." else
  if !(SFT.Host.Text.equal (custodyName c.custody) "complete-emission-yield-lifetime-condition-custody") then "Selection erases quenching, uncertainty and missing rows." else
  if !(SFT.Host.Text.equal (extensionName c.extension) "successor-retains-and-repartitions-complete-counts") then "Refitting changes prior yields." else
  "held-molecular-carrier-and-excitation__held-initial-and-final-molecular-states__complete-radiative-nonradiative-partition__exact-positive-emission-support-or-EmptyOne__exact-outcome-over-excitation-ratio__exact-positive-observation-lifetime-or-EmptyOne__complete-emission-yield-lifetime-condition-custody__successor-retains-and-repartitions-complete-counts"

def generationRule : String := "Generate the literal product of eight registered photoluminescence-custody decisions."
def grammarBoundary : String := "Eight dimensions exhaust carrier, transition, channels, emission, yield, lifetime, custody and extension."

def candidates : List Candidate :=
  ([Carrier.rejected,Carrier.admitted]).flatMap fun carrier =>
  ([Transition.rejected,Transition.admitted]).flatMap fun transition =>
  ([Channels.rejected,Channels.admitted]).flatMap fun channels =>
  ([Emission.rejected,Emission.admitted]).flatMap fun emission =>
  ([Yield.rejected,Yield.admitted]).flatMap fun yield =>
  ([Lifetime.rejected,Lifetime.admitted]).flatMap fun lifetime =>
  ([Custody.rejected,Custody.admitted]).flatMap fun custody =>
  ([Extension.rejected,Extension.admitted]).map fun extension =>
  ⟨carrier,transition,channels,emission,yield,lifetime,custody,extension⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk carrier transition channels emission yield lifetime custody extension =>
    have hcarrier : carrier ∈ [Carrier.rejected,Carrier.admitted] := by
      cases carrier <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have htransition : transition ∈ [Transition.rejected,Transition.admitted] := by
      cases transition <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hchannels : channels ∈ [Channels.rejected,Channels.admitted] := by
      cases channels <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hemission : emission ∈ [Emission.rejected,Emission.admitted] := by
      cases emission <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hyield : yield ∈ [Yield.rejected,Yield.admitted] := by
      cases yield <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hlifetime : lifetime ∈ [Lifetime.rejected,Lifetime.admitted] := by
      cases lifetime <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcustody : custody ∈ [Custody.rejected,Custody.admitted] := by
      cases custody <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hextension : extension ∈ [Extension.rejected,Extension.admitted] := by
      cases extension <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ carrier _ hcarrier
    apply CommonRefinement.memFlatMap _ _ transition _ htransition
    apply CommonRefinement.memFlatMap _ _ channels _ hchannels
    apply CommonRefinement.memFlatMap _ _ emission _ hemission
    apply CommonRefinement.memFlatMap _ _ yield _ hyield
    apply CommonRefinement.memFlatMap _ _ lifetime _ hlifetime
    apply CommonRefinement.memFlatMap _ _ custody _ hcustody
    exact Count.TraceDerivation.memMap _ extension _ hextension

theorem sourceDecisionBlock0000 (yield : Yield) (lifetime : Lifetime) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,yield,lifetime,custody,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,yield,lifetime,custody,extension⟩ := by
 cases yield <;> cases lifetime <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock0001 (yield : Yield) (lifetime : Lifetime) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,yield,lifetime,custody,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,yield,lifetime,custody,extension⟩ := by
 cases yield <;> cases lifetime <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock0010 (yield : Yield) (lifetime : Lifetime) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,yield,lifetime,custody,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,yield,lifetime,custody,extension⟩ := by
 cases yield <;> cases lifetime <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock0011 (yield : Yield) (lifetime : Lifetime) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,yield,lifetime,custody,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,yield,lifetime,custody,extension⟩ := by
 cases yield <;> cases lifetime <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock0100 (yield : Yield) (lifetime : Lifetime) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,yield,lifetime,custody,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,yield,lifetime,custody,extension⟩ := by
 cases yield <;> cases lifetime <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock0101 (yield : Yield) (lifetime : Lifetime) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,yield,lifetime,custody,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,yield,lifetime,custody,extension⟩ := by
 cases yield <;> cases lifetime <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock0110 (yield : Yield) (lifetime : Lifetime) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,yield,lifetime,custody,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,yield,lifetime,custody,extension⟩ := by
 cases yield <;> cases lifetime <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock0111 (yield : Yield) (lifetime : Lifetime) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,yield,lifetime,custody,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,yield,lifetime,custody,extension⟩ := by
 cases yield <;> cases lifetime <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1000 (yield : Yield) (lifetime : Lifetime) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,yield,lifetime,custody,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,yield,lifetime,custody,extension⟩ := by
 cases yield <;> cases lifetime <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1001 (yield : Yield) (lifetime : Lifetime) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,yield,lifetime,custody,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,yield,lifetime,custody,extension⟩ := by
 cases yield <;> cases lifetime <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1010 (yield : Yield) (lifetime : Lifetime) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,yield,lifetime,custody,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,yield,lifetime,custody,extension⟩ := by
 cases yield <;> cases lifetime <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1011 (yield : Yield) (lifetime : Lifetime) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,yield,lifetime,custody,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,yield,lifetime,custody,extension⟩ := by
 cases yield <;> cases lifetime <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1100 (yield : Yield) (lifetime : Lifetime) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,yield,lifetime,custody,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,yield,lifetime,custody,extension⟩ := by
 cases yield <;> cases lifetime <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1101 (yield : Yield) (lifetime : Lifetime) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,yield,lifetime,custody,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,yield,lifetime,custody,extension⟩ := by
 cases yield <;> cases lifetime <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1110 (yield : Yield) (lifetime : Lifetime) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,yield,lifetime,custody,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,yield,lifetime,custody,extension⟩ := by
 cases yield <;> cases lifetime <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1111 (yield : Yield) (lifetime : Lifetime) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,yield,lifetime,custody,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,yield,lifetime,custody,extension⟩ := by
 cases yield <;> cases lifetime <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk carrier transition channels emission yield lifetime custody extension =>
  cases carrier <;> cases transition <;> cases channels <;> cases emission
  · exact sourceDecisionBlock0000 yield lifetime custody extension
  · exact sourceDecisionBlock0001 yield lifetime custody extension
  · exact sourceDecisionBlock0010 yield lifetime custody extension
  · exact sourceDecisionBlock0011 yield lifetime custody extension
  · exact sourceDecisionBlock0100 yield lifetime custody extension
  · exact sourceDecisionBlock0101 yield lifetime custody extension
  · exact sourceDecisionBlock0110 yield lifetime custody extension
  · exact sourceDecisionBlock0111 yield lifetime custody extension
  · exact sourceDecisionBlock1000 yield lifetime custody extension
  · exact sourceDecisionBlock1001 yield lifetime custody extension
  · exact sourceDecisionBlock1010 yield lifetime custody extension
  · exact sourceDecisionBlock1011 yield lifetime custody extension
  · exact sourceDecisionBlock1100 yield lifetime custody extension
  · exact sourceDecisionBlock1101 yield lifetime custody extension
  · exact sourceDecisionBlock1110 yield lifetime custody extension
  · exact sourceDecisionBlock1111 yield lifetime custody extension

theorem carrierCriterion (value : Carrier) : SFT.Host.Text.equal (carrierName value) "held-molecular-carrier-and-excitation" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem transitionCriterion (value : Transition) : SFT.Host.Text.equal (transitionName value) "held-initial-and-final-molecular-states" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem channelsCriterion (value : Channels) : SFT.Host.Text.equal (channelsName value) "complete-radiative-nonradiative-partition" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem emissionCriterion (value : Emission) : SFT.Host.Text.equal (emissionName value) "exact-positive-emission-support-or-EmptyOne" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem yieldCriterion (value : Yield) : SFT.Host.Text.equal (yieldName value) "exact-outcome-over-excitation-ratio" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem lifetimeCriterion (value : Lifetime) : SFT.Host.Text.equal (lifetimeName value) "exact-positive-observation-lifetime-or-EmptyOne" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem custodyCriterion (value : Custody) : SFT.Host.Text.equal (custodyName value) "complete-emission-yield-lifetime-condition-custody" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem extensionCriterion (value : Extension) : SFT.Host.Text.equal (extensionName value) "successor-retains-and-repartitions-complete-counts" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [carrierCriterion, transitionCriterion, channelsCriterion, emissionCriterion, yieldCriterion, lifetimeCriterion, custodyCriterion, extensionCriterion]
  cases c with
  | mk carrier transition channels emission yield lifetime custody extension =>
    cases carrier <;> cases transition <;> cases channels <;> cases emission <;> cases yield <;> cases lifetime <;> cases custody <;> cases extension
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.carrier = .admitted ∧ c.transition = .admitted ∧ c.channels = .admitted ∧ c.emission = .admitted ∧ c.yield = .admitted ∧ c.lifetime = .admitted ∧ c.custody = .admitted ∧ c.extension = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk carrier transition channels emission yield lifetime custody extension =>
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

theorem transition_rejected_rejected (c : Candidate) (h : c.transition = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.transition eq
    rw [h] at field
    cases field

theorem channels_rejected_rejected (c : Candidate) (h : c.channels = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.channels eq
    rw [h] at field
    cases field

theorem emission_rejected_rejected (c : Candidate) (h : c.emission = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.emission eq
    rw [h] at field
    cases field

theorem yield_rejected_rejected (c : Candidate) (h : c.yield = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.yield eq
    rw [h] at field
    cases field

theorem lifetime_rejected_rejected (c : Candidate) (h : c.lifetime = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.lifetime eq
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

end SFT.Chemistry.FluorescenceYieldLifetimeGrammar
