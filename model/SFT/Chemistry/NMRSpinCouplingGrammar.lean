import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.NMRSpinCouplingGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Pair where
  | rejected | admitted

def pairName : Pair → String
  | .rejected => "single-peak-coupling-label"
  | .admitted => "held-two-nucleus-site-pair"

inductive Spin where
  | rejected | admitted

def spinName : Spin → String
  | .rejected => "unsigned-magnitude-only"
  | .admitted => "held-preserving-alternating-or-unresolved-spin-relation"

inductive Path where
  | rejected | admitted

def pathName : Path → String
  | .rejected => "coupling-without-bonding-path"
  | .admitted => "positive-counted-bonding-path"

inductive Environment where
  | rejected | admitted

def environmentName : Environment → String
  | .rejected => "unconditioned-universal-coupling"
  | .admitted => "held-molecule-and-condition"

inductive Magnitude where
  | rejected | admitted

def magnitudeName : Magnitude → String
  | .rejected => "floating-or-fitted-coupling"
  | .admitted => "exact-positive-magnitude-or-EmptyOne"

inductive Symmetry where
  | rejected | admitted

def symmetryName : Symmetry → String
  | .rejected => "ordered-pair-changes-value"
  | .admitted => "site-swap-invariant-pair-relation"

inductive Custody where
  | rejected | admitted

def custodyName : Custody → String
  | .rejected => "selected-couplings-only"
  | .admitted => "complete-value-error-bound-and-absence-custody"

inductive Extension where
  | rejected | admitted

def extensionName : Extension → String
  | .rejected => "refitted-added-couplings"
  | .admitted => "successor-retains-and-appends-complete-pairs"

set_option genInjectivity false in
structure Candidate where
  pair : Pair
  spin : Spin
  path : Path
  environment : Environment
  magnitude : Magnitude
  symmetry : Symmetry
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


def sourceFields (c : Candidate) : List String := [pairName c.pair, spinName c.spin, pathName c.path, environmentName c.environment, magnitudeName c.magnitude, symmetryName c.symmetry, custodyName c.custody, extensionName c.extension]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "pair=" (pairName c.pair), SFT.Host.Text.append "spin=" (spinName c.spin), SFT.Host.Text.append "path=" (pathName c.path), SFT.Host.Text.append "environment=" (environmentName c.environment), SFT.Host.Text.append "magnitude=" (magnitudeName c.magnitude), SFT.Host.Text.append "symmetry=" (symmetryName c.symmetry), SFT.Host.Text.append "custody=" (custodyName c.custody), SFT.Host.Text.append "extension=" (extensionName c.extension)]
def survivorId : String := "held-two-nucleus-site-pair__held-preserving-alternating-or-unresolved-spin-relation__positive-counted-bonding-path__held-molecule-and-condition__exact-positive-magnitude-or-EmptyOne__site-swap-invariant-pair-relation__complete-value-error-bound-and-absence-custody__successor-retains-and-appends-complete-pairs"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (pairName c.pair) "held-two-nucleus-site-pair" &&
  SFT.Host.Text.equal (spinName c.spin) "held-preserving-alternating-or-unresolved-spin-relation" &&
  SFT.Host.Text.equal (pathName c.path) "positive-counted-bonding-path" &&
  SFT.Host.Text.equal (environmentName c.environment) "held-molecule-and-condition" &&
  SFT.Host.Text.equal (magnitudeName c.magnitude) "exact-positive-magnitude-or-EmptyOne" &&
  SFT.Host.Text.equal (symmetryName c.symmetry) "site-swap-invariant-pair-relation" &&
  SFT.Host.Text.equal (custodyName c.custody) "complete-value-error-bound-and-absence-custody" &&
  SFT.Host.Text.equal (extensionName c.extension) "successor-retains-and-appends-complete-pairs"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (pairName c.pair) "held-two-nucleus-site-pair") then "Coupling is a relation between two retained sites." else
  if !(SFT.Host.Text.equal (spinName c.spin) "held-preserving-alternating-or-unresolved-spin-relation") then "Magnitude alone loses the held spin hand." else
  if !(SFT.Host.Text.equal (pathName c.path) "positive-counted-bonding-path") then "A detached value cannot establish molecular connectivity." else
  if !(SFT.Host.Text.equal (environmentName c.environment) "held-molecule-and-condition") then "The reported value is condition-bound." else
  if !(SFT.Host.Text.equal (magnitudeName c.magnitude) "exact-positive-magnitude-or-EmptyOne") then "A float or fitted equation cannot force the relation." else
  if !(SFT.Host.Text.equal (symmetryName c.symmetry) "site-swap-invariant-pair-relation") then "Relabelling the pair cannot alter a scalar coupling." else
  if !(SFT.Host.Text.equal (custodyName c.custody) "complete-value-error-bound-and-absence-custody") then "Selection hides limits and adverse rows." else
  if !(SFT.Host.Text.equal (extensionName c.extension) "successor-retains-and-appends-complete-pairs") then "Refitting can change earlier records." else
  "held-two-nucleus-site-pair__held-preserving-alternating-or-unresolved-spin-relation__positive-counted-bonding-path__held-molecule-and-condition__exact-positive-magnitude-or-EmptyOne__site-swap-invariant-pair-relation__complete-value-error-bound-and-absence-custody__successor-retains-and-appends-complete-pairs"

