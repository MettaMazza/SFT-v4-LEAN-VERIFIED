import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.OverpotentialPolarizationGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Reference where
  | rejected | admitted

def referenceName : Reference → String
  | .rejected => "reference-free-voltage"
  | .admitted => "one-held-equilibrium-reference"

inductive Orientation where
  | rejected | admitted

def orientationName : Orientation → String
  | .rejected => "signed-potential-offset"
  | .admitted => "held-anodic-cathodic-equilibrium-side"

inductive Magnitude where
  | rejected | admitted

def magnitudeName : Magnitude → String
  | .rejected => "continuum-difference-premise"
  | .admitted => "exact-positive-potential-distance"

inductive Current where
  | rejected | admitted

def currentName : Current → String
  | .rejected => "anonymous-current"
  | .admitted => "held-current-direction-positive-magnitude"

inductive Equilibrium where
  | rejected | admitted

def equilibriumName : Equilibrium → String
  | .rejected => "numerical-zero-origin"
  | .admitted => "structural-EmptyOne-equilibrium-point"

inductive Curve where
  | rejected | admitted

def curveName : Curve → String
  | .rejected => "selected-polarization-point"
  | .admitted => "complete-ordered-finite-polarization-curve"

inductive Condition where
  | rejected | admitted

def conditionName : Condition → String
  | .rejected => "mixed-condition-curve"
  | .admitted => "common-electrode-reference-condition"

inductive Record where
  | rejected | admitted

def recordName : Record → String
  | .rejected => "fitted-tafel-line"
  | .admitted => "complete-raw-potential-current-vector"

set_option genInjectivity false in
structure Candidate where
  reference : Reference
  orientation : Orientation
  magnitude : Magnitude
  current : Current
  equilibrium : Equilibrium
  curve : Curve
  condition : Condition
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


def sourceFields (c : Candidate) : List String := [referenceName c.reference, orientationName c.orientation, magnitudeName c.magnitude, currentName c.current, equilibriumName c.equilibrium, curveName c.curve, conditionName c.condition, recordName c.record]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "reference=" (referenceName c.reference), SFT.Host.Text.append "orientation=" (orientationName c.orientation), SFT.Host.Text.append "magnitude=" (magnitudeName c.magnitude), SFT.Host.Text.append "current=" (currentName c.current), SFT.Host.Text.append "equilibrium=" (equilibriumName c.equilibrium), SFT.Host.Text.append "curve=" (curveName c.curve), SFT.Host.Text.append "condition=" (conditionName c.condition), SFT.Host.Text.append "record=" (recordName c.record)]
def survivorId : String := "one-held-equilibrium-reference__held-anodic-cathodic-equilibrium-side__exact-positive-potential-distance__held-current-direction-positive-magnitude__structural-EmptyOne-equilibrium-point__complete-ordered-finite-polarization-curve__common-electrode-reference-condition__complete-raw-potential-current-vector"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (referenceName c.reference) "one-held-equilibrium-reference" &&
  SFT.Host.Text.equal (orientationName c.orientation) "held-anodic-cathodic-equilibrium-side" &&
  SFT.Host.Text.equal (magnitudeName c.magnitude) "exact-positive-potential-distance" &&
  SFT.Host.Text.equal (currentName c.current) "held-current-direction-positive-magnitude" &&
  SFT.Host.Text.equal (equilibriumName c.equilibrium) "structural-EmptyOne-equilibrium-point" &&
  SFT.Host.Text.equal (curveName c.curve) "complete-ordered-finite-polarization-curve" &&
  SFT.Host.Text.equal (conditionName c.condition) "common-electrode-reference-condition" &&
  SFT.Host.Text.equal (recordName c.record) "complete-raw-potential-current-vector"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (referenceName c.reference) "one-held-equilibrium-reference") then "Overpotential needs equilibrium reference." else
  if !(SFT.Host.Text.equal (orientationName c.orientation) "held-anodic-cathodic-equilibrium-side") then "A sign imports negative magnitude." else
  if !(SFT.Host.Text.equal (magnitudeName c.magnitude) "exact-positive-potential-distance") then "A continuum difference is not an exact proof." else
  if !(SFT.Host.Text.equal (currentName c.current) "held-current-direction-positive-magnitude") then "Current loses reaction direction." else
  if !(SFT.Host.Text.equal (equilibriumName c.equilibrium) "structural-EmptyOne-equilibrium-point") then "Numerical zero is not native equilibrium." else
  if !(SFT.Host.Text.equal (curveName c.curve) "complete-ordered-finite-polarization-curve") then "One point hides response organization." else
  if !(SFT.Host.Text.equal (conditionName c.condition) "common-electrode-reference-condition") then "Mixed conditions are incomparable." else
  if !(SFT.Host.Text.equal (recordName c.record) "complete-raw-potential-current-vector") then "A fitted line can hide deviations." else
  "one-held-equilibrium-reference__held-anodic-cathodic-equilibrium-side__exact-positive-potential-distance__held-current-direction-positive-magnitude__structural-EmptyOne-equilibrium-point__complete-ordered-finite-polarization-curve__common-electrode-reference-condition__complete-raw-potential-current-vector"

