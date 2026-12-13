import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.ElectroanalyticalResponseGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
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

set_option genInjectivity false in
structure Candidate where
  system : System
  path : Path
  orientation : Orientation
  response : Response
  reaction : Reaction
  condition : Condition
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

theorem sourceDecisionBlock0000 (reaction : Reaction) (condition : Condition) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,reaction,condition,custody,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,reaction,condition,custody,extension⟩ := by
 cases reaction <;> cases condition <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock0001 (reaction : Reaction) (condition : Condition) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,reaction,condition,custody,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,reaction,condition,custody,extension⟩ := by
 cases reaction <;> cases condition <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock0010 (reaction : Reaction) (condition : Condition) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,reaction,condition,custody,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,reaction,condition,custody,extension⟩ := by
 cases reaction <;> cases condition <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock0011 (reaction : Reaction) (condition : Condition) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,reaction,condition,custody,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,reaction,condition,custody,extension⟩ := by
 cases reaction <;> cases condition <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock0100 (reaction : Reaction) (condition : Condition) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,reaction,condition,custody,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,reaction,condition,custody,extension⟩ := by
 cases reaction <;> cases condition <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock0101 (reaction : Reaction) (condition : Condition) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,reaction,condition,custody,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,reaction,condition,custody,extension⟩ := by
 cases reaction <;> cases condition <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock0110 (reaction : Reaction) (condition : Condition) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,reaction,condition,custody,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,reaction,condition,custody,extension⟩ := by
 cases reaction <;> cases condition <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock0111 (reaction : Reaction) (condition : Condition) (custody : Custody) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,reaction,condition,custody,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,reaction,condition,custody,extension⟩ := by
 cases reaction <;> cases condition <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1000 (reaction : Reaction) (condition : Condition) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,reaction,condition,custody,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,reaction,condition,custody,extension⟩ := by
 cases reaction <;> cases condition <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1001 (reaction : Reaction) (condition : Condition) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,reaction,condition,custody,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,reaction,condition,custody,extension⟩ := by
 cases reaction <;> cases condition <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1010 (reaction : Reaction) (condition : Condition) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,reaction,condition,custody,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,reaction,condition,custody,extension⟩ := by
 cases reaction <;> cases condition <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1011 (reaction : Reaction) (condition : Condition) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,reaction,condition,custody,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,reaction,condition,custody,extension⟩ := by
 cases reaction <;> cases condition <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1100 (reaction : Reaction) (condition : Condition) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,reaction,condition,custody,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,reaction,condition,custody,extension⟩ := by
 cases reaction <;> cases condition <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1101 (reaction : Reaction) (condition : Condition) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,reaction,condition,custody,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,reaction,condition,custody,extension⟩ := by
 cases reaction <;> cases condition <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1110 (reaction : Reaction) (condition : Condition) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,reaction,condition,custody,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,reaction,condition,custody,extension⟩ := by
 cases reaction <;> cases condition <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionBlock1111 (reaction : Reaction) (condition : Condition) (custody : Custody) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,reaction,condition,custody,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,reaction,condition,custody,extension⟩ := by
 cases reaction <;> cases condition <;> cases custody <;> cases extension <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk system path orientation response reaction condition custody extension =>
  cases system <;> cases path <;> cases orientation <;> cases response
  · exact sourceDecisionBlock0000 reaction condition custody extension
  · exact sourceDecisionBlock0001 reaction condition custody extension
  · exact sourceDecisionBlock0010 reaction condition custody extension
  · exact sourceDecisionBlock0011 reaction condition custody extension
  · exact sourceDecisionBlock0100 reaction condition custody extension
  · exact sourceDecisionBlock0101 reaction condition custody extension
  · exact sourceDecisionBlock0110 reaction condition custody extension
  · exact sourceDecisionBlock0111 reaction condition custody extension
  · exact sourceDecisionBlock1000 reaction condition custody extension
  · exact sourceDecisionBlock1001 reaction condition custody extension
  · exact sourceDecisionBlock1010 reaction condition custody extension
  · exact sourceDecisionBlock1011 reaction condition custody extension
  · exact sourceDecisionBlock1100 reaction condition custody extension
  · exact sourceDecisionBlock1101 reaction condition custody extension
  · exact sourceDecisionBlock1110 reaction condition custody extension
  · exact sourceDecisionBlock1111 reaction condition custody extension

theorem systemCriterion (value : System) : SFT.Host.Text.equal (systemName value) "held-analyte-electrode-cell-identity" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem pathCriterion (value : Path) : SFT.Host.Text.equal (pathName value) "held-ordered-applied-potential-path" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem orientationCriterion (value : Orientation) : SFT.Host.Text.equal (orientationName value) "held-oxidation-reduction-current-side" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem responseCriterion (value : Response) : SFT.Host.Text.equal (responseName value) "exact-positive-current-magnitude-or-EmptyOne" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem reactionCriterion (value : Reaction) : SFT.Host.Text.equal (reactionName value) "held-electrode-reaction-correspondence" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem conditionCriterion (value : Condition) : SFT.Host.Text.equal (conditionName value) "held-scan-medium-reference-condition" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem custodyCriterion (value : Custody) : SFT.Host.Text.equal (custodyName value) "complete-trace-error-background-custody" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem extensionCriterion (value : Extension) : SFT.Host.Text.equal (extensionName value) "successor-appends-path-without-changing-prior-response" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [systemCriterion, pathCriterion, orientationCriterion, responseCriterion, reactionCriterion, conditionCriterion, custodyCriterion, extensionCriterion]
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

end SFT.Chemistry.ElectroanalyticalResponseGrammar
