import «work».ChromatographicRetentionResolutionCarrier2039
import SFT.Foundation.CommonRefinement
namespace SFT.Physics.ChromatographicRetentionResolutionGrammar
open SFT.Foundation
set_option maxRecDepth 20000

inductive Analyte where
  | rejected | admitted

def analyteName : Analyte → String
  | .rejected => "retention-number-without-analyte"
  | .admitted => "held-analyte-and-matrix"

inductive Phases where
  | rejected | admitted

def phasesName : Phases → String
  | .rejected => "phase-free-retention"
  | .admitted => "held-mobile-and-stationary-phases"

inductive Coordinate where
  | rejected | admitted

def coordinateName : Coordinate → String
  | .rejected => "floating-retention-value"
  | .admitted => "exact-positive-retention-coordinate-or-EmptyOne"

inductive Peak where
  | rejected | admitted

def peakName : Peak → String
  | .rejected => "apex-only-peak"
  | .admitted => "complete-positive-peak-support"

inductive Resolution where
  | rejected | admitted

def resolutionName : Resolution → String
  | .rejected => "named-separated-or-not"
  | .admitted => "exact-pairwise-resolution-relation"

inductive Condition where
  | rejected | admitted

def conditionName : Condition → String
  | .rejected => "unconditioned-retention-index"
  | .admitted => "held-temperature-flow-column-condition"

inductive Custody where
  | rejected | admitted

def custodyName : Custody → String
  | .rejected => "selected-resolved-analytes"
  | .admitted => "complete-coelution-error-absence-custody"

inductive Extension where
  | rejected | admitted

def extensionName : Extension → String
  | .rejected => "refitted-added-analyte"
  | .admitted => "successor-retains-and-appends-complete-peaks"

structure Candidate where
  analyte : Analyte
  phases : Phases
  coordinate : Coordinate
  peak : Peak
  resolution : Resolution
  condition : Condition
  custody : Custody
  extension : Extension

def sourceFields (c : Candidate) : List String := [analyteName c.analyte, phasesName c.phases, coordinateName c.coordinate, peakName c.peak, resolutionName c.resolution, conditionName c.condition, custodyName c.custody, extensionName c.extension]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "analyte=" (analyteName c.analyte), SFT.Host.Text.append "phases=" (phasesName c.phases), SFT.Host.Text.append "coordinate=" (coordinateName c.coordinate), SFT.Host.Text.append "peak=" (peakName c.peak), SFT.Host.Text.append "resolution=" (resolutionName c.resolution), SFT.Host.Text.append "condition=" (conditionName c.condition), SFT.Host.Text.append "custody=" (custodyName c.custody), SFT.Host.Text.append "extension=" (extensionName c.extension)]
def survivorId : String := "held-analyte-and-matrix__held-mobile-and-stationary-phases__exact-positive-retention-coordinate-or-EmptyOne__complete-positive-peak-support__exact-pairwise-resolution-relation__held-temperature-flow-column-condition__complete-coelution-error-absence-custody__successor-retains-and-appends-complete-peaks"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (analyteName c.analyte) "held-analyte-and-matrix" &&
  SFT.Host.Text.equal (phasesName c.phases) "held-mobile-and-stationary-phases" &&
  SFT.Host.Text.equal (coordinateName c.coordinate) "exact-positive-retention-coordinate-or-EmptyOne" &&
  SFT.Host.Text.equal (peakName c.peak) "complete-positive-peak-support" &&
  SFT.Host.Text.equal (resolutionName c.resolution) "exact-pairwise-resolution-relation" &&
  SFT.Host.Text.equal (conditionName c.condition) "held-temperature-flow-column-condition" &&
  SFT.Host.Text.equal (custodyName c.custody) "complete-coelution-error-absence-custody" &&
  SFT.Host.Text.equal (extensionName c.extension) "successor-retains-and-appends-complete-peaks"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (analyteName c.analyte) "held-analyte-and-matrix") then "A time/index alone loses analyte identity." else
  if !(SFT.Host.Text.equal (phasesName c.phases) "held-mobile-and-stationary-phases") then "Retention depends on both phase identities." else
  if !(SFT.Host.Text.equal (coordinateName c.coordinate) "exact-positive-retention-coordinate-or-EmptyOne") then "A float is not native exact support." else
  if !(SFT.Host.Text.equal (peakName c.peak) "complete-positive-peak-support") then "An apex alone loses complete peak support." else
  if !(SFT.Host.Text.equal (resolutionName c.resolution) "exact-pairwise-resolution-relation") then "A category hides pairwise distances and widths." else
  if !(SFT.Host.Text.equal (conditionName c.condition) "held-temperature-flow-column-condition") then "Temperature, flow and phase conditions matter." else
  if !(SFT.Host.Text.equal (custodyName c.custody) "complete-coelution-error-absence-custody") then "Selection erases coelution and unresolved rows." else
  if !(SFT.Host.Text.equal (extensionName c.extension) "successor-retains-and-appends-complete-peaks") then "Refitting can change earlier peaks." else
  "held-analyte-and-matrix__held-mobile-and-stationary-phases__exact-positive-retention-coordinate-or-EmptyOne__complete-positive-peak-support__exact-pairwise-resolution-relation__held-temperature-flow-column-condition__complete-coelution-error-absence-custody__successor-retains-and-appends-complete-peaks"