def generationRule : String := "Generate the literal product of eight registered polarization decisions."
def grammarBoundary : String := "Eight dimensions exhaust reference, orientation, magnitude, current, equilibrium, curve, condition and record."

def candidates : List Candidate :=
  ([Reference.rejected,Reference.admitted]).flatMap fun reference =>
  ([Orientation.rejected,Orientation.admitted]).flatMap fun orientation =>
  ([Magnitude.rejected,Magnitude.admitted]).flatMap fun magnitude =>
  ([Current.rejected,Current.admitted]).flatMap fun current =>
  ([Equilibrium.rejected,Equilibrium.admitted]).flatMap fun equilibrium =>
  ([Curve.rejected,Curve.admitted]).flatMap fun curve =>
  ([Condition.rejected,Condition.admitted]).flatMap fun condition =>
  ([Record.rejected,Record.admitted]).map fun record =>
  ⟨reference,orientation,magnitude,current,equilibrium,curve,condition,record⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk reference orientation magnitude current equilibrium curve condition record =>
    have hreference : reference ∈ [Reference.rejected,Reference.admitted] := by
      cases reference <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have horientation : orientation ∈ [Orientation.rejected,Orientation.admitted] := by
      cases orientation <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hmagnitude : magnitude ∈ [Magnitude.rejected,Magnitude.admitted] := by
      cases magnitude <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcurrent : current ∈ [Current.rejected,Current.admitted] := by
      cases current <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hequilibrium : equilibrium ∈ [Equilibrium.rejected,Equilibrium.admitted] := by
      cases equilibrium <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcurve : curve ∈ [Curve.rejected,Curve.admitted] := by
      cases curve <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcondition : condition ∈ [Condition.rejected,Condition.admitted] := by
      cases condition <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hrecord : record ∈ [Record.rejected,Record.admitted] := by
      cases record <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ reference _ hreference
    apply CommonRefinement.memFlatMap _ _ orientation _ horientation
    apply CommonRefinement.memFlatMap _ _ magnitude _ hmagnitude
    apply CommonRefinement.memFlatMap _ _ current _ hcurrent
    apply CommonRefinement.memFlatMap _ _ equilibrium _ hequilibrium
    apply CommonRefinement.memFlatMap _ _ curve _ hcurve
    apply CommonRefinement.memFlatMap _ _ condition _ hcondition
    exact Count.TraceDerivation.memMap _ record _ hrecord

theorem sourceDecisionBlock0000 (equilibrium : Equilibrium) (curve : Curve) (condition : Condition) (record : Record) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,equilibrium,curve,condition,record⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,equilibrium,curve,condition,record⟩ := by
 cases equilibrium <;> cases curve <;> cases condition <;> cases record <;> rfl

theorem sourceDecisionBlock0001 (equilibrium : Equilibrium) (curve : Curve) (condition : Condition) (record : Record) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,equilibrium,curve,condition,record⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,equilibrium,curve,condition,record⟩ := by
 cases equilibrium <;> cases curve <;> cases condition <;> cases record <;> rfl