def generationRule : String := "Generate the literal product of eight registered NMR-custody decisions."
def grammarBoundary : String := "Eight dimensions exhaust pair, spin relation, counted path, condition, exact magnitude, symmetry, custody and extension."

def candidates : List Candidate :=
  ([Pair.rejected,Pair.admitted]).flatMap fun pair =>
  ([Spin.rejected,Spin.admitted]).flatMap fun spin =>
  ([Path.rejected,Path.admitted]).flatMap fun path =>
  ([Environment.rejected,Environment.admitted]).flatMap fun environment =>
  ([Magnitude.rejected,Magnitude.admitted]).flatMap fun magnitude =>
  ([Symmetry.rejected,Symmetry.admitted]).flatMap fun symmetry =>
  ([Custody.rejected,Custody.admitted]).flatMap fun custody =>
  ([Extension.rejected,Extension.admitted]).map fun extension =>
  ⟨pair,spin,path,environment,magnitude,symmetry,custody,extension⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk pair spin path environment magnitude symmetry custody extension =>
    have hpair : pair ∈ [Pair.rejected,Pair.admitted] := by
      cases pair <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hspin : spin ∈ [Spin.rejected,Spin.admitted] := by
      cases spin <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hpath : path ∈ [Path.rejected,Path.admitted] := by
      cases path <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have henvironment : environment ∈ [Environment.rejected,Environment.admitted] := by
      cases environment <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hmagnitude : magnitude ∈ [Magnitude.rejected,Magnitude.admitted] := by
      cases magnitude <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hsymmetry : symmetry ∈ [Symmetry.rejected,Symmetry.admitted] := by
      cases symmetry <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcustody : custody ∈ [Custody.rejected,Custody.admitted] := by
      cases custody <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hextension : extension ∈ [Extension.rejected,Extension.admitted] := by
      cases extension <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ pair _ hpair
    apply CommonRefinement.memFlatMap _ _ spin _ hspin
    apply CommonRefinement.memFlatMap _ _ path _ hpath
    apply CommonRefinement.memFlatMap _ _ environment _ henvironment
    apply CommonRefinement.memFlatMap _ _ magnitude _ hmagnitude
    apply CommonRefinement.memFlatMap _ _ symmetry _ hsymmetry
    apply CommonRefinement.memFlatMap _ _ custody _ hcustody
    exact Count.TraceDerivation.memMap _ extension _ hextension

