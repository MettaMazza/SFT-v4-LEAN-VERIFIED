import SFT.Physics.StellarObservationWitnesses
import SFT.Foundation.CommonRefinement
namespace SFT.Physics.StellarObservationGrammar
open SFT.Foundation
set_option maxRecDepth 20000

inductive Carrier where
  | rejected | admitted

def carrierName : Carrier → String
  | .rejected => "answer-only-scalar"
  | .admitted => "complete-fold-carrier"

inductive Relation where
  | rejected | admitted

def relationName : Relation → String
  | .rejected => "imported-or-fitted-relation"
  | .admitted => "sealed-stellar-galactic-tidal-law-versus-complete-seven-source-record"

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
def survivorId : String := "complete-fold-carrier__sealed-stellar-galactic-tidal-law-versus-complete-seven-source-record__source-bound-proof-trace__capability-closed-prediction__separate-measurement-record__complete-registered-rows__one-successor-closure__no-extra-rule"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (carrierName c.carrier) "complete-fold-carrier" &&
  SFT.Host.Text.equal (relationName c.relation) "sealed-stellar-galactic-tidal-law-versus-complete-seven-source-record" &&
  SFT.Host.Text.equal (provenanceName c.provenance) "source-bound-proof-trace" &&
  SFT.Host.Text.equal (predictionName c.prediction) "capability-closed-prediction" &&
  SFT.Host.Text.equal (recordName c.record) "separate-measurement-record" &&
  SFT.Host.Text.equal (rowsName c.rows) "complete-registered-rows" &&
  SFT.Host.Text.equal (generalityName c.generality) "one-successor-closure" &&
  SFT.Host.Text.equal (extensionName c.extension) "no-extra-rule"

def decisionReason (c : Candidate) : String :=
  if SFT.Host.Text.equal (carrierName c.carrier) "answer-only-scalar" then "An answer-only scalar erases the generated physical carrier." else
  if SFT.Host.Text.equal (relationName c.relation) "imported-or-fitted-relation" then "An imported or fitted relation lets consensus or target data select the law." else
  if SFT.Host.Text.equal (provenanceName c.provenance) "unbound-provenance" then "Unbound provenance cannot demonstrate which premises produced the result." else
  if SFT.Host.Text.equal (predictionName c.prediction) "target-readable-prediction" then "A target-readable predictor can copy or optimize against the measurement." else
  if SFT.Host.Text.equal (recordName c.record) "proof-measurement-conflation" then "Treating an external decimal record as a proof scalar violates the measured-value boundary." else
  if SFT.Host.Text.equal (rowsName c.rows) "selected-favourable-rows" then "Selecting favorable rows cannot falsify the relation." else
  if SFT.Host.Text.equal (generalityName c.generality) "finite-answer-lookup" then "An answer lookup has no successor certificate." else
  if SFT.Host.Text.equal (extensionName c.extension) "free-extra-rule" then "A free constant, scale or exception can select the measured answer." else
  "The NASA solar record reports sound-speed and adiabatic-index inference at the 1/10000 precision order and density at 1/1000; its reference-model convective boundary 1427/2000 lies inside the observed 713/1000 +/- 1/1000 interval and is retained only as external structure evidence. The complete six stellar slopes are 507/250, 1143/250, 5743/1000, 4329/1000, 3967/1000 and 573/200 with their six reported uncertainties; the 3967/1000 row contains four and the 573/200 row contains three, while the other four do not and remain explicit. SPARC contributes all 175 galaxies. The 153-galaxy baryonic Tully-Fisher result is 77/20 +/- 9/100 with intrinsic scatter 3/50: its central interval excludes four, while the reported systematic interval [7/2,4] contains the sealed endpoint. The Bullet Cluster records an eight-sigma mass/plasma separation. The Moon records equal approximately-655-hour orbital and rotation periods. MESSENGER records Mercury's 29323073/500000 +/- 11/1000000 day rotation and experimentally verifies its 3:2 resonance, preserving the separately generated eccentric-resonance boundary."

def generationRule : String := "Generate the complete eight-axis product of sealed physical carrier, seven-source custody, solar structure, complete six-row stellar relation, complete galaxy vector, central-plus-systematic Tully-Fisher comparison, Moon-plus-Mercury tidal boundary and no-extra-rule."
def grammarBoundary : String := "The sealed Claim 067 receipt; every row from the seven immutable source snapshots; exact positive whole and fraction values; reported uncertainties and systematic intervals; all six stellar regimes; the complete SPARC population; the Bullet Cluster separation; the lunar 1:1 observation; the Mercury 3:2 boundary; and structural target denial before formal sealing."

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

set_option maxHeartbeats 20000000 in
theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
  cases c with
  | mk carrier relation provenance prediction record rows generality extension =>
    cases carrier <;> cases relation <;> cases provenance <;> cases prediction <;> cases record <;> cases rows <;> cases generality <;> cases extension
    all_goals rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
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

end SFT.Physics.StellarObservationGrammar