theorem sourceDecisionBlock0010 (equilibrium : Equilibrium) (curve : Curve) (condition : Condition) (record : Record) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,equilibrium,curve,condition,record⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,equilibrium,curve,condition,record⟩ := by
 cases equilibrium <;> cases curve <;> cases condition <;> cases record <;> rfl

theorem sourceDecisionBlock0011 (equilibrium : Equilibrium) (curve : Curve) (condition : Condition) (record : Record) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,equilibrium,curve,condition,record⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,equilibrium,curve,condition,record⟩ := by
 cases equilibrium <;> cases curve <;> cases condition <;> cases record <;> rfl

theorem sourceDecisionBlock0100 (equilibrium : Equilibrium) (curve : Curve) (condition : Condition) (record : Record) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,equilibrium,curve,condition,record⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,equilibrium,curve,condition,record⟩ := by
 cases equilibrium <;> cases curve <;> cases condition <;> cases record <;> rfl

theorem sourceDecisionBlock0101 (equilibrium : Equilibrium) (curve : Curve) (condition : Condition) (record : Record) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,equilibrium,curve,condition,record⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,equilibrium,curve,condition,record⟩ := by
 cases equilibrium <;> cases curve <;> cases condition <;> cases record <;> rfl

theorem sourceDecisionBlock0110 (equilibrium : Equilibrium) (curve : Curve) (condition : Condition) (record : Record) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,equilibrium,curve,condition,record⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,equilibrium,curve,condition,record⟩ := by
 cases equilibrium <;> cases curve <;> cases condition <;> cases record <;> rfl

theorem sourceDecisionBlock0111 (equilibrium : Equilibrium) (curve : Curve) (condition : Condition) (record : Record) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,equilibrium,curve,condition,record⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,equilibrium,curve,condition,record⟩ := by
 cases equilibrium <;> cases curve <;> cases condition <;> cases record <;> rfl

theorem sourceDecisionBlock1000 (equilibrium : Equilibrium) (curve : Curve) (condition : Condition) (record : Record) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,equilibrium,curve,condition,record⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,equilibrium,curve,condition,record⟩ := by
 cases equilibrium <;> cases curve <;> cases condition <;> cases record <;> rfl

theorem sourceDecisionBlock1001 (equilibrium : Equilibrium) (curve : Curve) (condition : Condition) (record : Record) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,equilibrium,curve,condition,record⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,equilibrium,curve,condition,record⟩ := by
 cases equilibrium <;> cases curve <;> cases condition <;> cases record <;> rfl

theorem sourceDecisionBlock1010 (equilibrium : Equilibrium) (curve : Curve) (condition : Condition) (record : Record) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,equilibrium,curve,condition,record⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,equilibrium,curve,condition,record⟩ := by
 cases equilibrium <;> cases curve <;> cases condition <;> cases record <;> rfl

theorem sourceDecisionBlock1011 (equilibrium : Equilibrium) (curve : Curve) (condition : Condition) (record : Record) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,equilibrium,curve,condition,record⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,equilibrium,curve,condition,record⟩ := by
 cases equilibrium <;> cases curve <;> cases condition <;> cases record <;> rfl

theorem sourceDecisionBlock1100 (equilibrium : Equilibrium) (curve : Curve) (condition : Condition) (record : Record) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,equilibrium,curve,condition,record⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,equilibrium,curve,condition,record⟩ := by
 cases equilibrium <;> cases curve <;> cases condition <;> cases record <;> rfl

theorem sourceDecisionBlock1101 (equilibrium : Equilibrium) (curve : Curve) (condition : Condition) (record : Record) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,equilibrium,curve,condition,record⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,equilibrium,curve,condition,record⟩ := by
 cases equilibrium <;> cases curve <;> cases condition <;> cases record <;> rfl

theorem sourceDecisionBlock1110 (equilibrium : Equilibrium) (curve : Curve) (condition : Condition) (record : Record) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,equilibrium,curve,condition,record⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,equilibrium,curve,condition,record⟩ := by
 cases equilibrium <;> cases curve <;> cases condition <;> cases record <;> rfl

