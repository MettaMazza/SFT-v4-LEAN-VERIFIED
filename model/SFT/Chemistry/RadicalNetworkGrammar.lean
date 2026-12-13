import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.RadicalNetworkGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
set_option maxHeartbeats 20000000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Carrier where
  | rejected | admitted

def carrierName : Carrier → String
  | .rejected => "selected-chain-fragment-or-erased-coproduct"
  | .admitted => "complete-retained-network-carrier"

inductive Support where
  | rejected | admitted

def supportName : Support → String
  | .rejected => "created-destroyed-or-dot-only-radical"
  | .admitted => "two-exact-held-radical-supports"

inductive Initiation where
  | rejected | admitted

def initiationName : Initiation → String
  | .rejected => "free-radical-assumed-or-randomly-created"
  | .admitted => "closed-pair-opens-to-two-retained-active-sites"

inductive Propagation where
  | rejected | admitted

def propagationName : Propagation → String
  | .rejected => "mass-increase-story-or-measured-chain-selector"
  | .admitted => "one-active-support-and-one-bond-layer-relocate"

inductive Recurrence where
  | rejected | admitted

def recurrenceName : Recurrence → String
  | .rejected => "single-step-or-unbounded-assertion"
  | .admitted => "positive-finite-contiguous-propagation-family"

inductive Termination where
  | rejected | admitted

def terminationName : Termination → String
  | .rejected => "active-support-erased-or-numerical-zero"
  | .admitted => "two-active-supports-close-to-EmptyOne"

inductive Observation where
  | rejected | admitted

def observationName : Observation → String
  | .rejected => "external-chain-vector-open-before-seal"
  | .admitted => "value-free-initiation-propagation-termination-seal"

inductive Extension where
  | rejected | admitted

def extensionName : Extension → String
  | .rejected => "species-exception-or-recomputed-prefix"
  | .admitted => "fresh-unchanged-carrier-successor-no-extra-rule"

set_option genInjectivity false in
structure Candidate where
  carrier : Carrier
  support : Support
  initiation : Initiation
  propagation : Propagation
  recurrence : Recurrence
  termination : Termination
  observation : Observation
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


