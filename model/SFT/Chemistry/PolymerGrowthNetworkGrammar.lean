import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.PolymerGrowthNetworkGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive States where
  | rejected | admitted

def statesName : States → String
  | .rejected => "conversion-scalar-only"
  | .admitted => "complete-held-chain-and-active-end-states"

inductive Initiation where
  | rejected | admitted

def initiationName : Initiation → String
  | .rejected => "implicit-chain-start"
  | .admitted => "explicit-active-end-creation-transition"

inductive Propagation where
  | rejected | admitted

def propagationName : Propagation → String
  | .rejected => "continuous-growth-rate"
  | .admitted => "one-monomer-append-transition"

inductive Transfer where
  | rejected | admitted

def transferName : Transfer → String
  | .rejected => "transfer-path-erased"
  | .admitted => "active-end-transfer-transition-retained"

inductive Termination where
  | rejected | admitted

def terminationName : Termination → String
  | .rejected => "silent-process-stop"
  | .admitted => "explicit-terminal-chain-transition"

inductive Paths where
  | rejected | admitted

def pathsName : Paths → String
  | .rejected => "major-path-only"
  | .admitted => "all-simple-registered-network-paths"

inductive Custody where
  | rejected | admitted

def custodyName : Custody → String
  | .rejected => "unbalanced-monomer-loss"
  | .admitted => "complete-carrier-and-active-end-custody"

inductive Certificate where
  | rejected | admitted

def certificateName : Certificate → String
  | .rejected => "conversion-only-output"
  | .admitted => "states-transitions-paths-resources-and-terminal-trace"

set_option genInjectivity false in
structure Candidate where
  states : States
  initiation : Initiation
  propagation : Propagation
  transfer : Transfer
  termination : Termination
  paths : Paths
  custody : Custody
  certificate : Certificate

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


def sourceFields (c : Candidate) : List String := [statesName c.states, initiationName c.initiation, propagationName c.propagation, transferName c.transfer, terminationName c.termination, pathsName c.paths, custodyName c.custody, certificateName c.certificate]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "states=" (statesName c.states), SFT.Host.Text.append "initiation=" (initiationName c.initiation), SFT.Host.Text.append "propagation=" (propagationName c.propagation), SFT.Host.Text.append "transfer=" (transferName c.transfer), SFT.Host.Text.append "termination=" (terminationName c.termination), SFT.Host.Text.append "paths=" (pathsName c.paths), SFT.Host.Text.append "custody=" (custodyName c.custody), SFT.Host.Text.append "certificate=" (certificateName c.certificate)]
def survivorId : String := "complete-held-chain-and-active-end-states__explicit-active-end-creation-transition__one-monomer-append-transition__active-end-transfer-transition-retained__explicit-terminal-chain-transition__all-simple-registered-network-paths__complete-carrier-and-active-end-custody__states-transitions-paths-resources-and-terminal-trace"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (statesName c.states) "complete-held-chain-and-active-end-states" &&
  SFT.Host.Text.equal (initiationName c.initiation) "explicit-active-end-creation-transition" &&
  SFT.Host.Text.equal (propagationName c.propagation) "one-monomer-append-transition" &&
  SFT.Host.Text.equal (transferName c.transfer) "active-end-transfer-transition-retained" &&
  SFT.Host.Text.equal (terminationName c.termination) "explicit-terminal-chain-transition" &&
  SFT.Host.Text.equal (pathsName c.paths) "all-simple-registered-network-paths" &&
  SFT.Host.Text.equal (custodyName c.custody) "complete-carrier-and-active-end-custody" &&
  SFT.Host.Text.equal (certificateName c.certificate) "states-transitions-paths-resources-and-terminal-trace"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (statesName c.states) "complete-held-chain-and-active-end-states") then "conversion-scalar-only closes a distinction required by states." else
  if !(SFT.Host.Text.equal (initiationName c.initiation) "explicit-active-end-creation-transition") then "implicit-chain-start closes a distinction required by initiation." else
  if !(SFT.Host.Text.equal (propagationName c.propagation) "one-monomer-append-transition") then "continuous-growth-rate closes a distinction required by propagation." else
  if !(SFT.Host.Text.equal (transferName c.transfer) "active-end-transfer-transition-retained") then "transfer-path-erased closes a distinction required by transfer." else
  if !(SFT.Host.Text.equal (terminationName c.termination) "explicit-terminal-chain-transition") then "silent-process-stop closes a distinction required by termination." else
  if !(SFT.Host.Text.equal (pathsName c.paths) "all-simple-registered-network-paths") then "major-path-only closes a distinction required by paths." else
  if !(SFT.Host.Text.equal (custodyName c.custody) "complete-carrier-and-active-end-custody") then "unbalanced-monomer-loss closes a distinction required by custody." else
  if !(SFT.Host.Text.equal (certificateName c.certificate) "states-transitions-paths-resources-and-terminal-trace") then "conversion-only-output closes a distinction required by certificate." else
  "complete-held-chain-and-active-end-states__explicit-active-end-creation-transition__one-monomer-append-transition__active-end-transfer-transition-retained__explicit-terminal-chain-transition__all-simple-registered-network-paths__complete-carrier-and-active-end-custody__states-transitions-paths-resources-and-terminal-trace"

