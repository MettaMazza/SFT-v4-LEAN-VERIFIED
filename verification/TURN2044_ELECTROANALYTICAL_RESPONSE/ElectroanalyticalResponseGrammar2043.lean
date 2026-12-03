import «work».ElectroanalyticalResponseCarrier2043
import SFT.Foundation.CommonRefinement
namespace SFT.Physics.ElectroanalyticalResponseGrammar
open SFT.Foundation
set_option maxRecDepth 20000

inductive System where
  | rejected | admitted

def systemName : System → String
  | .rejected => "current-curve-without-system"
  | .admitted => "held-analyte-electrode-cell-identity"

inductive Path where
  | rejected | admitted

def pathName : Path → String
  | .rejected => "unordered-potential-points"
  | .admitted => "held-ordered-applied-potential-path"

inductive Orientation where
  | rejected | admitted

def orientationName : Orientation → String
  | .rejected => "signed-current-as-native-number"
  | .admitted => "held-oxidation-reduction-current-side"

inductive Response where
  | rejected | admitted

def responseName : Response → String
  | .rejected => "floating-current"
  | .admitted => "exact-positive-current-magnitude-or-EmptyOne"

inductive Reaction where
  | rejected | admitted

def reactionName : Reaction → String
  | .rejected => "peak-without-electrode-reaction"
  | .admitted => "held-electrode-reaction-correspondence"

inductive Condition where
  | rejected | admitted

def conditionName : Condition → String
  | .rejected => "scan-rate-free-curve"
  | .admitted => "held-scan-medium-reference-condition"

inductive Custody where
  | rejected | admitted

def custodyName : Custody → String
  | .rejected => "selected-peak-values"
  | .admitted => "complete-trace-error-background-custody"

inductive Extension where
  | rejected | admitted

def extensionName : Extension → String
  | .rejected => "refitted-longer-scan"
  | .admitted => "successor-appends-path-without-changing-prior-response"

structure Candidate where
  system : System
  path : Path
  orientation : Orientation
  response : Response
  reaction : Reaction
  condition : Condition
  custody : Custody
  extension : Extension

def sourceFields (c : Candidate) : List String := [systemName c.system, pathName c.path, orientationName c.orientation, responseName c.response, reactionName c.reaction, conditionName c.condition, custodyName c.custody, extensionName c.extension]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "system=" (systemName c.system), SFT.Host.Text.append "path=" (pathName c.path), SFT.Host.Text.append "orientation=" (orientationName c.orientation), SFT.Host.Text.append "response=" (responseName c.response), SFT.Host.Text.append "reaction=" (reactionName c.reaction), SFT.Host.Text.append "condition=" (conditionName c.condition), SFT.Host.Text.append "custody=" (custodyName c.custody), SFT.Host.Text.append "extension=" (extensionName c.extension)]
def survivorId : String := "held-analyte-electrode-cell-identity__held-ordered-applied-potential-path__held-oxidation-reduction-current-side__exact-positive-current-magnitude-or-EmptyOne__held-electrode-reaction-correspondence__held-scan-medium-reference-condition__complete-trace-error-background-custody__successor-appends-path-without-changing-prior-response"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (systemName c.system) "held-analyte-electrode-cell-identity" &&
  SFT.Host.Text.equal (pathName c.path) "held-ordered-applied-potential-path" &&
  SFT.Host.Text.equal (orientationName c.orientation) "held-oxidation-reduction-current-side" &&
  SFT.Host.Text.equal (responseName c.response) "exact-positive-current-magnitude-or-EmptyOne" &&
  SFT.Host.Text.equal (reactionName c.reaction) "held-electrode-reaction-correspondence" &&
  SFT.Host.Text.equal (conditionName c.condition) "held-scan-medium-reference-condition" &&
  SFT.Host.Text.equal (custodyName c.custody) "complete-trace-error-background-custody" &&
  SFT.Host.Text.equal (extensionName c.extension) "successor-appends-path-without-changing-prior-response"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (systemName c.system) "held-analyte-electrode-cell-identity") then "A curve alone loses analyte and cell identity." else
  if !(SFT.Host.Text.equal (pathName c.path) "held-ordered-applied-potential-path") then "An unordered set loses scan causality." else
  if !(SFT.Host.Text.equal (orientationName c.orientation) "held-oxidation-reduction-current-side") then "A signed number conflates direction and magnitude." else
  if !(SFT.Host.Text.equal (responseName c.response) "exact-positive-current-magnitude-or-EmptyOne") then "A float is not native exact support." else
  if !(SFT.Host.Text.equal (reactionName c.reaction) "held-electrode-reaction-correspondence") then "A peak alone loses chemical transition identity." else
  if !(SFT.Host.Text.equal (conditionName c.condition) "held-scan-medium-reference-condition") then "Scan rate, medium and reference affect response." else
  if !(SFT.Host.Text.equal (custodyName c.custody) "complete-trace-error-background-custody") then "Peak selection erases baseline and adverse trace rows." else
  if !(SFT.Host.Text.equal (extensionName c.extension) "successor-appends-path-without-changing-prior-response") then "Refitting changes prior trace points." else
  "held-analyte-electrode-cell-identity__held-ordered-applied-potential-path__held-oxidation-reduction-current-side__exact-positive-current-magnitude-or-EmptyOne__held-electrode-reaction-correspondence__held-scan-medium-reference-condition__complete-trace-error-background-custody__successor-appends-path-without-changing-prior-response"

