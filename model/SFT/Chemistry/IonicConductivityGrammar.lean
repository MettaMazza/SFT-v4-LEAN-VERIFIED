import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.IonicConductivityGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Carrier where
  | rejected | admitted

def carrierName : Carrier → String
  | .rejected => "bulk-conductance-number"
  | .admitted => "complete-species-resolved-carrier-vector"

inductive Direction where
  | rejected | admitted

def directionName : Direction → String
  | .rejected => "signed-flux-premise"
  | .admitted => "held-species-transport-direction"

inductive Composition where
  | rejected | admitted

def compositionName : Composition → String
  | .rejected => "composition-free-conductivity"
  | .admitted => "complete-held-electrolyte-composition"

inductive Condition where
  | rejected | admitted

def conditionName : Condition → String
  | .rejected => "mixed-temperature-response"
  | .admitted => "one-common-held-condition"

inductive Path where
  | rejected | admitted

def pathName : Path → String
  | .rejected => "continuum-gradient-premise"
  | .admitted => "finite-held-path-resource-account"

inductive Aggregation where
  | rejected | admitted

def aggregationName : Aggregation → String
  | .rejected => "fitted-mixture-coefficient"
  | .admitted => "exact-sum-of-species-responses"

inductive Record where
  | rejected | admitted

def recordName : Record → String
  | .rejected => "selected-conductivity-value"
  | .admitted => "complete-traceable-conductivity-vector"

inductive Extension where
  | rejected | admitted

def extensionName : Extension → String
  | .rejected => "fixed-species-count"
  | .admitted => "positive-species-successor-increases-response"

set_option genInjectivity false in
structure Candidate where
  carrier : Carrier
  direction : Direction
  composition : Composition
  condition : Condition
  path : Path
  aggregation : Aggregation
  record : Record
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


def sourceFields (c : Candidate) : List String := [carrierName c.carrier, directionName c.direction, compositionName c.composition, conditionName c.condition, pathName c.path, aggregationName c.aggregation, recordName c.record, extensionName c.extension]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "carrier=" (carrierName c.carrier), SFT.Host.Text.append "direction=" (directionName c.direction), SFT.Host.Text.append "composition=" (compositionName c.composition), SFT.Host.Text.append "condition=" (conditionName c.condition), SFT.Host.Text.append "path=" (pathName c.path), SFT.Host.Text.append "aggregation=" (aggregationName c.aggregation), SFT.Host.Text.append "record=" (recordName c.record), SFT.Host.Text.append "extension=" (extensionName c.extension)]
def survivorId : String := "complete-species-resolved-carrier-vector__held-species-transport-direction__complete-held-electrolyte-composition__one-common-held-condition__finite-held-path-resource-account__exact-sum-of-species-responses__complete-traceable-conductivity-vector__positive-species-successor-increases-response"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (carrierName c.carrier) "complete-species-resolved-carrier-vector" &&
  SFT.Host.Text.equal (directionName c.direction) "held-species-transport-direction" &&
  SFT.Host.Text.equal (compositionName c.composition) "complete-held-electrolyte-composition" &&
  SFT.Host.Text.equal (conditionName c.condition) "one-common-held-condition" &&
  SFT.Host.Text.equal (pathName c.path) "finite-held-path-resource-account" &&
  SFT.Host.Text.equal (aggregationName c.aggregation) "exact-sum-of-species-responses" &&
  SFT.Host.Text.equal (recordName c.record) "complete-traceable-conductivity-vector" &&
  SFT.Host.Text.equal (extensionName c.extension) "positive-species-successor-increases-response"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (carrierName c.carrier) "complete-species-resolved-carrier-vector") then "A bulk number loses the transporting ions." else
  if !(SFT.Host.Text.equal (directionName c.direction) "held-species-transport-direction") then "Signed flux imports negative proof magnitude." else
  if !(SFT.Host.Text.equal (compositionName c.composition) "complete-held-electrolyte-composition") then "Conductivity without composition is not chemically identified." else
  if !(SFT.Host.Text.equal (conditionName c.condition) "one-common-held-condition") then "Mixed conditions cannot form one conductivity." else
  if !(SFT.Host.Text.equal (pathName c.path) "finite-held-path-resource-account") then "A continuum gradient hides counted transport support." else
  if !(SFT.Host.Text.equal (aggregationName c.aggregation) "exact-sum-of-species-responses") then "A fitted coefficient adds an unforced parameter." else
  if !(SFT.Host.Text.equal (recordName c.record) "complete-traceable-conductivity-vector") then "A selected value can hide composition, temperature and uncertainty." else
  if !(SFT.Host.Text.equal (extensionName c.extension) "positive-species-successor-increases-response") then "A fixed count cannot extend to new admitted carriers." else
  "complete-species-resolved-carrier-vector__held-species-transport-direction__complete-held-electrolyte-composition__one-common-held-condition__finite-held-path-resource-account__exact-sum-of-species-responses__complete-traceable-conductivity-vector__positive-species-successor-increases-response"