def sourceFields (c : Candidate) : List String := [carrierName c.carrier, supportName c.support, initiationName c.initiation, propagationName c.propagation, recurrenceName c.recurrence, terminationName c.termination, observationName c.observation, extensionName c.extension]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "carrier=" (carrierName c.carrier), SFT.Host.Text.append "support=" (supportName c.support), SFT.Host.Text.append "initiation=" (initiationName c.initiation), SFT.Host.Text.append "propagation=" (propagationName c.propagation), SFT.Host.Text.append "recurrence=" (recurrenceName c.recurrence), SFT.Host.Text.append "termination=" (terminationName c.termination), SFT.Host.Text.append "observation=" (observationName c.observation), SFT.Host.Text.append "extension=" (extensionName c.extension)]
def survivorId : String := "complete-retained-network-carrier__two-exact-held-radical-supports__closed-pair-opens-to-two-retained-active-sites__one-active-support-and-one-bond-layer-relocate__positive-finite-contiguous-propagation-family__two-active-supports-close-to-EmptyOne__value-free-initiation-propagation-termination-seal__fresh-unchanged-carrier-successor-no-extra-rule"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (carrierName c.carrier) "complete-retained-network-carrier" &&
  SFT.Host.Text.equal (supportName c.support) "two-exact-held-radical-supports" &&
  SFT.Host.Text.equal (initiationName c.initiation) "closed-pair-opens-to-two-retained-active-sites" &&
  SFT.Host.Text.equal (propagationName c.propagation) "one-active-support-and-one-bond-layer-relocate" &&
  SFT.Host.Text.equal (recurrenceName c.recurrence) "positive-finite-contiguous-propagation-family" &&
  SFT.Host.Text.equal (terminationName c.termination) "two-active-supports-close-to-EmptyOne" &&
  SFT.Host.Text.equal (observationName c.observation) "value-free-initiation-propagation-termination-seal" &&
  SFT.Host.Text.equal (extensionName c.extension) "fresh-unchanged-carrier-successor-no-extra-rule"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (carrierName c.carrier) "complete-retained-network-carrier") then "A fragment cannot close a radical network." else
  if !(SFT.Host.Text.equal (supportName c.support) "two-exact-held-radical-supports") then "A typographic dot does not retain support identity." else
  if !(SFT.Host.Text.equal (initiationName c.initiation) "closed-pair-opens-to-two-retained-active-sites") then "An assumed active center is not generated." else
  if !(SFT.Host.Text.equal (propagationName c.propagation) "one-active-support-and-one-bond-layer-relocate") then "A name or observed chain length cannot select the step." else
  if !(SFT.Host.Text.equal (recurrenceName c.recurrence) "positive-finite-contiguous-propagation-family") then "One example does not force the chain family." else
  if !(SFT.Host.Text.equal (terminationName c.termination) "two-active-supports-close-to-EmptyOne") then "Erasure or numerical zero destroys reversibility." else
  if !(SFT.Host.Text.equal (observationName c.observation) "value-free-initiation-propagation-termination-seal") then "Opened outcomes could choose the law." else
  if !(SFT.Host.Text.equal (extensionName c.extension) "fresh-unchanged-carrier-successor-no-extra-rule") then "A species exception is not a general chain law." else
  "complete-retained-network-carrier__two-exact-held-radical-supports__closed-pair-opens-to-two-retained-active-sites__one-active-support-and-one-bond-layer-relocate__positive-finite-contiguous-propagation-family__two-active-supports-close-to-EmptyOne__value-free-initiation-propagation-termination-seal__fresh-unchanged-carrier-successor-no-extra-rule"

def generationRule : String := "Generate the literal product of carrier, support, initiation, propagation, recurrence, termination, observation and extension coordinates; decide all 256 forms only from admitted Fold laws."
def grammarBoundary : String := "Every complete finite carrier, two retained radical labels, exact pair opening, every positive finite propagation recurrence, exact pair closure, all three IUPAC records, all 67 article table rows, all 24 archive members and all 29 article/supplement pages."

def candidates : List Candidate :=
  ([Carrier.rejected,Carrier.admitted]).flatMap fun carrier =>
  ([Support.rejected,Support.admitted]).flatMap fun support =>
  ([Initiation.rejected,Initiation.admitted]).flatMap fun initiation =>
  ([Propagation.rejected,Propagation.admitted]).flatMap fun propagation =>
  ([Recurrence.rejected,Recurrence.admitted]).flatMap fun recurrence =>
  ([Termination.rejected,Termination.admitted]).flatMap fun termination =>
  ([Observation.rejected,Observation.admitted]).flatMap fun observation =>
  ([Extension.rejected,Extension.admitted]).map fun extension =>
  ⟨carrier,support,initiation,propagation,recurrence,termination,observation,extension⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk carrier support initiation propagation recurrence termination observation extension =>
    have hcarrier : carrier ∈ [Carrier.rejected,Carrier.admitted] := by
      cases carrier <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hsupport : support ∈ [Support.rejected,Support.admitted] := by
      cases support <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hinitiation : initiation ∈ [Initiation.rejected,Initiation.admitted] := by
      cases initiation <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hpropagation : propagation ∈ [Propagation.rejected,Propagation.admitted] := by
      cases propagation <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hrecurrence : recurrence ∈ [Recurrence.rejected,Recurrence.admitted] := by
      cases recurrence <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have htermination : termination ∈ [Termination.rejected,Termination.admitted] := by
      cases termination <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hobservation : observation ∈ [Observation.rejected,Observation.admitted] := by
      cases observation <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hextension : extension ∈ [Extension.rejected,Extension.admitted] := by
      cases extension <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ carrier _ hcarrier
    apply CommonRefinement.memFlatMap _ _ support _ hsupport
    apply CommonRefinement.memFlatMap _ _ initiation _ hinitiation
    apply CommonRefinement.memFlatMap _ _ propagation _ hpropagation
    apply CommonRefinement.memFlatMap _ _ recurrence _ hrecurrence
    apply CommonRefinement.memFlatMap _ _ termination _ htermination
    apply CommonRefinement.memFlatMap _ _ observation _ hobservation
    exact Count.TraceDerivation.memMap _ extension _ hextension

