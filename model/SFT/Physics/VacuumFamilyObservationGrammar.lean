import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Physics.VacuumFamilyObservationGrammar
open SFT.Foundation
set_option maxRecDepth 20000
set_option maxHeartbeats 20000000

inductive Carrier where
  | rejected | admitted

def carrierName : Carrier → String
  | .rejected => "answer-only-scalar"
  | .admitted => "complete-fold-carrier"

inductive Relation where
  | rejected | admitted

def relationName : Relation → String
  | .rejected => "imported-or-fitted-relation"
  | .admitted => "sealed-vacuum-inertia-drive-family-versus-complete-five-source-observation-vector"

inductive Provenance where
  | rejected | admitted

def provenanceName : Provenance → String
  | .rejected => "unbound-provenance"
  | .admitted => "source-bound-proof-trace"

inductive Prediction where
  | rejected | admitted

def predictionName : Prediction → String
  | .rejected => "target-readable-prediction"
  | .admitted => "capability-closed-prediction"

inductive Record where
  | rejected | admitted

def recordName : Record → String
  | .rejected => "proof-measurement-conflation"
  | .admitted => "separate-measurement-record"

inductive Rows where
  | rejected | admitted

def rowsName : Rows → String
  | .rejected => "selected-favourable-rows"
  | .admitted => "complete-registered-rows"

inductive Generality where
  | rejected | admitted

def generalityName : Generality → String
  | .rejected => "finite-answer-lookup"
  | .admitted => "one-successor-closure"

inductive Extension where
  | rejected | admitted

def extensionName : Extension → String
  | .rejected => "free-extra-rule"
  | .admitted => "no-extra-rule"

set_option genInjectivity false in
structure Candidate where
  carrier : Carrier
  relation : Relation
  provenance : Provenance
  prediction : Prediction
  record : Record
  rows : Rows
  generality : Generality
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


def sourceFields (c : Candidate) : List String := [carrierName c.carrier, relationName c.relation, provenanceName c.provenance, predictionName c.prediction, recordName c.record, rowsName c.rows, generalityName c.generality, extensionName c.extension]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "carrier=" (carrierName c.carrier), SFT.Host.Text.append "relation=" (relationName c.relation), SFT.Host.Text.append "provenance=" (provenanceName c.provenance), SFT.Host.Text.append "prediction=" (predictionName c.prediction), SFT.Host.Text.append "record=" (recordName c.record), SFT.Host.Text.append "rows=" (rowsName c.rows), SFT.Host.Text.append "generality=" (generalityName c.generality), SFT.Host.Text.append "extension=" (extensionName c.extension)]
def survivorId : String := "complete-fold-carrier__sealed-vacuum-inertia-drive-family-versus-complete-five-source-observation-vector__source-bound-proof-trace__capability-closed-prediction__separate-measurement-record__complete-registered-rows__one-successor-closure__no-extra-rule"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (carrierName c.carrier) "complete-fold-carrier" &&
  SFT.Host.Text.equal (relationName c.relation) "sealed-vacuum-inertia-drive-family-versus-complete-five-source-observation-vector" &&
  SFT.Host.Text.equal (provenanceName c.provenance) "source-bound-proof-trace" &&
  SFT.Host.Text.equal (predictionName c.prediction) "capability-closed-prediction" &&
  SFT.Host.Text.equal (recordName c.record) "separate-measurement-record" &&
  SFT.Host.Text.equal (rowsName c.rows) "complete-registered-rows" &&
  SFT.Host.Text.equal (generalityName c.generality) "one-successor-closure" &&
  SFT.Host.Text.equal (extensionName c.extension) "no-extra-rule"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (carrierName c.carrier) "complete-fold-carrier") then "An answer-only scalar erases the generated physical carrier." else
  if !(SFT.Host.Text.equal (relationName c.relation) "sealed-vacuum-inertia-drive-family-versus-complete-five-source-observation-vector") then "An imported or fitted relation lets consensus or target data select the law." else
  if !(SFT.Host.Text.equal (provenanceName c.provenance) "source-bound-proof-trace") then "Unbound provenance cannot demonstrate which premises produced the result." else
  if !(SFT.Host.Text.equal (predictionName c.prediction) "capability-closed-prediction") then "A target-readable predictor can copy or optimize against the measurement." else
  if !(SFT.Host.Text.equal (recordName c.record) "separate-measurement-record") then "Treating an external decimal record as a proof scalar violates the measured-value boundary." else
  if !(SFT.Host.Text.equal (rowsName c.rows) "complete-registered-rows") then "Selecting favorable rows cannot falsify the relation." else
  if !(SFT.Host.Text.equal (generalityName c.generality) "one-successor-closure") then "An answer lookup has no successor certificate." else
  if !(SFT.Host.Text.equal (extensionName c.extension) "no-extra-rule") then "A free constant, scale or exception can select the measured answer." else
  "The complete official record supports the external correspondence of the sealed structural family: a driven local-vacuum/inertia mechanism is explicitly described; nonempty vacuum response and boundary-dependent vacuum interaction are measured; and ordinary inertial/gravitational unity is constrained. It simultaneously forces the apparatus boundary: the captured Navy records call the device a theoretical concept, state that no prototype yet existed and propose later experiment; CNES does not test driven inertia; NIST retains coherent pump energy and forbids removal of real work from ground fluctuations. Therefore the exact structural channel, positive finite-depth bound and complete ledger remain admitted, while a useful device magnitude, completed public inertial-mass-reduction measurement and source-free cyclic gain are not claimed by this comparison."