def generationRule : String := "Generate the literal product of the eight frozen ANAL-020 custody decisions."
def grammarBoundary : String := "Eight binary dimensions exhaust the registered ANAL-020 carrier, relation, exact-support, condition, custody and extension forms; 2^8 = 256 generated candidates."

def candidates : List Candidate :=
  ([System.rejected,System.admitted]).flatMap fun system =>
  ([Path.rejected,Path.admitted]).flatMap fun path =>
  ([Orientation.rejected,Orientation.admitted]).flatMap fun orientation =>
  ([Response.rejected,Response.admitted]).flatMap fun response =>
  ([Reaction.rejected,Reaction.admitted]).flatMap fun reaction =>
  ([Condition.rejected,Condition.admitted]).flatMap fun condition =>
  ([Custody.rejected,Custody.admitted]).flatMap fun custody =>
  ([Extension.rejected,Extension.admitted]).map fun extension =>
  ⟨system,path,orientation,response,reaction,condition,custody,extension⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk system path orientation response reaction condition custody extension =>
    have hsystem : system ∈ [System.rejected,System.admitted] := by
      cases system <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hpath : path ∈ [Path.rejected,Path.admitted] := by
      cases path <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have horientation : orientation ∈ [Orientation.rejected,Orientation.admitted] := by
      cases orientation <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hresponse : response ∈ [Response.rejected,Response.admitted] := by
      cases response <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hreaction : reaction ∈ [Reaction.rejected,Reaction.admitted] := by
      cases reaction <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcondition : condition ∈ [Condition.rejected,Condition.admitted] := by
      cases condition <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcustody : custody ∈ [Custody.rejected,Custody.admitted] := by
      cases custody <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hextension : extension ∈ [Extension.rejected,Extension.admitted] := by
      cases extension <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ system _ hsystem
    apply CommonRefinement.memFlatMap _ _ path _ hpath
    apply CommonRefinement.memFlatMap _ _ orientation _ horientation
    apply CommonRefinement.memFlatMap _ _ response _ hresponse
    apply CommonRefinement.memFlatMap _ _ reaction _ hreaction
    apply CommonRefinement.memFlatMap _ _ condition _ hcondition
    apply CommonRefinement.memFlatMap _ _ custody _ hcustody
    exact Count.TraceDerivation.memMap _ extension _ hextension

set_option maxHeartbeats 20000000 in
theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
  cases c with
  | mk system path orientation response reaction condition custody extension =>
    cases system <;> cases path <;> cases orientation <;> cases response <;> cases reaction <;> cases condition <;> cases custody <;> cases extension
    all_goals rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  cases c with
  | mk system path orientation response reaction condition custody extension =>
    cases system <;> cases path <;> cases orientation <;> cases response <;> cases reaction <;> cases condition <;> cases custody <;> cases extension
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.system = .admitted ∧ c.path = .admitted ∧ c.orientation = .admitted ∧ c.response = .admitted ∧ c.reaction = .admitted ∧ c.condition = .admitted ∧ c.custody = .admitted ∧ c.extension = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk system path orientation response reaction condition custody extension =>
      obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩ := h
      cases h0; cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7
      rfl

theorem system_rejected_rejected (c : Candidate) (h : c.system = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.system eq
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

theorem orientation_rejected_rejected (c : Candidate) (h : c.orientation = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.orientation eq
    rw [h] at field
    cases field

theorem response_rejected_rejected (c : Candidate) (h : c.response = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.response eq
    rw [h] at field
    cases field

theorem reaction_rejected_rejected (c : Candidate) (h : c.reaction = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.reaction eq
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

end SFT.Physics.ElectroanalyticalResponseGrammar
