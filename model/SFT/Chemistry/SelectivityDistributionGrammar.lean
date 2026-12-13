import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.SelectivityDistributionGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
set_option maxHeartbeats 20000000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Carrier where
  | rejected | admitted

def carrierName : Carrier → String
  | .rejected => "major-product-only-carrier"
  | .admitted => "complete-positive-finite-product-support"

inductive Chemo where
  | rejected | admitted

def chemoName : Chemo → String
  | .rejected => "named-functional-group-preference"
  | .admitted => "exact-chemo-site-partition"

inductive Regio where
  | rejected | admitted

def regioName : Regio → String
  | .rejected => "imported-direction-rule"
  | .admitted => "exact-regio-site-partition"

inductive Stereo where
  | rejected | admitted

def stereoName : Stereo → String
  | .rejected => "preferred-stereoisomer-only"
  | .admitted => "exact-stereo-site-partition"

inductive Amount where
  | rejected | admitted

def amountName : Amount → String
  | .rejected => "amount-selects-product-support"
  | .admitted => "postseal-held-amount-record-per-reported-product"

inductive Observation where
  | rejected | admitted

def observationName : Observation → String
  | .rejected => "favourable-or-major-row-filter"
  | .admitted => "complete-registered-product-distribution"

inductive Arithmetic where
  | rejected | admitted

def arithmeticName : Arithmetic → String
  | .rejected => "signed-decimal-probability-native-law"
  | .admitted => "exact-partition-and-EmptyOne-absence"

inductive Extension where
  | rejected | admitted

def extensionName : Extension → String
  | .rejected => "reaction-specific-exception"
  | .admitted => "fresh-product-successor-preserves-all-prior-classes"

set_option genInjectivity false in
structure Candidate where
  carrier : Carrier
  chemo : Chemo
  regio : Regio
  stereo : Stereo
  amount : Amount
  observation : Observation
  arithmetic : Arithmetic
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


def sourceFields (c : Candidate) : List String := [carrierName c.carrier, chemoName c.chemo, regioName c.regio, stereoName c.stereo, amountName c.amount, observationName c.observation, arithmeticName c.arithmetic, extensionName c.extension]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "carrier=" (carrierName c.carrier), SFT.Host.Text.append "chemo=" (chemoName c.chemo), SFT.Host.Text.append "regio=" (regioName c.regio), SFT.Host.Text.append "stereo=" (stereoName c.stereo), SFT.Host.Text.append "amount=" (amountName c.amount), SFT.Host.Text.append "observation=" (observationName c.observation), SFT.Host.Text.append "arithmetic=" (arithmeticName c.arithmetic), SFT.Host.Text.append "extension=" (extensionName c.extension)]
def survivorId : String := "complete-positive-finite-product-support__exact-chemo-site-partition__exact-regio-site-partition__exact-stereo-site-partition__postseal-held-amount-record-per-reported-product__complete-registered-product-distribution__exact-partition-and-EmptyOne-absence__fresh-product-successor-preserves-all-prior-classes"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (carrierName c.carrier) "complete-positive-finite-product-support" &&
  SFT.Host.Text.equal (chemoName c.chemo) "exact-chemo-site-partition" &&
  SFT.Host.Text.equal (regioName c.regio) "exact-regio-site-partition" &&
  SFT.Host.Text.equal (stereoName c.stereo) "exact-stereo-site-partition" &&
  SFT.Host.Text.equal (amountName c.amount) "postseal-held-amount-record-per-reported-product" &&
  SFT.Host.Text.equal (observationName c.observation) "complete-registered-product-distribution" &&
  SFT.Host.Text.equal (arithmeticName c.arithmetic) "exact-partition-and-EmptyOne-absence" &&
  SFT.Host.Text.equal (extensionName c.extension) "fresh-product-successor-preserves-all-prior-classes"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (carrierName c.carrier) "complete-positive-finite-product-support") then "A selected product erases the alternative support." else
  if !(SFT.Host.Text.equal (chemoName c.chemo) "exact-chemo-site-partition") then "A reaction name cannot select a functional-group outcome." else
  if !(SFT.Host.Text.equal (regioName c.regio) "exact-regio-site-partition") then "An imported orientation rule cannot select a site." else
  if !(SFT.Host.Text.equal (stereoName c.stereo) "exact-stereo-site-partition") then "A preferred stereoisomer erases lawful alternatives." else
  if !(SFT.Host.Text.equal (amountName c.amount) "postseal-held-amount-record-per-reported-product") then "A measured amount cannot choose which products are generated." else
  if !(SFT.Host.Text.equal (observationName c.observation) "complete-registered-product-distribution") then "Filtering destroys falsifiability." else
  if !(SFT.Host.Text.equal (arithmeticName c.arithmetic) "exact-partition-and-EmptyOne-absence") then "External continuum arithmetic is outside native forcing." else
  if !(SFT.Host.Text.equal (extensionName c.extension) "fresh-product-successor-preserves-all-prior-classes") then "An exception fitted to a reaction is an extra rule." else
  "complete-positive-finite-product-support__exact-chemo-site-partition__exact-regio-site-partition__exact-stereo-site-partition__postseal-held-amount-record-per-reported-product__complete-registered-product-distribution__exact-partition-and-EmptyOne-absence__fresh-product-successor-preserves-all-prior-classes"