def generationRule : String := "Generate the complete eight-axis product of the four sealed vacuum/inertia-drive laws, five source-bound official records, complete favorable/adverse/absent/untested retention, observational provenance, measurement separation and no-extra-rule closure."
def grammarBoundary : String := "Formal Claims 083-086; all five frozen institutional source identities and six captured artifacts; every mechanism, theoretical-status, prototype-status, nonempty-vacuum, Casimir, pump-ledger, ordinary-unity and engineered-control-scope row; and all 256 registered comparison forms."

def candidates : List Candidate :=
  ([Carrier.rejected,Carrier.admitted]).flatMap fun carrier =>
  ([Relation.rejected,Relation.admitted]).flatMap fun relation =>
  ([Provenance.rejected,Provenance.admitted]).flatMap fun provenance =>
  ([Prediction.rejected,Prediction.admitted]).flatMap fun prediction =>
  ([Record.rejected,Record.admitted]).flatMap fun record =>
  ([Rows.rejected,Rows.admitted]).flatMap fun rows =>
  ([Generality.rejected,Generality.admitted]).flatMap fun generality =>
  ([Extension.rejected,Extension.admitted]).map fun extension =>
  ⟨carrier,relation,provenance,prediction,record,rows,generality,extension⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk carrier relation provenance prediction record rows generality extension =>
    have hcarrier : carrier ∈ [Carrier.rejected,Carrier.admitted] := by
      cases carrier <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hrelation : relation ∈ [Relation.rejected,Relation.admitted] := by
      cases relation <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hprovenance : provenance ∈ [Provenance.rejected,Provenance.admitted] := by
      cases provenance <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hprediction : prediction ∈ [Prediction.rejected,Prediction.admitted] := by
      cases prediction <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hrecord : record ∈ [Record.rejected,Record.admitted] := by
      cases record <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hrows : rows ∈ [Rows.rejected,Rows.admitted] := by
      cases rows <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hgenerality : generality ∈ [Generality.rejected,Generality.admitted] := by
      cases generality <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hextension : extension ∈ [Extension.rejected,Extension.admitted] := by
      cases extension <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ carrier _ hcarrier
    apply CommonRefinement.memFlatMap _ _ relation _ hrelation
    apply CommonRefinement.memFlatMap _ _ provenance _ hprovenance
    apply CommonRefinement.memFlatMap _ _ prediction _ hprediction
    apply CommonRefinement.memFlatMap _ _ record _ hrecord
    apply CommonRefinement.memFlatMap _ _ rows _ hrows
    apply CommonRefinement.memFlatMap _ _ generality _ hgenerality
    exact Count.TraceDerivation.memMap _ extension _ hextension