theorem sourceDecisionBlock0000 (magnitude : Magnitude) (symmetry : Symmetry) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,magnitude,symmetry,custody,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,magnitude,symmetry,custody,extension⟩ := by
 cases magnitude <;> cases symmetry <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock0001 (magnitude : Magnitude) (symmetry : Symmetry) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,magnitude,symmetry,custody,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,magnitude,symmetry,custody,extension⟩ := by
 cases magnitude <;> cases symmetry <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock0010 (magnitude : Magnitude) (symmetry : Symmetry) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,magnitude,symmetry,custody,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,magnitude,symmetry,custody,extension⟩ := by
 cases magnitude <;> cases symmetry <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock0011 (magnitude : Magnitude) (symmetry : Symmetry) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,magnitude,symmetry,custody,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,magnitude,symmetry,custody,extension⟩ := by
 cases magnitude <;> cases symmetry <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock0100 (magnitude : Magnitude) (symmetry : Symmetry) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,magnitude,symmetry,custody,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,magnitude,symmetry,custody,extension⟩ := by
 cases magnitude <;> cases symmetry <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock0101 (magnitude : Magnitude) (symmetry : Symmetry) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,magnitude,symmetry,custody,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,magnitude,symmetry,custody,extension⟩ := by
 cases magnitude <;> cases symmetry <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock0110 (magnitude : Magnitude) (symmetry : Symmetry) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,magnitude,symmetry,custody,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,magnitude,symmetry,custody,extension⟩ := by
 cases magnitude <;> cases symmetry <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock0111 (magnitude : Magnitude) (symmetry : Symmetry) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,magnitude,symmetry,custody,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,magnitude,symmetry,custody,extension⟩ := by
 cases magnitude <;> cases symmetry <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1000 (magnitude : Magnitude) (symmetry : Symmetry) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,magnitude,symmetry,custody,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,magnitude,symmetry,custody,extension⟩ := by
 cases magnitude <;> cases symmetry <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1001 (magnitude : Magnitude) (symmetry : Symmetry) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,magnitude,symmetry,custody,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,magnitude,symmetry,custody,extension⟩ := by
 cases magnitude <;> cases symmetry <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1010 (magnitude : Magnitude) (symmetry : Symmetry) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,magnitude,symmetry,custody,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,magnitude,symmetry,custody,extension⟩ := by
 cases magnitude <;> cases symmetry <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1011 (magnitude : Magnitude) (symmetry : Symmetry) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,magnitude,symmetry,custody,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,magnitude,symmetry,custody,extension⟩ := by
 cases magnitude <;> cases symmetry <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1100 (magnitude : Magnitude) (symmetry : Symmetry) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,magnitude,symmetry,custody,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,magnitude,symmetry,custody,extension⟩ := by
 cases magnitude <;> cases symmetry <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1101 (magnitude : Magnitude) (symmetry : Symmetry) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,magnitude,symmetry,custody,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,magnitude,symmetry,custody,extension⟩ := by
 cases magnitude <;> cases symmetry <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1110 (magnitude : Magnitude) (symmetry : Symmetry) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,magnitude,symmetry,custody,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,magnitude,symmetry,custody,extension⟩ := by
 cases magnitude <;> cases symmetry <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1111 (magnitude : Magnitude) (symmetry : Symmetry) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,magnitude,symmetry,custody,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,magnitude,symmetry,custody,extension⟩ := by
 cases magnitude <;> cases symmetry <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk pair spin path environment magnitude symmetry custody extension =>
  cases pair <;> cases spin <;> cases path <;> cases environment
  · exact sourceDecisionBlock0000 magnitude symmetry custody extension
  · exact sourceDecisionBlock0001 magnitude symmetry custody extension
  · exact sourceDecisionBlock0010 magnitude symmetry custody extension
  · exact sourceDecisionBlock0011 magnitude symmetry custody extension
  · exact sourceDecisionBlock0100 magnitude symmetry custody extension
  · exact sourceDecisionBlock0101 magnitude symmetry custody extension
  · exact sourceDecisionBlock0110 magnitude symmetry custody extension
  · exact sourceDecisionBlock0111 magnitude symmetry custody extension
  · exact sourceDecisionBlock1000 magnitude symmetry custody extension
  · exact sourceDecisionBlock1001 magnitude symmetry custody extension
  · exact sourceDecisionBlock1010 magnitude symmetry custody extension
  · exact sourceDecisionBlock1011 magnitude symmetry custody extension
  · exact sourceDecisionBlock1100 magnitude symmetry custody extension
  · exact sourceDecisionBlock1101 magnitude symmetry custody extension
  · exact sourceDecisionBlock1110 magnitude symmetry custody extension
  · exact sourceDecisionBlock1111 magnitude symmetry custody extension

theorem pairCriterion (value : Pair) : SFT.Host.Text.equal (pairName value) "held-two-nucleus-site-pair" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem spinCriterion (value : Spin) : SFT.Host.Text.equal (spinName value) "held-preserving-alternating-or-unresolved-spin-relation" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem pathCriterion (value : Path) : SFT.Host.Text.equal (pathName value) "positive-counted-bonding-path" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem environmentCriterion (value : Environment) : SFT.Host.Text.equal (environmentName value) "held-molecule-and-condition" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem magnitudeCriterion (value : Magnitude) : SFT.Host.Text.equal (magnitudeName value) "exact-positive-magnitude-or-EmptyOne" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem symmetryCriterion (value : Symmetry) : SFT.Host.Text.equal (symmetryName value) "site-swap-invariant-pair-relation" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem custodyCriterion (value : Custody) : SFT.Host.Text.equal (custodyName value) "complete-value-error-bound-and-absence-custody" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem extensionCriterion (value : Extension) : SFT.Host.Text.equal (extensionName value) "successor-retains-and-appends-complete-pairs" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [pairCriterion, spinCriterion, pathCriterion, environmentCriterion, magnitudeCriterion, symmetryCriterion, custodyCriterion, extensionCriterion]
  cases c with
  | mk pair spin path environment magnitude symmetry custody extension =>
    cases pair <;> cases spin <;> cases path <;> cases environment <;> cases magnitude <;> cases symmetry <;> cases custody <;> cases extension
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.pair = .admitted ∧ c.spin = .admitted ∧ c.path = .admitted ∧ c.environment = .admitted ∧ c.magnitude = .admitted ∧ c.symmetry = .admitted ∧ c.custody = .admitted ∧ c.extension = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk pair spin path environment magnitude symmetry custody extension =>
      obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩ := h
      cases h0; cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7
      rfl

theorem pair_rejected_rejected (c : Candidate) (h : c.pair = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.pair eq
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

theorem environment_rejected_rejected (c : Candidate) (h : c.environment = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.environment eq
    rw [h] at field
    cases field

theorem magnitude_rejected_rejected (c : Candidate) (h : c.magnitude = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.magnitude eq
    rw [h] at field
    cases field

theorem symmetry_rejected_rejected (c : Candidate) (h : c.symmetry = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.symmetry eq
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

end SFT.Chemistry.NMRSpinCouplingGrammar