theorem sourceDecisionBlock0000 (recurrence : Recurrence) (termination : Termination) (observation : Observation) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,recurrence,termination,observation,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,recurrence,termination,observation,extension⟩ := by
 cases recurrence <;> cases termination <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock0001 (recurrence : Recurrence) (termination : Termination) (observation : Observation) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,recurrence,termination,observation,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,recurrence,termination,observation,extension⟩ := by
 cases recurrence <;> cases termination <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock0010 (recurrence : Recurrence) (termination : Termination) (observation : Observation) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,recurrence,termination,observation,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,recurrence,termination,observation,extension⟩ := by
 cases recurrence <;> cases termination <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock0011 (recurrence : Recurrence) (termination : Termination) (observation : Observation) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,recurrence,termination,observation,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,recurrence,termination,observation,extension⟩ := by
 cases recurrence <;> cases termination <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock0100 (recurrence : Recurrence) (termination : Termination) (observation : Observation) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,recurrence,termination,observation,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,recurrence,termination,observation,extension⟩ := by
 cases recurrence <;> cases termination <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock0101 (recurrence : Recurrence) (termination : Termination) (observation : Observation) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,recurrence,termination,observation,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,recurrence,termination,observation,extension⟩ := by
 cases recurrence <;> cases termination <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock0110 (recurrence : Recurrence) (termination : Termination) (observation : Observation) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,recurrence,termination,observation,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,recurrence,termination,observation,extension⟩ := by
 cases recurrence <;> cases termination <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock0111 (recurrence : Recurrence) (termination : Termination) (observation : Observation) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,recurrence,termination,observation,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,recurrence,termination,observation,extension⟩ := by
 cases recurrence <;> cases termination <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock1000 (recurrence : Recurrence) (termination : Termination) (observation : Observation) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,recurrence,termination,observation,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,recurrence,termination,observation,extension⟩ := by
 cases recurrence <;> cases termination <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock1001 (recurrence : Recurrence) (termination : Termination) (observation : Observation) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,recurrence,termination,observation,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,recurrence,termination,observation,extension⟩ := by
 cases recurrence <;> cases termination <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock1010 (recurrence : Recurrence) (termination : Termination) (observation : Observation) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,recurrence,termination,observation,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,recurrence,termination,observation,extension⟩ := by
 cases recurrence <;> cases termination <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock1011 (recurrence : Recurrence) (termination : Termination) (observation : Observation) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,recurrence,termination,observation,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,recurrence,termination,observation,extension⟩ := by
 cases recurrence <;> cases termination <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock1100 (recurrence : Recurrence) (termination : Termination) (observation : Observation) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,recurrence,termination,observation,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,recurrence,termination,observation,extension⟩ := by
 cases recurrence <;> cases termination <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock1101 (recurrence : Recurrence) (termination : Termination) (observation : Observation) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,recurrence,termination,observation,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,recurrence,termination,observation,extension⟩ := by
 cases recurrence <;> cases termination <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock1110 (recurrence : Recurrence) (termination : Termination) (observation : Observation) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,recurrence,termination,observation,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,recurrence,termination,observation,extension⟩ := by
 cases recurrence <;> cases termination <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock1111 (recurrence : Recurrence) (termination : Termination) (observation : Observation) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,recurrence,termination,observation,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,recurrence,termination,observation,extension⟩ := by
 cases recurrence <;> cases termination <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk carrier support initiation propagation recurrence termination observation extension =>
  cases carrier <;> cases support <;> cases initiation <;> cases propagation
  · exact sourceDecisionBlock0000 recurrence termination observation extension
  · exact sourceDecisionBlock0001 recurrence termination observation extension
  · exact sourceDecisionBlock0010 recurrence termination observation extension
  · exact sourceDecisionBlock0011 recurrence termination observation extension
  · exact sourceDecisionBlock0100 recurrence termination observation extension
  · exact sourceDecisionBlock0101 recurrence termination observation extension
  · exact sourceDecisionBlock0110 recurrence termination observation extension
  · exact sourceDecisionBlock0111 recurrence termination observation extension
  · exact sourceDecisionBlock1000 recurrence termination observation extension
  · exact sourceDecisionBlock1001 recurrence termination observation extension
  · exact sourceDecisionBlock1010 recurrence termination observation extension
  · exact sourceDecisionBlock1011 recurrence termination observation extension
  · exact sourceDecisionBlock1100 recurrence termination observation extension
  · exact sourceDecisionBlock1101 recurrence termination observation extension
  · exact sourceDecisionBlock1110 recurrence termination observation extension
  · exact sourceDecisionBlock1111 recurrence termination observation extension

