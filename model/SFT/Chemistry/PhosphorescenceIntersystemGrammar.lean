import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.PhosphorescenceIntersystemGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Carrier where
  | rejected | admitted

def carrierName : Carrier → String
  | .rejected => "detached-phosphorescence-number"
  | .admitted => "held-molecular-carrier"

inductive Spin where
  | rejected | admitted

def spinName : Spin → String
  | .rejected => "phosphorescence-without-spin-path"
  | .admitted => "held-distinct-source-and-intersystem-spin-states"

inductive Path where
  | rejected | admitted

def pathName : Path → String
  | .rejected => "single-emission-arrow"
  | .admitted => "held-excitation-intersystem-final-state-path"

inductive Emission where
  | rejected | admitted

def emissionName : Emission → String
  | .rejected => "signed-floating-emission-value"
  | .admitted => "exact-positive-emission-support-or-EmptyOne"

inductive Yield where
  | rejected | admitted

def yieldName : Yield → String
  | .rejected => "fitted-phosphorescence-yield"
  | .admitted => "exact-outcome-over-excitation-ratio-or-EmptyOne"

inductive Lifetime where
  | rejected | admitted

def lifetimeName : Lifetime → String
  | .rejected => "imported-continuous-tail"
  | .admitted => "exact-positive-finite-lifetime-or-EmptyOne"

inductive Custody where
  | rejected | admitted

def custodyName : Custody → String
  | .rejected => "selected-long-lived-emissions"
  | .admitted => "complete-emission-lifetime-spin-condition-custody"

inductive Extension where
  | rejected | admitted

def extensionName : Extension → String
  | .rejected => "refitted-added-intersystem-path"
  | .admitted => "successor-retains-and-appends-complete-paths"

set_option genInjectivity false in
structure Candidate where
  carrier : Carrier
  spin : Spin
  path : Path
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


def sourceFields (c : Candidate) : List String := [carrierName c.carrier, spinName c.spin, pathName c.path, emissionName c.emission, yieldName c.yield, lifetimeName c.lifetime, custodyName c.custody, extensionName c.extension]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "carrier=" (carrierName c.carrier), SFT.Host.Text.append "spin=" (spinName c.spin), SFT.Host.Text.append "path=" (pathName c.path), SFT.Host.Text.append "emission=" (emissionName c.emission), SFT.Host.Text.append "yield=" (yieldName c.yield), SFT.Host.Text.append "lifetime=" (lifetimeName c.lifetime), SFT.Host.Text.append "custody=" (custodyName c.custody), SFT.Host.Text.append "extension=" (extensionName c.extension)]
def survivorId : String := "held-molecular-carrier__held-distinct-source-and-intersystem-spin-states__held-excitation-intersystem-final-state-path__exact-positive-emission-support-or-EmptyOne__exact-outcome-over-excitation-ratio-or-EmptyOne__exact-positive-finite-lifetime-or-EmptyOne__complete-emission-lifetime-spin-condition-custody__successor-retains-and-appends-complete-paths"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (carrierName c.carrier) "held-molecular-carrier" &&
  SFT.Host.Text.equal (spinName c.spin) "held-distinct-source-and-intersystem-spin-states" &&
  SFT.Host.Text.equal (pathName c.path) "held-excitation-intersystem-final-state-path" &&
  SFT.Host.Text.equal (emissionName c.emission) "exact-positive-emission-support-or-EmptyOne" &&
  SFT.Host.Text.equal (yieldName c.yield) "exact-outcome-over-excitation-ratio-or-EmptyOne" &&
  SFT.Host.Text.equal (lifetimeName c.lifetime) "exact-positive-finite-lifetime-or-EmptyOne" &&
  SFT.Host.Text.equal (custodyName c.custody) "complete-emission-lifetime-spin-condition-custody" &&
  SFT.Host.Text.equal (extensionName c.extension) "successor-retains-and-appends-complete-paths"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (carrierName c.carrier) "held-molecular-carrier") then "A number cannot identify the emitting molecule." else
  if !(SFT.Host.Text.equal (spinName c.spin) "held-distinct-source-and-intersystem-spin-states") then "The process loses its defining intersystem distinction." else
  if !(SFT.Host.Text.equal (pathName c.path) "held-excitation-intersystem-final-state-path") then "A direct arrow erases the intermediate state." else
  if !(SFT.Host.Text.equal (emissionName c.emission) "exact-positive-emission-support-or-EmptyOne") then "A signed float is not native exact support." else
  if !(SFT.Host.Text.equal (yieldName c.yield) "exact-outcome-over-excitation-ratio-or-EmptyOne") then "A fitted scalar can hide lost channels." else
  if !(SFT.Host.Text.equal (lifetimeName c.lifetime) "exact-positive-finite-lifetime-or-EmptyOne") then "A continuum tail is not a finite observation ledger." else
  if !(SFT.Host.Text.equal (custodyName c.custody) "complete-emission-lifetime-spin-condition-custody") then "Selection erases quenched, unavailable and unresolved rows." else
  if !(SFT.Host.Text.equal (extensionName c.extension) "successor-retains-and-appends-complete-paths") then "Refitting changes earlier paths." else
  "held-molecular-carrier__held-distinct-source-and-intersystem-spin-states__held-excitation-intersystem-final-state-path__exact-positive-emission-support-or-EmptyOne__exact-outcome-over-excitation-ratio-or-EmptyOne__exact-positive-finite-lifetime-or-EmptyOne__complete-emission-lifetime-spin-condition-custody__successor-retains-and-appends-complete-paths"