def generationRule : String := "Generate the literal product of the eight frozen POLY-005 decisions."
def grammarBoundary : String := "The eight POLY-005 dimensions exhaust the registered carrier, operation, boundary and certificate distinctions."

def candidates : List Candidate :=
  ([States.rejected,States.admitted]).flatMap fun states =>
  ([Initiation.rejected,Initiation.admitted]).flatMap fun initiation =>
  ([Propagation.rejected,Propagation.admitted]).flatMap fun propagation =>
  ([Transfer.rejected,Transfer.admitted]).flatMap fun transfer =>
  ([Termination.rejected,Termination.admitted]).flatMap fun termination =>
  ([Paths.rejected,Paths.admitted]).flatMap fun paths =>
  ([Custody.rejected,Custody.admitted]).flatMap fun custody =>
  ([Certificate.rejected,Certificate.admitted]).map fun certificate =>
  ⟨states,initiation,propagation,transfer,termination,paths,custody,certificate⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk states initiation propagation transfer termination paths custody certificate =>
    have hstates : states ∈ [States.rejected,States.admitted] := by
      cases states <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hinitiation : initiation ∈ [Initiation.rejected,Initiation.admitted] := by
      cases initiation <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hpropagation : propagation ∈ [Propagation.rejected,Propagation.admitted] := by
      cases propagation <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have htransfer : transfer ∈ [Transfer.rejected,Transfer.admitted] := by
      cases transfer <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have htermination : termination ∈ [Termination.rejected,Termination.admitted] := by
      cases termination <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hpaths : paths ∈ [Paths.rejected,Paths.admitted] := by
      cases paths <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcustody : custody ∈ [Custody.rejected,Custody.admitted] := by
      cases custody <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcertificate : certificate ∈ [Certificate.rejected,Certificate.admitted] := by
      cases certificate <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ states _ hstates
    apply CommonRefinement.memFlatMap _ _ initiation _ hinitiation
    apply CommonRefinement.memFlatMap _ _ propagation _ hpropagation
    apply CommonRefinement.memFlatMap _ _ transfer _ htransfer
    apply CommonRefinement.memFlatMap _ _ termination _ htermination
    apply CommonRefinement.memFlatMap _ _ paths _ hpaths
    apply CommonRefinement.memFlatMap _ _ custody _ hcustody
    exact Count.TraceDerivation.memMap _ certificate _ hcertificate

theorem sourceDecisionBlock0000 (termination : Termination) (paths : Paths) (custody : Custody) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,termination,paths,custody,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,termination,paths,custody,certificate⟩ := by
 cases termination <;> cases paths <;> cases custody <;> cases certificate <;> rfl