def generationRule : String := "Generate the literal product of the eight frozen ANAL-018 custody decisions."
def grammarBoundary : String := "Eight binary dimensions exhaust the registered ANAL-018 carrier, relation, exact-support, condition, custody and extension forms; 2^8 = 256 generated candidates."

def candidates : List Candidate :=
  ([Analyte.rejected,Analyte.admitted]).flatMap fun analyte =>
  ([Phases.rejected,Phases.admitted]).flatMap fun phases =>
  ([Coordinate.rejected,Coordinate.admitted]).flatMap fun coordinate =>
  ([Peak.rejected,Peak.admitted]).flatMap fun peak =>
  ([Resolution.rejected,Resolution.admitted]).flatMap fun resolution =>
  ([Condition.rejected,Condition.admitted]).flatMap fun condition =>
  ([Custody.rejected,Custody.admitted]).flatMap fun custody =>
  ([Extension.rejected,Extension.admitted]).map fun extension =>
  ⟨analyte,phases,coordinate,peak,resolution,condition,custody,extension⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk analyte phases coordinate peak resolution condition custody extension =>
    have hanalyte : analyte ∈ [Analyte.rejected,Analyte.admitted] := by
      cases analyte <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hphases : phases ∈ [Phases.rejected,Phases.admitted] := by
      cases phases <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcoordinate : coordinate ∈ [Coordinate.rejected,Coordinate.admitted] := by
      cases coordinate <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hpeak : peak ∈ [Peak.rejected,Peak.admitted] := by
      cases peak <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hresolution : resolution ∈ [Resolution.rejected,Resolution.admitted] := by
      cases resolution <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcondition : condition ∈ [Condition.rejected,Condition.admitted] := by
      cases condition <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcustody : custody ∈ [Custody.rejected,Custody.admitted] := by
      cases custody <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hextension : extension ∈ [Extension.rejected,Extension.admitted] := by
      cases extension <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ analyte _ hanalyte
    apply CommonRefinement.memFlatMap _ _ phases _ hphases
    apply CommonRefinement.memFlatMap _ _ coordinate _ hcoordinate
    apply CommonRefinement.memFlatMap _ _ peak _ hpeak
    apply CommonRefinement.memFlatMap _ _ resolution _ hresolution
    apply CommonRefinement.memFlatMap _ _ condition _ hcondition
    apply CommonRefinement.memFlatMap _ _ custody _ hcustody
    exact Count.TraceDerivation.memMap _ extension _ hextension

set_option maxHeartbeats 20000000 in
theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
  cases c with
  | mk analyte phases coordinate peak resolution condition custody extension =>
    cases analyte <;> cases phases <;> cases coordinate <;> cases peak <;> cases resolution <;> cases condition <;> cases custody <;> cases extension
    all_goals rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  cases c with
  | mk analyte phases coordinate peak resolution condition custody extension =>
    cases analyte <;> cases phases <;> cases coordinate <;> cases peak <;> cases resolution <;> cases condition <;> cases custody <;> cases extension
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.analyte = .admitted ∧ c.phases = .admitted ∧ c.coordinate = .admitted ∧ c.peak = .admitted ∧ c.resolution = .admitted ∧ c.condition = .admitted ∧ c.custody = .admitted ∧ c.extension = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk analyte phases coordinate peak resolution condition custody extension =>
      obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩ := h
      cases h0; cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7
      rfl

theorem analyte_rejected_rejected (c : Candidate) (h : c.analyte = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.analyte eq
    rw [h] at field
    cases field

theorem phases_rejected_rejected (c : Candidate) (h : c.phases = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.phases eq
    rw [h] at field
    cases field

theorem coordinate_rejected_rejected (c : Candidate) (h : c.coordinate = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.coordinate eq
    rw [h] at field
    cases field

theorem peak_rejected_rejected (c : Candidate) (h : c.peak = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.peak eq
    rw [h] at field
    cases field

theorem resolution_rejected_rejected (c : Candidate) (h : c.resolution = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.resolution eq
    rw [h] at field
    cases field

theorem condition_rejected_rejected (c : Candidate) (h : c.condition = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.condition eq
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

end SFT.Physics.ChromatographicRetentionResolutionGrammar
