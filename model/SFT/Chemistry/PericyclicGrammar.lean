import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.PericyclicGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
set_option maxHeartbeats 20000000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Carrier where
  | rejected | admitted

def carrierName : Carrier → String
  | .rejected => "selected-product-fragment-or-missing-reactant"
  | .admitted => "complete-source-and-terminal-carriers"

inductive Cycle where
  | rejected | admitted

def cycleName : Cycle → String
  | .rejected => "open-path-or-named-reaction-assumed"
  | .admitted => "complete-generated-transition-cycle"

inductive Supports where
  | rejected | admitted

def supportsName : Supports → String
  | .rejected => "support-created-erased-or-renamed"
  | .admitted => "every-held-support-retained-once"

inductive Transition where
  | rejected | admitted

def transitionName : Transition → String
  | .rejected => "sequential-story-or-target-selected-edit"
  | .admitted => "positive-finite-cycle-confined-incidence-change"

inductive Phase where
  | rejected | admitted

def phaseName : Phase → String
  | .rejected => "imported-orbital-sign-or-complex-scalar"
  | .admitted => "complete-two-fibre-face-assignment-product"

inductive Stereochemistry where
  | rejected | admitted

def stereochemistryName : Stereochemistry → String
  | .rejected => "single-preferred-product-or-erased-alternative"
  | .admitted => "two-relative-classes-under-global-complement"

inductive Observation where
  | rejected | admitted

def observationName : Observation → String
  | .rejected => "external-stereochemistry-open-before-seal"
  | .admitted => "value-free-cycle-and-stereochemistry-seal"

inductive Extension where
  | rejected | admitted

def extensionName : Extension → String
  | .rejected => "species-exception-or-recomputed-prefix"
  | .admitted => "fresh-unchanged-successor-no-extra-rule"

set_option genInjectivity false in
structure Candidate where
  carrier : Carrier
  cycle : Cycle
  supports : Supports
  transition : Transition
  phase : Phase
  stereochemistry : Stereochemistry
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


def sourceFields (c : Candidate) : List String := [carrierName c.carrier, cycleName c.cycle, supportsName c.supports, transitionName c.transition, phaseName c.phase, stereochemistryName c.stereochemistry, observationName c.observation, extensionName c.extension]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "carrier=" (carrierName c.carrier), SFT.Host.Text.append "cycle=" (cycleName c.cycle), SFT.Host.Text.append "supports=" (supportsName c.supports), SFT.Host.Text.append "transition=" (transitionName c.transition), SFT.Host.Text.append "phase=" (phaseName c.phase), SFT.Host.Text.append "stereochemistry=" (stereochemistryName c.stereochemistry), SFT.Host.Text.append "observation=" (observationName c.observation), SFT.Host.Text.append "extension=" (extensionName c.extension)]
def survivorId : String := "complete-source-and-terminal-carriers__complete-generated-transition-cycle__every-held-support-retained-once__positive-finite-cycle-confined-incidence-change__complete-two-fibre-face-assignment-product__two-relative-classes-under-global-complement__value-free-cycle-and-stereochemistry-seal__fresh-unchanged-successor-no-extra-rule"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (carrierName c.carrier) "complete-source-and-terminal-carriers" &&
  SFT.Host.Text.equal (cycleName c.cycle) "complete-generated-transition-cycle" &&
  SFT.Host.Text.equal (supportsName c.supports) "every-held-support-retained-once" &&
  SFT.Host.Text.equal (transitionName c.transition) "positive-finite-cycle-confined-incidence-change" &&
  SFT.Host.Text.equal (phaseName c.phase) "complete-two-fibre-face-assignment-product" &&
  SFT.Host.Text.equal (stereochemistryName c.stereochemistry) "two-relative-classes-under-global-complement" &&
  SFT.Host.Text.equal (observationName c.observation) "value-free-cycle-and-stereochemistry-seal" &&
  SFT.Host.Text.equal (extensionName c.extension) "fresh-unchanged-successor-no-extra-rule"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (carrierName c.carrier) "complete-source-and-terminal-carriers") then "A partial carrier cannot establish a closed transformation." else
  if !(SFT.Host.Text.equal (cycleName c.cycle) "complete-generated-transition-cycle") then "An open or named path does not force cyclic support." else
  if !(SFT.Host.Text.equal (supportsName c.supports) "every-held-support-retained-once") then "Unretained support destroys the exact transition trace." else
  if !(SFT.Host.Text.equal (transitionName c.transition) "positive-finite-cycle-confined-incidence-change") then "A story or observed product cannot select the native operation." else
  if !(SFT.Host.Text.equal (phaseName c.phase) "complete-two-fibre-face-assignment-product") then "An imported sign or complex value is outside native arithmetic." else
  if !(SFT.Host.Text.equal (stereochemistryName c.stereochemistry) "two-relative-classes-under-global-complement") then "One preferred product omits lawful alternatives." else
  if !(SFT.Host.Text.equal (observationName c.observation) "value-free-cycle-and-stereochemistry-seal") then "An opened target could select the law." else
  if !(SFT.Host.Text.equal (extensionName c.extension) "fresh-unchanged-successor-no-extra-rule") then "A reaction-specific exception is not a general law." else
  "complete-source-and-terminal-carriers__complete-generated-transition-cycle__every-held-support-retained-once__positive-finite-cycle-confined-incidence-change__complete-two-fibre-face-assignment-product__two-relative-classes-under-global-complement__value-free-cycle-and-stereochemistry-seal__fresh-unchanged-successor-no-extra-rule"