def generationRule : String := "Generate the literal product of eight registered ionic-conductivity decisions."
def grammarBoundary : String := "Eight dimensions exhaust carrier, direction, composition, condition, path, aggregation, record and extension."

def candidates : List Candidate :=
  ([Carrier.rejected,Carrier.admitted]).flatMap fun carrier =>
  ([Direction.rejected,Direction.admitted]).flatMap fun direction =>
  ([Composition.rejected,Composition.admitted]).flatMap fun composition =>
  ([Condition.rejected,Condition.admitted]).flatMap fun condition =>
  ([Path.rejected,Path.admitted]).flatMap fun path =>
  ([Aggregation.rejected,Aggregation.admitted]).flatMap fun aggregation =>
  ([Record.rejected,Record.admitted]).flatMap fun record =>
  ([Extension.rejected,Extension.admitted]).map fun extension =>
  ⟨carrier,direction,composition,condition,path,aggregation,record,extension⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk carrier direction composition condition path aggregation record extension =>
    have hcarrier : carrier ∈ [Carrier.rejected,Carrier.admitted] := by
      cases carrier <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hdirection : direction ∈ [Direction.rejected,Direction.admitted] := by
      cases direction <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcomposition : composition ∈ [Composition.rejected,Composition.admitted] := by
      cases composition <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcondition : condition ∈ [Condition.rejected,Condition.admitted] := by
      cases condition <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hpath : path ∈ [Path.rejected,Path.admitted] := by
      cases path <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have haggregation : aggregation ∈ [Aggregation.rejected,Aggregation.admitted] := by
      cases aggregation <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hrecord : record ∈ [Record.rejected,Record.admitted] := by
      cases record <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hextension : extension ∈ [Extension.rejected,Extension.admitted] := by
      cases extension <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ carrier _ hcarrier
    apply CommonRefinement.memFlatMap _ _ direction _ hdirection
    apply CommonRefinement.memFlatMap _ _ composition _ hcomposition
    apply CommonRefinement.memFlatMap _ _ condition _ hcondition
    apply CommonRefinement.memFlatMap _ _ path _ hpath
    apply CommonRefinement.memFlatMap _ _ aggregation _ haggregation
    apply CommonRefinement.memFlatMap _ _ record _ hrecord
    exact Count.TraceDerivation.memMap _ extension _ hextension