def generationRule : String := "Generate the Cartesian product of the eight registered binary structural decisions exactly once."
def grammarBoundary : String := "Eight dimensions exhaust carrier, three selectivity partitions, amount custody, complete observation, native arithmetic and extension."

def candidates : List Candidate :=
  ([Carrier.rejected,Carrier.admitted]).flatMap fun carrier =>
  ([Chemo.rejected,Chemo.admitted]).flatMap fun chemo =>
  ([Regio.rejected,Regio.admitted]).flatMap fun regio =>
  ([Stereo.rejected,Stereo.admitted]).flatMap fun stereo =>
  ([Amount.rejected,Amount.admitted]).flatMap fun amount =>
  ([Observation.rejected,Observation.admitted]).flatMap fun observation =>
  ([Arithmetic.rejected,Arithmetic.admitted]).flatMap fun arithmetic =>
  ([Extension.rejected,Extension.admitted]).map fun extension =>
  ⟨carrier,chemo,regio,stereo,amount,observation,arithmetic,extension⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk carrier chemo regio stereo amount observation arithmetic extension =>
    have hcarrier : carrier ∈ [Carrier.rejected,Carrier.admitted] := by
      cases carrier <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hchemo : chemo ∈ [Chemo.rejected,Chemo.admitted] := by
      cases chemo <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hregio : regio ∈ [Regio.rejected,Regio.admitted] := by
      cases regio <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hstereo : stereo ∈ [Stereo.rejected,Stereo.admitted] := by
      cases stereo <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hamount : amount ∈ [Amount.rejected,Amount.admitted] := by
      cases amount <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hobservation : observation ∈ [Observation.rejected,Observation.admitted] := by
      cases observation <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have harithmetic : arithmetic ∈ [Arithmetic.rejected,Arithmetic.admitted] := by
      cases arithmetic <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hextension : extension ∈ [Extension.rejected,Extension.admitted] := by
      cases extension <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ carrier _ hcarrier
    apply CommonRefinement.memFlatMap _ _ chemo _ hchemo
    apply CommonRefinement.memFlatMap _ _ regio _ hregio
    apply CommonRefinement.memFlatMap _ _ stereo _ hstereo
    apply CommonRefinement.memFlatMap _ _ amount _ hamount
    apply CommonRefinement.memFlatMap _ _ observation _ hobservation
    apply CommonRefinement.memFlatMap _ _ arithmetic _ harithmetic
    exact Count.TraceDerivation.memMap _ extension _ hextension

theorem sourceDecisionBlock0000 (amount : Amount) (observation : Observation) (arithmetic : Arithmetic) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,amount,observation,arithmetic,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,amount,observation,arithmetic,extension⟩ := by
 cases amount <;> cases observation <;> cases arithmetic <;> cases extension <;> rfl