theorem sourceDecisionBlock0001 (termination : Termination) (paths : Paths) (custody : Custody) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,termination,paths,custody,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,termination,paths,custody,certificate⟩ := by
 cases termination <;> cases paths <;> cases custody <;> cases certificate <;> rfl

theorem sourceDecisionBlock0010 (termination : Termination) (paths : Paths) (custody : Custody) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,termination,paths,custody,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,termination,paths,custody,certificate⟩ := by
 cases termination <;> cases paths <;> cases custody <;> cases certificate <;> rfl

theorem sourceDecisionBlock0011 (termination : Termination) (paths : Paths) (custody : Custody) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,termination,paths,custody,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,termination,paths,custody,certificate⟩ := by
 cases termination <;> cases paths <;> cases custody <;> cases certificate <;> rfl

theorem sourceDecisionBlock0100 (termination : Termination) (paths : Paths) (custody : Custody) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,termination,paths,custody,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,termination,paths,custody,certificate⟩ := by
 cases termination <;> cases paths <;> cases custody <;> cases certificate <;> rfl

theorem sourceDecisionBlock0101 (termination : Termination) (paths : Paths) (custody : Custody) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,termination,paths,custody,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,termination,paths,custody,certificate⟩ := by
 cases termination <;> cases paths <;> cases custody <;> cases certificate <;> rfl

theorem sourceDecisionBlock0110 (termination : Termination) (paths : Paths) (custody : Custody) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,termination,paths,custody,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,termination,paths,custody,certificate⟩ := by
 cases termination <;> cases paths <;> cases custody <;> cases certificate <;> rfl

theorem sourceDecisionBlock0111 (termination : Termination) (paths : Paths) (custody : Custody) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,termination,paths,custody,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,termination,paths,custody,certificate⟩ := by
 cases termination <;> cases paths <;> cases custody <;> cases certificate <;> rfl

theorem sourceDecisionBlock1000 (termination : Termination) (paths : Paths) (custody : Custody) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,termination,paths,custody,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,termination,paths,custody,certificate⟩ := by
 cases termination <;> cases paths <;> cases custody <;> cases certificate <;> rfl

theorem sourceDecisionBlock1001 (termination : Termination) (paths : Paths) (custody : Custody) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,termination,paths,custody,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,termination,paths,custody,certificate⟩ := by
 cases termination <;> cases paths <;> cases custody <;> cases certificate <;> rfl

theorem sourceDecisionBlock1010 (termination : Termination) (paths : Paths) (custody : Custody) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,termination,paths,custody,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,termination,paths,custody,certificate⟩ := by
 cases termination <;> cases paths <;> cases custody <;> cases certificate <;> rfl

theorem sourceDecisionBlock1011 (termination : Termination) (paths : Paths) (custody : Custody) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,termination,paths,custody,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,termination,paths,custody,certificate⟩ := by
 cases termination <;> cases paths <;> cases custody <;> cases certificate <;> rfl

theorem sourceDecisionBlock1100 (termination : Termination) (paths : Paths) (custody : Custody) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,termination,paths,custody,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,termination,paths,custody,certificate⟩ := by
 cases termination <;> cases paths <;> cases custody <;> cases certificate <;> rfl

theorem sourceDecisionBlock1101 (termination : Termination) (paths : Paths) (custody : Custody) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,termination,paths,custody,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,termination,paths,custody,certificate⟩ := by
 cases termination <;> cases paths <;> cases custody <;> cases certificate <;> rfl

theorem sourceDecisionBlock1110 (termination : Termination) (paths : Paths) (custody : Custody) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,termination,paths,custody,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,termination,paths,custody,certificate⟩ := by
 cases termination <;> cases paths <;> cases custody <;> cases certificate <;> rfl