theorem sourceDecisionBlock0000 (path : Path) (aggregation : Aggregation) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,path,aggregation,record,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,path,aggregation,record,extension⟩ := by
 cases path <;> cases aggregation <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock0001 (path : Path) (aggregation : Aggregation) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,path,aggregation,record,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,path,aggregation,record,extension⟩ := by
 cases path <;> cases aggregation <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock0010 (path : Path) (aggregation : Aggregation) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,path,aggregation,record,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,path,aggregation,record,extension⟩ := by
 cases path <;> cases aggregation <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock0011 (path : Path) (aggregation : Aggregation) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,path,aggregation,record,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,path,aggregation,record,extension⟩ := by
 cases path <;> cases aggregation <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock0100 (path : Path) (aggregation : Aggregation) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,path,aggregation,record,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,path,aggregation,record,extension⟩ := by
 cases path <;> cases aggregation <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock0101 (path : Path) (aggregation : Aggregation) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,path,aggregation,record,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,path,aggregation,record,extension⟩ := by
 cases path <;> cases aggregation <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock0110 (path : Path) (aggregation : Aggregation) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,path,aggregation,record,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,path,aggregation,record,extension⟩ := by
 cases path <;> cases aggregation <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock0111 (path : Path) (aggregation : Aggregation) (record : Record) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,path,aggregation,record,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,path,aggregation,record,extension⟩ := by
 cases path <;> cases aggregation <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1000 (path : Path) (aggregation : Aggregation) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,path,aggregation,record,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,path,aggregation,record,extension⟩ := by
 cases path <;> cases aggregation <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1001 (path : Path) (aggregation : Aggregation) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,path,aggregation,record,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,path,aggregation,record,extension⟩ := by
 cases path <;> cases aggregation <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1010 (path : Path) (aggregation : Aggregation) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,path,aggregation,record,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,path,aggregation,record,extension⟩ := by
 cases path <;> cases aggregation <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1011 (path : Path) (aggregation : Aggregation) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,path,aggregation,record,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,path,aggregation,record,extension⟩ := by
 cases path <;> cases aggregation <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1100 (path : Path) (aggregation : Aggregation) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,path,aggregation,record,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,path,aggregation,record,extension⟩ := by
 cases path <;> cases aggregation <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1101 (path : Path) (aggregation : Aggregation) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,path,aggregation,record,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,path,aggregation,record,extension⟩ := by
 cases path <;> cases aggregation <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1110 (path : Path) (aggregation : Aggregation) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,path,aggregation,record,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,path,aggregation,record,extension⟩ := by
 cases path <;> cases aggregation <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionBlock1111 (path : Path) (aggregation : Aggregation) (record : Record) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,path,aggregation,record,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,path,aggregation,record,extension⟩ := by
 cases path <;> cases aggregation <;> cases record <;> cases extension <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk carrier direction composition condition path aggregation record extension =>
  cases carrier <;> cases direction <;> cases composition <;> cases condition
  · exact sourceDecisionBlock0000 path aggregation record extension
  · exact sourceDecisionBlock0001 path aggregation record extension
  · exact sourceDecisionBlock0010 path aggregation record extension
  · exact sourceDecisionBlock0011 path aggregation record extension
  · exact sourceDecisionBlock0100 path aggregation record extension
  · exact sourceDecisionBlock0101 path aggregation record extension
  · exact sourceDecisionBlock0110 path aggregation record extension
  · exact sourceDecisionBlock0111 path aggregation record extension
  · exact sourceDecisionBlock1000 path aggregation record extension
  · exact sourceDecisionBlock1001 path aggregation record extension
  · exact sourceDecisionBlock1010 path aggregation record extension
  · exact sourceDecisionBlock1011 path aggregation record extension
  · exact sourceDecisionBlock1100 path aggregation record extension
  · exact sourceDecisionBlock1101 path aggregation record extension
  · exact sourceDecisionBlock1110 path aggregation record extension
  · exact sourceDecisionBlock1111 path aggregation record extension

theorem carrierCriterion (value : Carrier) : SFT.Host.Text.equal (carrierName value) "complete-species-resolved-carrier-vector" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem directionCriterion (value : Direction) : SFT.Host.Text.equal (directionName value) "held-species-transport-direction" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem compositionCriterion (value : Composition) : SFT.Host.Text.equal (compositionName value) "complete-held-electrolyte-composition" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem conditionCriterion (value : Condition) : SFT.Host.Text.equal (conditionName value) "one-common-held-condition" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem pathCriterion (value : Path) : SFT.Host.Text.equal (pathName value) "finite-held-path-resource-account" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem aggregationCriterion (value : Aggregation) : SFT.Host.Text.equal (aggregationName value) "exact-sum-of-species-responses" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem recordCriterion (value : Record) : SFT.Host.Text.equal (recordName value) "complete-traceable-conductivity-vector" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem extensionCriterion (value : Extension) : SFT.Host.Text.equal (extensionName value) "positive-species-successor-increases-response" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [carrierCriterion, directionCriterion, compositionCriterion, conditionCriterion, pathCriterion, aggregationCriterion, recordCriterion, extensionCriterion]
  cases c with
  | mk carrier direction composition condition path aggregation record extension =>
    cases carrier <;> cases direction <;> cases composition <;> cases condition <;> cases path <;> cases aggregation <;> cases record <;> cases extension
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.carrier = .admitted ∧ c.direction = .admitted ∧ c.composition = .admitted ∧ c.condition = .admitted ∧ c.path = .admitted ∧ c.aggregation = .admitted ∧ c.record = .admitted ∧ c.extension = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk carrier direction composition condition path aggregation record extension =>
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

theorem direction_rejected_rejected (c : Candidate) (h : c.direction = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.direction eq
    rw [h] at field
    cases field

theorem composition_rejected_rejected (c : Candidate) (h : c.composition = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.composition eq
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

theorem path_rejected_rejected (c : Candidate) (h : c.path = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.path eq
    rw [h] at field
    cases field

theorem aggregation_rejected_rejected (c : Candidate) (h : c.aggregation = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.aggregation eq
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

theorem extension_rejected_rejected (c : Candidate) (h : c.extension = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.extension eq
    rw [h] at field
    cases field

end SFT.Chemistry.IonicConductivityGrammar