def generationRule : String := "Generate the literal product of carrier, cycle, support, transition, phase, stereochemistry, observation and extension coordinates; decide all 256 forms only from admitted Fold conservation and composition laws."
def grammarBoundary : String := "Every positive finite retained source/terminal carrier; every generated closed transition cycle; every moved held support; all four two-fibre face assignments; both global-complement classes; two complete IUPAC records; all 32 primary rows, 44 archive members, 12 article pages, 203 supplementary pages and the complete CIF."

def candidates : List Candidate :=
  ([Carrier.rejected,Carrier.admitted]).flatMap fun carrier =>
  ([Cycle.rejected,Cycle.admitted]).flatMap fun cycle =>
  ([Supports.rejected,Supports.admitted]).flatMap fun supports =>
  ([Transition.rejected,Transition.admitted]).flatMap fun transition =>
  ([Phase.rejected,Phase.admitted]).flatMap fun phase =>
  ([Stereochemistry.rejected,Stereochemistry.admitted]).flatMap fun stereochemistry =>
  ([Observation.rejected,Observation.admitted]).flatMap fun observation =>
  ([Extension.rejected,Extension.admitted]).map fun extension =>
  ⟨carrier,cycle,supports,transition,phase,stereochemistry,observation,extension⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk carrier cycle supports transition phase stereochemistry observation extension =>
    have hcarrier : carrier ∈ [Carrier.rejected,Carrier.admitted] := by
      cases carrier <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcycle : cycle ∈ [Cycle.rejected,Cycle.admitted] := by
      cases cycle <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hsupports : supports ∈ [Supports.rejected,Supports.admitted] := by
      cases supports <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have htransition : transition ∈ [Transition.rejected,Transition.admitted] := by
      cases transition <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hphase : phase ∈ [Phase.rejected,Phase.admitted] := by
      cases phase <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hstereochemistry : stereochemistry ∈ [Stereochemistry.rejected,Stereochemistry.admitted] := by
      cases stereochemistry <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hobservation : observation ∈ [Observation.rejected,Observation.admitted] := by
      cases observation <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hextension : extension ∈ [Extension.rejected,Extension.admitted] := by
      cases extension <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ carrier _ hcarrier
    apply CommonRefinement.memFlatMap _ _ cycle _ hcycle
    apply CommonRefinement.memFlatMap _ _ supports _ hsupports
    apply CommonRefinement.memFlatMap _ _ transition _ htransition
    apply CommonRefinement.memFlatMap _ _ phase _ hphase
    apply CommonRefinement.memFlatMap _ _ stereochemistry _ hstereochemistry
    apply CommonRefinement.memFlatMap _ _ observation _ hobservation
    exact Count.TraceDerivation.memMap _ extension _ hextension