theorem sourceDecisionBlock0001 (amount : Amount) (observation : Observation) (arithmetic : Arithmetic) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,amount,observation,arithmetic,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,amount,observation,arithmetic,extension⟩ := by
 cases amount <;> cases observation <;> cases arithmetic <;> cases extension <;> rfl

theorem sourceDecisionBlock0010 (amount : Amount) (observation : Observation) (arithmetic : Arithmetic) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,amount,observation,arithmetic,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,amount,observation,arithmetic,extension⟩ := by
 cases amount <;> cases observation <;> cases arithmetic <;> cases extension <;> rfl

theorem sourceDecisionBlock0011 (amount : Amount) (observation : Observation) (arithmetic : Arithmetic) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,amount,observation,arithmetic,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,amount,observation,arithmetic,extension⟩ := by
 cases amount <;> cases observation <;> cases arithmetic <;> cases extension <;> rfl

theorem sourceDecisionBlock0100 (amount : Amount) (observation : Observation) (arithmetic : Arithmetic) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,amount,observation,arithmetic,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,amount,observation,arithmetic,extension⟩ := by
 cases amount <;> cases observation <;> cases arithmetic <;> cases extension <;> rfl

theorem sourceDecisionBlock0101 (amount : Amount) (observation : Observation) (arithmetic : Arithmetic) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,amount,observation,arithmetic,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,amount,observation,arithmetic,extension⟩ := by
 cases amount <;> cases observation <;> cases arithmetic <;> cases extension <;> rfl

theorem sourceDecisionBlock0110 (amount : Amount) (observation : Observation) (arithmetic : Arithmetic) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,amount,observation,arithmetic,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,amount,observation,arithmetic,extension⟩ := by
 cases amount <;> cases observation <;> cases arithmetic <;> cases extension <;> rfl

theorem sourceDecisionBlock0111 (amount : Amount) (observation : Observation) (arithmetic : Arithmetic) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,amount,observation,arithmetic,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,amount,observation,arithmetic,extension⟩ := by
 cases amount <;> cases observation <;> cases arithmetic <;> cases extension <;> rfl

theorem sourceDecisionBlock1000 (amount : Amount) (observation : Observation) (arithmetic : Arithmetic) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,amount,observation,arithmetic,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,amount,observation,arithmetic,extension⟩ := by
 cases amount <;> cases observation <;> cases arithmetic <;> cases extension <;> rfl

theorem sourceDecisionBlock1001 (amount : Amount) (observation : Observation) (arithmetic : Arithmetic) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,amount,observation,arithmetic,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,amount,observation,arithmetic,extension⟩ := by
 cases amount <;> cases observation <;> cases arithmetic <;> cases extension <;> rfl

theorem sourceDecisionBlock1010 (amount : Amount) (observation : Observation) (arithmetic : Arithmetic) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,amount,observation,arithmetic,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,amount,observation,arithmetic,extension⟩ := by
 cases amount <;> cases observation <;> cases arithmetic <;> cases extension <;> rfl

theorem sourceDecisionBlock1011 (amount : Amount) (observation : Observation) (arithmetic : Arithmetic) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,amount,observation,arithmetic,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,amount,observation,arithmetic,extension⟩ := by
 cases amount <;> cases observation <;> cases arithmetic <;> cases extension <;> rfl

theorem sourceDecisionBlock1100 (amount : Amount) (observation : Observation) (arithmetic : Arithmetic) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,amount,observation,arithmetic,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,amount,observation,arithmetic,extension⟩ := by
 cases amount <;> cases observation <;> cases arithmetic <;> cases extension <;> rfl

theorem sourceDecisionBlock1101 (amount : Amount) (observation : Observation) (arithmetic : Arithmetic) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,amount,observation,arithmetic,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,amount,observation,arithmetic,extension⟩ := by
 cases amount <;> cases observation <;> cases arithmetic <;> cases extension <;> rfl

theorem sourceDecisionBlock1110 (amount : Amount) (observation : Observation) (arithmetic : Arithmetic) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,amount,observation,arithmetic,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,amount,observation,arithmetic,extension⟩ := by
 cases amount <;> cases observation <;> cases arithmetic <;> cases extension <;> rfl