theorem sourceDecisionBlock1111 (equilibrium : Equilibrium) (curve : Curve) (condition : Condition) (record : Record) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,equilibrium,curve,condition,record⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,equilibrium,curve,condition,record⟩ := by
 cases equilibrium <;> cases curve <;> cases condition <;> cases record <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk reference orientation magnitude current equilibrium curve condition record =>
  cases reference <;> cases orientation <;> cases magnitude <;> cases current
  · exact sourceDecisionBlock0000 equilibrium curve condition record
  · exact sourceDecisionBlock0001 equilibrium curve condition record
  · exact sourceDecisionBlock0010 equilibrium curve condition record
  · exact sourceDecisionBlock0011 equilibrium curve condition record
  · exact sourceDecisionBlock0100 equilibrium curve condition record
  · exact sourceDecisionBlock0101 equilibrium curve condition record
  · exact sourceDecisionBlock0110 equilibrium curve condition record
  · exact sourceDecisionBlock0111 equilibrium curve condition record
  · exact sourceDecisionBlock1000 equilibrium curve condition record
  · exact sourceDecisionBlock1001 equilibrium curve condition record
  · exact sourceDecisionBlock1010 equilibrium curve condition record
  · exact sourceDecisionBlock1011 equilibrium curve condition record
  · exact sourceDecisionBlock1100 equilibrium curve condition record
  · exact sourceDecisionBlock1101 equilibrium curve condition record
  · exact sourceDecisionBlock1110 equilibrium curve condition record
  · exact sourceDecisionBlock1111 equilibrium curve condition record

theorem referenceCriterion (value : Reference) : SFT.Host.Text.equal (referenceName value) "one-held-equilibrium-reference" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem orientationCriterion (value : Orientation) : SFT.Host.Text.equal (orientationName value) "held-anodic-cathodic-equilibrium-side" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem magnitudeCriterion (value : Magnitude) : SFT.Host.Text.equal (magnitudeName value) "exact-positive-potential-distance" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem currentCriterion (value : Current) : SFT.Host.Text.equal (currentName value) "held-current-direction-positive-magnitude" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem equilibriumCriterion (value : Equilibrium) : SFT.Host.Text.equal (equilibriumName value) "structural-EmptyOne-equilibrium-point" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem curveCriterion (value : Curve) : SFT.Host.Text.equal (curveName value) "complete-ordered-finite-polarization-curve" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem conditionCriterion (value : Condition) : SFT.Host.Text.equal (conditionName value) "common-electrode-reference-condition" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem recordCriterion (value : Record) : SFT.Host.Text.equal (recordName value) "complete-raw-potential-current-vector" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [referenceCriterion, orientationCriterion, magnitudeCriterion, currentCriterion, equilibriumCriterion, curveCriterion, conditionCriterion, recordCriterion]
  cases c with
  | mk reference orientation magnitude current equilibrium curve condition record =>
    cases reference <;> cases orientation <;> cases magnitude <;> cases current <;> cases equilibrium <;> cases curve <;> cases condition <;> cases record
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.reference = .admitted ∧ c.orientation = .admitted ∧ c.magnitude = .admitted ∧ c.current = .admitted ∧ c.equilibrium = .admitted ∧ c.curve = .admitted ∧ c.condition = .admitted ∧ c.record = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk reference orientation magnitude current equilibrium curve condition record =>
      obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩ := h
      cases h0; cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7
      rfl

theorem reference_rejected_rejected (c : Candidate) (h : c.reference = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.reference eq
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

theorem magnitude_rejected_rejected (c : Candidate) (h : c.magnitude = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.magnitude eq
    rw [h] at field
    cases field

theorem current_rejected_rejected (c : Candidate) (h : c.current = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.current eq
    rw [h] at field
    cases field

theorem equilibrium_rejected_rejected (c : Candidate) (h : c.equilibrium = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.equilibrium eq
    rw [h] at field
    cases field

theorem curve_rejected_rejected (c : Candidate) (h : c.curve = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.curve eq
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

theorem record_rejected_rejected (c : Candidate) (h : c.record = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.record eq
    rw [h] at field
    cases field

end SFT.Chemistry.OverpotentialPolarizationGrammar