theorem carrierCriterion (value : Carrier) : SFT.Host.Text.equal (carrierName value) "complete-retained-network-carrier" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem supportCriterion (value : Support) : SFT.Host.Text.equal (supportName value) "two-exact-held-radical-supports" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem initiationCriterion (value : Initiation) : SFT.Host.Text.equal (initiationName value) "closed-pair-opens-to-two-retained-active-sites" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem propagationCriterion (value : Propagation) : SFT.Host.Text.equal (propagationName value) "one-active-support-and-one-bond-layer-relocate" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem recurrenceCriterion (value : Recurrence) : SFT.Host.Text.equal (recurrenceName value) "positive-finite-contiguous-propagation-family" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem terminationCriterion (value : Termination) : SFT.Host.Text.equal (terminationName value) "two-active-supports-close-to-EmptyOne" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem observationCriterion (value : Observation) : SFT.Host.Text.equal (observationName value) "value-free-initiation-propagation-termination-seal" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem extensionCriterion (value : Extension) : SFT.Host.Text.equal (extensionName value) "fresh-unchanged-carrier-successor-no-extra-rule" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [carrierCriterion, supportCriterion, initiationCriterion, propagationCriterion, recurrenceCriterion, terminationCriterion, observationCriterion, extensionCriterion]
  cases c with
  | mk carrier support initiation propagation recurrence termination observation extension =>
    cases carrier <;> cases support <;> cases initiation <;> cases propagation <;> cases recurrence <;> cases termination <;> cases observation <;> cases extension
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.carrier = .admitted ∧ c.support = .admitted ∧ c.initiation = .admitted ∧ c.propagation = .admitted ∧ c.recurrence = .admitted ∧ c.termination = .admitted ∧ c.observation = .admitted ∧ c.extension = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk carrier support initiation propagation recurrence termination observation extension =>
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

theorem cycle_rejected_rejected (c : Candidate) (h : c.support = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.support eq
    rw [h] at field
    cases field

theorem supports_rejected_rejected (c : Candidate) (h : c.initiation = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.initiation eq
    rw [h] at field
    cases field

theorem transition_rejected_rejected (c : Candidate) (h : c.propagation = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.propagation eq
    rw [h] at field
    cases field

theorem phase_rejected_rejected (c : Candidate) (h : c.recurrence = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.recurrence eq
    rw [h] at field
    cases field

theorem stereochemistry_rejected_rejected (c : Candidate) (h : c.termination = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.termination eq
    rw [h] at field
    cases field

theorem observation_rejected_rejected (c : Candidate) (h : c.observation = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.observation eq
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

end SFT.Chemistry.RadicalNetworkGrammar