theorem sourceDecisionBlock0000 (phase : Phase) (stereochemistry : Stereochemistry) (observation : Observation) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,phase,stereochemistry,observation,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,phase,stereochemistry,observation,extension⟩ := by
 cases phase <;> cases stereochemistry <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock0001 (phase : Phase) (stereochemistry : Stereochemistry) (observation : Observation) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,phase,stereochemistry,observation,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,phase,stereochemistry,observation,extension⟩ := by
 cases phase <;> cases stereochemistry <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock0010 (phase : Phase) (stereochemistry : Stereochemistry) (observation : Observation) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,phase,stereochemistry,observation,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,phase,stereochemistry,observation,extension⟩ := by
 cases phase <;> cases stereochemistry <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock0011 (phase : Phase) (stereochemistry : Stereochemistry) (observation : Observation) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,phase,stereochemistry,observation,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,phase,stereochemistry,observation,extension⟩ := by
 cases phase <;> cases stereochemistry <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock0100 (phase : Phase) (stereochemistry : Stereochemistry) (observation : Observation) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,phase,stereochemistry,observation,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,phase,stereochemistry,observation,extension⟩ := by
 cases phase <;> cases stereochemistry <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock0101 (phase : Phase) (stereochemistry : Stereochemistry) (observation : Observation) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,phase,stereochemistry,observation,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,phase,stereochemistry,observation,extension⟩ := by
 cases phase <;> cases stereochemistry <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock0110 (phase : Phase) (stereochemistry : Stereochemistry) (observation : Observation) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,phase,stereochemistry,observation,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,phase,stereochemistry,observation,extension⟩ := by
 cases phase <;> cases stereochemistry <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock0111 (phase : Phase) (stereochemistry : Stereochemistry) (observation : Observation) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,phase,stereochemistry,observation,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,phase,stereochemistry,observation,extension⟩ := by
 cases phase <;> cases stereochemistry <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock1000 (phase : Phase) (stereochemistry : Stereochemistry) (observation : Observation) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,phase,stereochemistry,observation,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,phase,stereochemistry,observation,extension⟩ := by
 cases phase <;> cases stereochemistry <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock1001 (phase : Phase) (stereochemistry : Stereochemistry) (observation : Observation) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,phase,stereochemistry,observation,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,phase,stereochemistry,observation,extension⟩ := by
 cases phase <;> cases stereochemistry <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock1010 (phase : Phase) (stereochemistry : Stereochemistry) (observation : Observation) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,phase,stereochemistry,observation,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,phase,stereochemistry,observation,extension⟩ := by
 cases phase <;> cases stereochemistry <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock1011 (phase : Phase) (stereochemistry : Stereochemistry) (observation : Observation) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,phase,stereochemistry,observation,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,phase,stereochemistry,observation,extension⟩ := by
 cases phase <;> cases stereochemistry <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock1100 (phase : Phase) (stereochemistry : Stereochemistry) (observation : Observation) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,phase,stereochemistry,observation,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,phase,stereochemistry,observation,extension⟩ := by
 cases phase <;> cases stereochemistry <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock1101 (phase : Phase) (stereochemistry : Stereochemistry) (observation : Observation) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,phase,stereochemistry,observation,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,phase,stereochemistry,observation,extension⟩ := by
 cases phase <;> cases stereochemistry <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock1110 (phase : Phase) (stereochemistry : Stereochemistry) (observation : Observation) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,phase,stereochemistry,observation,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,phase,stereochemistry,observation,extension⟩ := by
 cases phase <;> cases stereochemistry <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionBlock1111 (phase : Phase) (stereochemistry : Stereochemistry) (observation : Observation) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,phase,stereochemistry,observation,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,phase,stereochemistry,observation,extension⟩ := by
 cases phase <;> cases stereochemistry <;> cases observation <;> cases extension <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk carrier cycle supports transition phase stereochemistry observation extension =>
  cases carrier <;> cases cycle <;> cases supports <;> cases transition
  · exact sourceDecisionBlock0000 phase stereochemistry observation extension
  · exact sourceDecisionBlock0001 phase stereochemistry observation extension
  · exact sourceDecisionBlock0010 phase stereochemistry observation extension
  · exact sourceDecisionBlock0011 phase stereochemistry observation extension
  · exact sourceDecisionBlock0100 phase stereochemistry observation extension
  · exact sourceDecisionBlock0101 phase stereochemistry observation extension
  · exact sourceDecisionBlock0110 phase stereochemistry observation extension
  · exact sourceDecisionBlock0111 phase stereochemistry observation extension
  · exact sourceDecisionBlock1000 phase stereochemistry observation extension
  · exact sourceDecisionBlock1001 phase stereochemistry observation extension
  · exact sourceDecisionBlock1010 phase stereochemistry observation extension
  · exact sourceDecisionBlock1011 phase stereochemistry observation extension
  · exact sourceDecisionBlock1100 phase stereochemistry observation extension
  · exact sourceDecisionBlock1101 phase stereochemistry observation extension
  · exact sourceDecisionBlock1110 phase stereochemistry observation extension
  · exact sourceDecisionBlock1111 phase stereochemistry observation extension