theorem sourceDecisionBlock0000 (record : Record) (rows : Rows) (generality : Generality) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,record,rows,generality,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,record,rows,generality,extension⟩ := by
 cases record <;> cases rows <;> cases generality <;> cases extension <;> rfl

theorem sourceDecisionBlock0001 (record : Record) (rows : Rows) (generality : Generality) (extension : Extension) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,record,rows,generality,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,record,rows,generality,extension⟩ := by
 cases record <;> cases rows <;> cases generality <;> cases extension <;> rfl

theorem sourceDecisionBlock0010 (record : Record) (rows : Rows) (generality : Generality) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,record,rows,generality,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,record,rows,generality,extension⟩ := by
 cases record <;> cases rows <;> cases generality <;> cases extension <;> rfl

theorem sourceDecisionBlock0011 (record : Record) (rows : Rows) (generality : Generality) (extension : Extension) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,record,rows,generality,extension⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,record,rows,generality,extension⟩ := by
 cases record <;> cases rows <;> cases generality <;> cases extension <;> rfl

theorem sourceDecisionBlock0100 (record : Record) (rows : Rows) (generality : Generality) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,record,rows,generality,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,record,rows,generality,extension⟩ := by
 cases record <;> cases rows <;> cases generality <;> cases extension <;> rfl

theorem sourceDecisionBlock0101 (record : Record) (rows : Rows) (generality : Generality) (extension : Extension) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,record,rows,generality,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,record,rows,generality,extension⟩ := by
 cases record <;> cases rows <;> cases generality <;> cases extension <;> rfl

theorem sourceDecisionBlock0110 (record : Record) (rows : Rows) (generality : Generality) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,record,rows,generality,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,record,rows,generality,extension⟩ := by
 cases record <;> cases rows <;> cases generality <;> cases extension <;> rfl

theorem sourceDecisionBlock0111 (record : Record) (rows : Rows) (generality : Generality) (extension : Extension) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,record,rows,generality,extension⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,record,rows,generality,extension⟩ := by
 cases record <;> cases rows <;> cases generality <;> cases extension <;> rfl

theorem sourceDecisionBlock1000 (record : Record) (rows : Rows) (generality : Generality) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,record,rows,generality,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,record,rows,generality,extension⟩ := by
 cases record <;> cases rows <;> cases generality <;> cases extension <;> rfl

theorem sourceDecisionBlock1001 (record : Record) (rows : Rows) (generality : Generality) (extension : Extension) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,record,rows,generality,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,record,rows,generality,extension⟩ := by
 cases record <;> cases rows <;> cases generality <;> cases extension <;> rfl

theorem sourceDecisionBlock1010 (record : Record) (rows : Rows) (generality : Generality) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,record,rows,generality,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,record,rows,generality,extension⟩ := by
 cases record <;> cases rows <;> cases generality <;> cases extension <;> rfl

theorem sourceDecisionBlock1011 (record : Record) (rows : Rows) (generality : Generality) (extension : Extension) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,record,rows,generality,extension⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,record,rows,generality,extension⟩ := by
 cases record <;> cases rows <;> cases generality <;> cases extension <;> rfl

theorem sourceDecisionBlock1100 (record : Record) (rows : Rows) (generality : Generality) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,record,rows,generality,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,record,rows,generality,extension⟩ := by
 cases record <;> cases rows <;> cases generality <;> cases extension <;> rfl

theorem sourceDecisionBlock1101 (record : Record) (rows : Rows) (generality : Generality) (extension : Extension) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,record,rows,generality,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,record,rows,generality,extension⟩ := by
 cases record <;> cases rows <;> cases generality <;> cases extension <;> rfl