theorem sourceDecisionBlock1111 (amount : Amount) (observation : Observation) (arithmetic : Arithmetic) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,amount,observation,arithmetic,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,amount,observation,arithmetic,extension⟩ := by
 cases amount <;> cases observation <;> cases arithmetic <;> cases extension <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk carrier chemo regio stereo amount observation arithmetic extension =>
  cases carrier <;> cases chemo <;> cases regio <;> cases stereo
  · exact sourceDecisionBlock0000 amount observation arithmetic extension
  · exact sourceDecisionBlock0001 amount observation arithmetic extension
  · exact sourceDecisionBlock0010 amount observation arithmetic extension
  · exact sourceDecisionBlock0011 amount observation arithmetic extension
  · exact sourceDecisionBlock0100 amount observation arithmetic extension
  · exact sourceDecisionBlock0101 amount observation arithmetic extension
  · exact sourceDecisionBlock0110 amount observation arithmetic extension
  · exact sourceDecisionBlock0111 amount observation arithmetic extension
  · exact sourceDecisionBlock1000 amount observation arithmetic extension
  · exact sourceDecisionBlock1001 amount observation arithmetic extension
  · exact sourceDecisionBlock1010 amount observation arithmetic extension
  · exact sourceDecisionBlock1011 amount observation arithmetic extension
  · exact sourceDecisionBlock1100 amount observation arithmetic extension
  · exact sourceDecisionBlock1101 amount observation arithmetic extension
  · exact sourceDecisionBlock1110 amount observation arithmetic extension
  · exact sourceDecisionBlock1111 amount observation arithmetic extension

theorem carrierCriterion (value : Carrier) : SFT.Host.Text.equal (carrierName value) "complete-positive-finite-product-support" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem chemoCriterion (value : Chemo) : SFT.Host.Text.equal (chemoName value) "exact-chemo-site-partition" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem regioCriterion (value : Regio) : SFT.Host.Text.equal (regioName value) "exact-regio-site-partition" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem stereoCriterion (value : Stereo) : SFT.Host.Text.equal (stereoName value) "exact-stereo-site-partition" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem amountCriterion (value : Amount) : SFT.Host.Text.equal (amountName value) "postseal-held-amount-record-per-reported-product" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem observationCriterion (value : Observation) : SFT.Host.Text.equal (observationName value) "complete-registered-product-distribution" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem arithmeticCriterion (value : Arithmetic) : SFT.Host.Text.equal (arithmeticName value) "exact-partition-and-EmptyOne-absence" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem extensionCriterion (value : Extension) : SFT.Host.Text.equal (extensionName value) "fresh-product-successor-preserves-all-prior-classes" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [carrierCriterion, chemoCriterion, regioCriterion, stereoCriterion, amountCriterion, observationCriterion, arithmeticCriterion, extensionCriterion]
  cases c with
  | mk carrier chemo regio stereo amount observation arithmetic extension =>
    cases carrier <;> cases chemo <;> cases regio <;> cases stereo <;> cases amount <;> cases observation <;> cases arithmetic <;> cases extension
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.carrier = .admitted ∧ c.chemo = .admitted ∧ c.regio = .admitted ∧ c.stereo = .admitted ∧ c.amount = .admitted ∧ c.observation = .admitted ∧ c.arithmetic = .admitted ∧ c.extension = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk carrier chemo regio stereo amount observation arithmetic extension =>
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

theorem cycle_rejected_rejected (c : Candidate) (h : c.chemo = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.chemo eq
    rw [h] at field
    cases field

theorem supports_rejected_rejected (c : Candidate) (h : c.regio = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.regio eq
    rw [h] at field
    cases field

theorem transition_rejected_rejected (c : Candidate) (h : c.stereo = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.stereo eq
    rw [h] at field
    cases field

theorem phase_rejected_rejected (c : Candidate) (h : c.amount = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.amount eq
    rw [h] at field
    cases field

theorem stereochemistry_rejected_rejected (c : Candidate) (h : c.observation = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.observation eq
    rw [h] at field
    cases field

theorem observation_rejected_rejected (c : Candidate) (h : c.arithmetic = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.arithmetic eq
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

end SFT.Chemistry.SelectivityDistributionGrammar