def generationRule : String := "Generate the literal product of eight registered photoluminescence-custody decisions."
def grammarBoundary : String := "Eight dimensions exhaust carrier, spin, path, emission, yield, lifetime, custody and extension."

def candidates : List Candidate :=
  ([Carrier.rejected,Carrier.admitted]).flatMap fun carrier =>
  ([Spin.rejected,Spin.admitted]).flatMap fun spin =>
  ([Path.rejected,Path.admitted]).flatMap fun path =>
  ([Emission.rejected,Emission.admitted]).flatMap fun emission =>
  ([Yield.rejected,Yield.admitted]).flatMap fun yield =>
  ([Lifetime.rejected,Lifetime.admitted]).flatMap fun lifetime =>
  ([Custody.rejected,Custody.admitted]).flatMap fun custody =>
  ([Extension.rejected,Extension.admitted]).map fun extension =>
  ⟨carrier,spin,path,emission,yield,lifetime,custody,extension⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk carrier spin path emission yield lifetime custody extension =>
    have hcarrier : carrier ∈ [Carrier.rejected,Carrier.admitted] := by
      cases carrier <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hspin : spin ∈ [Spin.rejected,Spin.admitted] := by
      cases spin <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hpath : path ∈ [Path.rejected,Path.admitted] := by
      cases path <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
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
    apply CommonRefinement.memFlatMap _ _ spin _ hspin
    apply CommonRefinement.memFlatMap _ _ path _ hpath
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
 | mk carrier spin path emission yield lifetime custody extension =>
  cases carrier <;> cases spin <;> cases path <;> cases emission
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

theorem carrierCriterion (value : Carrier) : SFT.Host.Text.equal (carrierName value) "held-molecular-carrier" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem spinCriterion (value : Spin) : SFT.Host.Text.equal (spinName value) "held-distinct-source-and-intersystem-spin-states" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem pathCriterion (value : Path) : SFT.Host.Text.equal (pathName value) "held-excitation-intersystem-final-state-path" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem emissionCriterion (value : Emission) : SFT.Host.Text.equal (emissionName value) "exact-positive-emission-support-or-EmptyOne" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem yieldCriterion (value : Yield) : SFT.Host.Text.equal (yieldName value) "exact-outcome-over-excitation-ratio-or-EmptyOne" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem lifetimeCriterion (value : Lifetime) : SFT.Host.Text.equal (lifetimeName value) "exact-positive-finite-lifetime-or-EmptyOne" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem custodyCriterion (value : Custody) : SFT.Host.Text.equal (custodyName value) "complete-emission-lifetime-spin-condition-custody" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem extensionCriterion (value : Extension) : SFT.Host.Text.equal (extensionName value) "successor-retains-and-appends-complete-paths" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [carrierCriterion, spinCriterion, pathCriterion, emissionCriterion, yieldCriterion, lifetimeCriterion, custodyCriterion, extensionCriterion]
  cases c with
  | mk carrier spin path emission yield lifetime custody extension =>
    cases carrier <;> cases spin <;> cases path <;> cases emission <;> cases yield <;> cases lifetime <;> cases custody <;> cases extension
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.carrier = .admitted ∧ c.spin = .admitted ∧ c.path = .admitted ∧ c.emission = .admitted ∧ c.yield = .admitted ∧ c.lifetime = .admitted ∧ c.custody = .admitted ∧ c.extension = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk carrier spin path emission yield lifetime custody extension =>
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

theorem spin_rejected_rejected (c : Candidate) (h : c.spin = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.spin eq
    rw [h] at field
    cases field

theorem path_rejected_rejected (c : Candidate) (h : c.path = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.path eq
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

end SFT.Chemistry.PhosphorescenceIntersystemGrammar