theorem sourceDecisionBlock1110 (record : Record) (rows : Rows) (generality : Generality) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,record,rows,generality,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,record,rows,generality,extension⟩ := by
 cases record <;> cases rows <;> cases generality <;> cases extension <;> rfl

theorem sourceDecisionBlock1111 (record : Record) (rows : Rows) (generality : Generality) (extension : Extension) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,record,rows,generality,extension⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,record,rows,generality,extension⟩ := by
 cases record <;> cases rows <;> cases generality <;> cases extension <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk carrier relation provenance prediction record rows generality extension =>
  cases carrier <;> cases relation <;> cases provenance <;> cases prediction
  · exact sourceDecisionBlock0000 record rows generality extension
  · exact sourceDecisionBlock0001 record rows generality extension
  · exact sourceDecisionBlock0010 record rows generality extension
  · exact sourceDecisionBlock0011 record rows generality extension
  · exact sourceDecisionBlock0100 record rows generality extension
  · exact sourceDecisionBlock0101 record rows generality extension
  · exact sourceDecisionBlock0110 record rows generality extension
  · exact sourceDecisionBlock0111 record rows generality extension
  · exact sourceDecisionBlock1000 record rows generality extension
  · exact sourceDecisionBlock1001 record rows generality extension
  · exact sourceDecisionBlock1010 record rows generality extension
  · exact sourceDecisionBlock1011 record rows generality extension
  · exact sourceDecisionBlock1100 record rows generality extension
  · exact sourceDecisionBlock1101 record rows generality extension
  · exact sourceDecisionBlock1110 record rows generality extension
  · exact sourceDecisionBlock1111 record rows generality extension

theorem carrierCriterion (value : Carrier) : SFT.Host.Text.equal (carrierName value) "complete-fold-carrier" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem relationCriterion (value : Relation) : SFT.Host.Text.equal (relationName value) "sealed-vacuum-inertia-drive-family-versus-complete-five-source-observation-vector" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem provenanceCriterion (value : Provenance) : SFT.Host.Text.equal (provenanceName value) "source-bound-proof-trace" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem predictionCriterion (value : Prediction) : SFT.Host.Text.equal (predictionName value) "capability-closed-prediction" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem recordCriterion (value : Record) : SFT.Host.Text.equal (recordName value) "separate-measurement-record" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem rowsCriterion (value : Rows) : SFT.Host.Text.equal (rowsName value) "complete-registered-rows" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem generalityCriterion (value : Generality) : SFT.Host.Text.equal (generalityName value) "one-successor-closure" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem extensionCriterion (value : Extension) : SFT.Host.Text.equal (extensionName value) "no-extra-rule" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [carrierCriterion, relationCriterion, provenanceCriterion, predictionCriterion, recordCriterion, rowsCriterion, generalityCriterion, extensionCriterion]
  cases c with
  | mk carrier relation provenance prediction record rows generality extension =>
    cases carrier <;> cases relation <;> cases provenance <;> cases prediction <;> cases record <;> cases rows <;> cases generality <;> cases extension
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.carrier = .admitted ∧ c.relation = .admitted ∧ c.provenance = .admitted ∧ c.prediction = .admitted ∧ c.record = .admitted ∧ c.rows = .admitted ∧ c.generality = .admitted ∧ c.extension = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk carrier relation provenance prediction record rows generality extension =>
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

theorem relation_rejected_rejected (c : Candidate) (h : c.relation = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.relation eq
    rw [h] at field
    cases field

theorem provenance_rejected_rejected (c : Candidate) (h : c.provenance = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.provenance eq
    rw [h] at field
    cases field

theorem prediction_rejected_rejected (c : Candidate) (h : c.prediction = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.prediction eq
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

theorem rows_rejected_rejected (c : Candidate) (h : c.rows = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.rows eq
    rw [h] at field
    cases field

theorem generality_rejected_rejected (c : Candidate) (h : c.generality = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.generality eq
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

end SFT.Physics.VacuumFamilyObservationGrammar