theorem sourceDecisionBlock1111 (termination : Termination) (paths : Paths) (custody : Custody) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,termination,paths,custody,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,termination,paths,custody,certificate⟩ := by
 cases termination <;> cases paths <;> cases custody <;> cases certificate <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk states initiation propagation transfer termination paths custody certificate =>
  cases states <;> cases initiation <;> cases propagation <;> cases transfer
  · exact sourceDecisionBlock0000 termination paths custody certificate
  · exact sourceDecisionBlock0001 termination paths custody certificate
  · exact sourceDecisionBlock0010 termination paths custody certificate
  · exact sourceDecisionBlock0011 termination paths custody certificate
  · exact sourceDecisionBlock0100 termination paths custody certificate
  · exact sourceDecisionBlock0101 termination paths custody certificate
  · exact sourceDecisionBlock0110 termination paths custody certificate
  · exact sourceDecisionBlock0111 termination paths custody certificate
  · exact sourceDecisionBlock1000 termination paths custody certificate
  · exact sourceDecisionBlock1001 termination paths custody certificate
  · exact sourceDecisionBlock1010 termination paths custody certificate
  · exact sourceDecisionBlock1011 termination paths custody certificate
  · exact sourceDecisionBlock1100 termination paths custody certificate
  · exact sourceDecisionBlock1101 termination paths custody certificate
  · exact sourceDecisionBlock1110 termination paths custody certificate
  · exact sourceDecisionBlock1111 termination paths custody certificate

theorem statesCriterion (value : States) : SFT.Host.Text.equal (statesName value) "complete-held-chain-and-active-end-states" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem initiationCriterion (value : Initiation) : SFT.Host.Text.equal (initiationName value) "explicit-active-end-creation-transition" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem propagationCriterion (value : Propagation) : SFT.Host.Text.equal (propagationName value) "one-monomer-append-transition" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem transferCriterion (value : Transfer) : SFT.Host.Text.equal (transferName value) "active-end-transfer-transition-retained" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem terminationCriterion (value : Termination) : SFT.Host.Text.equal (terminationName value) "explicit-terminal-chain-transition" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem pathsCriterion (value : Paths) : SFT.Host.Text.equal (pathsName value) "all-simple-registered-network-paths" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem custodyCriterion (value : Custody) : SFT.Host.Text.equal (custodyName value) "complete-carrier-and-active-end-custody" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem certificateCriterion (value : Certificate) : SFT.Host.Text.equal (certificateName value) "states-transitions-paths-resources-and-terminal-trace" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [statesCriterion, initiationCriterion, propagationCriterion, transferCriterion, terminationCriterion, pathsCriterion, custodyCriterion, certificateCriterion]
  cases c with
  | mk states initiation propagation transfer termination paths custody certificate =>
    cases states <;> cases initiation <;> cases propagation <;> cases transfer <;> cases termination <;> cases paths <;> cases custody <;> cases certificate
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.states = .admitted ∧ c.initiation = .admitted ∧ c.propagation = .admitted ∧ c.transfer = .admitted ∧ c.termination = .admitted ∧ c.paths = .admitted ∧ c.custody = .admitted ∧ c.certificate = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk states initiation propagation transfer termination paths custody certificate =>
      obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩ := h
      cases h0; cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7
      rfl

theorem states_rejected_rejected (c : Candidate) (h : c.states = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.states eq
    rw [h] at field
    cases field

theorem initiation_rejected_rejected (c : Candidate) (h : c.initiation = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.initiation eq
    rw [h] at field
    cases field

theorem propagation_rejected_rejected (c : Candidate) (h : c.propagation = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.propagation eq
    rw [h] at field
    cases field

theorem transfer_rejected_rejected (c : Candidate) (h : c.transfer = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.transfer eq
    rw [h] at field
    cases field

theorem termination_rejected_rejected (c : Candidate) (h : c.termination = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.termination eq
    rw [h] at field
    cases field

theorem paths_rejected_rejected (c : Candidate) (h : c.paths = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.paths eq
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

theorem certificate_rejected_rejected (c : Candidate) (h : c.certificate = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.certificate eq
    rw [h] at field
    cases field

end SFT.Chemistry.PolymerGrowthNetworkGrammar