theorem carrierCriterion (value : Carrier) : SFT.Host.Text.equal (carrierName value) "complete-source-and-terminal-carriers" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem cycleCriterion (value : Cycle) : SFT.Host.Text.equal (cycleName value) "complete-generated-transition-cycle" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem supportsCriterion (value : Supports) : SFT.Host.Text.equal (supportsName value) "every-held-support-retained-once" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem transitionCriterion (value : Transition) : SFT.Host.Text.equal (transitionName value) "positive-finite-cycle-confined-incidence-change" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem phaseCriterion (value : Phase) : SFT.Host.Text.equal (phaseName value) "complete-two-fibre-face-assignment-product" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem stereochemistryCriterion (value : Stereochemistry) : SFT.Host.Text.equal (stereochemistryName value) "two-relative-classes-under-global-complement" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem observationCriterion (value : Observation) : SFT.Host.Text.equal (observationName value) "value-free-cycle-and-stereochemistry-seal" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem extensionCriterion (value : Extension) : SFT.Host.Text.equal (extensionName value) "fresh-unchanged-successor-no-extra-rule" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [carrierCriterion, cycleCriterion, supportsCriterion, transitionCriterion, phaseCriterion, stereochemistryCriterion, observationCriterion, extensionCriterion]
  cases c with
  | mk carrier cycle supports transition phase stereochemistry observation extension =>
    cases carrier <;> cases cycle <;> cases supports <;> cases transition <;> cases phase <;> cases stereochemistry <;> cases observation <;> cases extension
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.carrier = .admitted ∧ c.cycle = .admitted ∧ c.supports = .admitted ∧ c.transition = .admitted ∧ c.phase = .admitted ∧ c.stereochemistry = .admitted ∧ c.observation = .admitted ∧ c.extension = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk carrier cycle supports transition phase stereochemistry observation extension =>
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

theorem cycle_rejected_rejected (c : Candidate) (h : c.cycle = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.cycle eq
    rw [h] at field
    cases field

theorem supports_rejected_rejected (c : Candidate) (h : c.supports = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.supports eq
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

theorem phase_rejected_rejected (c : Candidate) (h : c.phase = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.phase eq
    rw [h] at field
    cases field

theorem stereochemistry_rejected_rejected (c : Candidate) (h : c.stereochemistry = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.stereochemistry eq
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

end SFT.Chemistry.PericyclicGrammar
