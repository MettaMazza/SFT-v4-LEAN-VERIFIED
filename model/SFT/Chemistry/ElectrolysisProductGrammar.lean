import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.ElectrolysisProductGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Custody where
  | rejected | admitted

def custodyName : Custody → String
  | .rejected => "mass-answer-only"
  | .admitted => "complete-process-electrode-product-custody"

inductive Charge where
  | rejected | admitted

def chargeName : Charge → String
  | .rejected => "continuous-charge-premise"
  | .admitted => "positive-counted-transfer-occurrences"

inductive Stoichiometry where
  | rejected | admitted

def stoichiometryName : Stoichiometry → String
  | .rejected => "empirical-equivalent-factor"
  | .admitted => "positive-carriers-per-product-occurrence"

inductive Amount where
  | rejected | admitted

def amountName : Amount → String
  | .rejected => "rounded-product-count"
  | .admitted => "exact-carrier-to-product-ratio"

inductive Remainder where
  | rejected | admitted

def remainderName : Remainder → String
  | .rejected => "discarded-incomplete-product"
  | .admitted => "complete-products-plus-held-remainder"

inductive Absence where
  | rejected | admitted

def absenceName : Absence → String
  | .rejected => "numerical-zero-product"
  | .admitted => "structural-EmptyOne-no-complete-product"

inductive Record where
  | rejected | admitted

def recordName : Record → String
  | .rejected => "selected-coulometer-result"
  | .admitted => "complete-charge-product-amount-vector"

inductive Composition where
  | rejected | admitted

def compositionName : Composition → String
  | .rejected => "batch-specific-conversion"
  | .admitted => "like-batches-compose-by-counted-addition"

set_option genInjectivity false in
structure Candidate where
  custody : Custody
  charge : Charge
  stoichiometry : Stoichiometry
  amount : Amount
  remainder : Remainder
  absence : Absence
  record : Record
  composition : Composition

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


def sourceFields (c : Candidate) : List String := [custodyName c.custody, chargeName c.charge, stoichiometryName c.stoichiometry, amountName c.amount, remainderName c.remainder, absenceName c.absence, recordName c.record, compositionName c.composition]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "custody=" (custodyName c.custody), SFT.Host.Text.append "charge=" (chargeName c.charge), SFT.Host.Text.append "stoichiometry=" (stoichiometryName c.stoichiometry), SFT.Host.Text.append "amount=" (amountName c.amount), SFT.Host.Text.append "remainder=" (remainderName c.remainder), SFT.Host.Text.append "absence=" (absenceName c.absence), SFT.Host.Text.append "record=" (recordName c.record), SFT.Host.Text.append "composition=" (compositionName c.composition)]
def survivorId : String := "complete-process-electrode-product-custody__positive-counted-transfer-occurrences__positive-carriers-per-product-occurrence__exact-carrier-to-product-ratio__complete-products-plus-held-remainder__structural-EmptyOne-no-complete-product__complete-charge-product-amount-vector__like-batches-compose-by-counted-addition"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (custodyName c.custody) "complete-process-electrode-product-custody" &&
  SFT.Host.Text.equal (chargeName c.charge) "positive-counted-transfer-occurrences" &&
  SFT.Host.Text.equal (stoichiometryName c.stoichiometry) "positive-carriers-per-product-occurrence" &&
  SFT.Host.Text.equal (amountName c.amount) "exact-carrier-to-product-ratio" &&
  SFT.Host.Text.equal (remainderName c.remainder) "complete-products-plus-held-remainder" &&
  SFT.Host.Text.equal (absenceName c.absence) "structural-EmptyOne-no-complete-product" &&
  SFT.Host.Text.equal (recordName c.record) "complete-charge-product-amount-vector" &&
  SFT.Host.Text.equal (compositionName c.composition) "like-batches-compose-by-counted-addition"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (custodyName c.custody) "complete-process-electrode-product-custody") then "A mass answer loses electrolysis identity and path." else
  if !(SFT.Host.Text.equal (chargeName c.charge) "positive-counted-transfer-occurrences") then "A continuum charge does not expose transferred distinctions." else
  if !(SFT.Host.Text.equal (stoichiometryName c.stoichiometry) "positive-carriers-per-product-occurrence") then "A fitted equivalent factor does not retain carrier demand." else
  if !(SFT.Host.Text.equal (amountName c.amount) "exact-carrier-to-product-ratio") then "Rounding destroys exact carrier custody." else
  if !(SFT.Host.Text.equal (remainderName c.remainder) "complete-products-plus-held-remainder") then "Discarding a remainder loses transferred distinctions." else
  if !(SFT.Host.Text.equal (absenceName c.absence) "structural-EmptyOne-no-complete-product") then "Numerical zero is not a native product magnitude." else
  if !(SFT.Host.Text.equal (recordName c.record) "complete-charge-product-amount-vector") then "A selected mass-per-charge value can hide experimental corrections." else
  if !(SFT.Host.Text.equal (compositionName c.composition) "like-batches-compose-by-counted-addition") then "A batch-specific rule adds an unforced parameter." else
  "complete-process-electrode-product-custody__positive-counted-transfer-occurrences__positive-carriers-per-product-occurrence__exact-carrier-to-product-ratio__complete-products-plus-held-remainder__structural-EmptyOne-no-complete-product__complete-charge-product-amount-vector__like-batches-compose-by-counted-addition"

def generationRule : String := "Generate the literal product of eight registered electrolysis-product decisions."
def grammarBoundary : String := "Eight dimensions exhaust custody, charge, stoichiometry, amount, remainder, absence, record and composition."

def candidates : List Candidate :=
  ([Custody.rejected,Custody.admitted]).flatMap fun custody =>
  ([Charge.rejected,Charge.admitted]).flatMap fun charge =>
  ([Stoichiometry.rejected,Stoichiometry.admitted]).flatMap fun stoichiometry =>
  ([Amount.rejected,Amount.admitted]).flatMap fun amount =>
  ([Remainder.rejected,Remainder.admitted]).flatMap fun remainder =>
  ([Absence.rejected,Absence.admitted]).flatMap fun absence =>
  ([Record.rejected,Record.admitted]).flatMap fun record =>
  ([Composition.rejected,Composition.admitted]).map fun composition =>
  ⟨custody,charge,stoichiometry,amount,remainder,absence,record,composition⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk custody charge stoichiometry amount remainder absence record composition =>
    have hcustody : custody ∈ [Custody.rejected,Custody.admitted] := by
      cases custody <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcharge : charge ∈ [Charge.rejected,Charge.admitted] := by
      cases charge <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hstoichiometry : stoichiometry ∈ [Stoichiometry.rejected,Stoichiometry.admitted] := by
      cases stoichiometry <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hamount : amount ∈ [Amount.rejected,Amount.admitted] := by
      cases amount <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hremainder : remainder ∈ [Remainder.rejected,Remainder.admitted] := by
      cases remainder <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have habsence : absence ∈ [Absence.rejected,Absence.admitted] := by
      cases absence <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hrecord : record ∈ [Record.rejected,Record.admitted] := by
      cases record <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcomposition : composition ∈ [Composition.rejected,Composition.admitted] := by
      cases composition <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ custody _ hcustody
    apply CommonRefinement.memFlatMap _ _ charge _ hcharge
    apply CommonRefinement.memFlatMap _ _ stoichiometry _ hstoichiometry
    apply CommonRefinement.memFlatMap _ _ amount _ hamount
    apply CommonRefinement.memFlatMap _ _ remainder _ hremainder
    apply CommonRefinement.memFlatMap _ _ absence _ habsence
    apply CommonRefinement.memFlatMap _ _ record _ hrecord
    exact Count.TraceDerivation.memMap _ composition _ hcomposition

theorem sourceDecisionBlock0000 (remainder : Remainder) (absence : Absence) (record : Record) (composition : Composition) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,remainder,absence,record,composition⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,remainder,absence,record,composition⟩ := by
 cases remainder <;> cases absence <;> cases record <;> cases composition <;> rfl

theorem sourceDecisionBlock0001 (remainder : Remainder) (absence : Absence) (record : Record) (composition : Composition) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,remainder,absence,record,composition⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,remainder,absence,record,composition⟩ := by
 cases remainder <;> cases absence <;> cases record <;> cases composition <;> rfl

theorem sourceDecisionBlock0010 (remainder : Remainder) (absence : Absence) (record : Record) (composition : Composition) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,remainder,absence,record,composition⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,remainder,absence,record,composition⟩ := by
 cases remainder <;> cases absence <;> cases record <;> cases composition <;> rfl

theorem sourceDecisionBlock0011 (remainder : Remainder) (absence : Absence) (record : Record) (composition : Composition) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,remainder,absence,record,composition⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,remainder,absence,record,composition⟩ := by
 cases remainder <;> cases absence <;> cases record <;> cases composition <;> rfl

theorem sourceDecisionBlock0100 (remainder : Remainder) (absence : Absence) (record : Record) (composition : Composition) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,remainder,absence,record,composition⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,remainder,absence,record,composition⟩ := by
 cases remainder <;> cases absence <;> cases record <;> cases composition <;> rfl

theorem sourceDecisionBlock0101 (remainder : Remainder) (absence : Absence) (record : Record) (composition : Composition) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,remainder,absence,record,composition⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,remainder,absence,record,composition⟩ := by
 cases remainder <;> cases absence <;> cases record <;> cases composition <;> rfl

theorem sourceDecisionBlock0110 (remainder : Remainder) (absence : Absence) (record : Record) (composition : Composition) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,remainder,absence,record,composition⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,remainder,absence,record,composition⟩ := by
 cases remainder <;> cases absence <;> cases record <;> cases composition <;> rfl

theorem sourceDecisionBlock0111 (remainder : Remainder) (absence : Absence) (record : Record) (composition : Composition) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,remainder,absence,record,composition⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,remainder,absence,record,composition⟩ := by
 cases remainder <;> cases absence <;> cases record <;> cases composition <;> rfl

theorem sourceDecisionBlock1000 (remainder : Remainder) (absence : Absence) (record : Record) (composition : Composition) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,remainder,absence,record,composition⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,remainder,absence,record,composition⟩ := by
 cases remainder <;> cases absence <;> cases record <;> cases composition <;> rfl

theorem sourceDecisionBlock1001 (remainder : Remainder) (absence : Absence) (record : Record) (composition : Composition) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,remainder,absence,record,composition⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,remainder,absence,record,composition⟩ := by
 cases remainder <;> cases absence <;> cases record <;> cases composition <;> rfl

theorem sourceDecisionBlock1010 (remainder : Remainder) (absence : Absence) (record : Record) (composition : Composition) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,remainder,absence,record,composition⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,remainder,absence,record,composition⟩ := by
 cases remainder <;> cases absence <;> cases record <;> cases composition <;> rfl

theorem sourceDecisionBlock1011 (remainder : Remainder) (absence : Absence) (record : Record) (composition : Composition) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,remainder,absence,record,composition⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,remainder,absence,record,composition⟩ := by
 cases remainder <;> cases absence <;> cases record <;> cases composition <;> rfl

theorem sourceDecisionBlock1100 (remainder : Remainder) (absence : Absence) (record : Record) (composition : Composition) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,remainder,absence,record,composition⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,remainder,absence,record,composition⟩ := by
 cases remainder <;> cases absence <;> cases record <;> cases composition <;> rfl

theorem sourceDecisionBlock1101 (remainder : Remainder) (absence : Absence) (record : Record) (composition : Composition) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,remainder,absence,record,composition⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,remainder,absence,record,composition⟩ := by
 cases remainder <;> cases absence <;> cases record <;> cases composition <;> rfl

theorem sourceDecisionBlock1110 (remainder : Remainder) (absence : Absence) (record : Record) (composition : Composition) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,remainder,absence,record,composition⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,remainder,absence,record,composition⟩ := by
 cases remainder <;> cases absence <;> cases record <;> cases composition <;> rfl

theorem sourceDecisionBlock1111 (remainder : Remainder) (absence : Absence) (record : Record) (composition : Composition) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,remainder,absence,record,composition⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,remainder,absence,record,composition⟩ := by
 cases remainder <;> cases absence <;> cases record <;> cases composition <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk custody charge stoichiometry amount remainder absence record composition =>
  cases custody <;> cases charge <;> cases stoichiometry <;> cases amount
  · exact sourceDecisionBlock0000 remainder absence record composition
  · exact sourceDecisionBlock0001 remainder absence record composition
  · exact sourceDecisionBlock0010 remainder absence record composition
  · exact sourceDecisionBlock0011 remainder absence record composition
  · exact sourceDecisionBlock0100 remainder absence record composition
  · exact sourceDecisionBlock0101 remainder absence record composition
  · exact sourceDecisionBlock0110 remainder absence record composition
  · exact sourceDecisionBlock0111 remainder absence record composition
  · exact sourceDecisionBlock1000 remainder absence record composition
  · exact sourceDecisionBlock1001 remainder absence record composition
  · exact sourceDecisionBlock1010 remainder absence record composition
  · exact sourceDecisionBlock1011 remainder absence record composition
  · exact sourceDecisionBlock1100 remainder absence record composition
  · exact sourceDecisionBlock1101 remainder absence record composition
  · exact sourceDecisionBlock1110 remainder absence record composition
  · exact sourceDecisionBlock1111 remainder absence record composition

theorem custodyCriterion (value : Custody) : SFT.Host.Text.equal (custodyName value) "complete-process-electrode-product-custody" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem chargeCriterion (value : Charge) : SFT.Host.Text.equal (chargeName value) "positive-counted-transfer-occurrences" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem stoichiometryCriterion (value : Stoichiometry) : SFT.Host.Text.equal (stoichiometryName value) "positive-carriers-per-product-occurrence" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem amountCriterion (value : Amount) : SFT.Host.Text.equal (amountName value) "exact-carrier-to-product-ratio" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem remainderCriterion (value : Remainder) : SFT.Host.Text.equal (remainderName value) "complete-products-plus-held-remainder" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem absenceCriterion (value : Absence) : SFT.Host.Text.equal (absenceName value) "structural-EmptyOne-no-complete-product" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem recordCriterion (value : Record) : SFT.Host.Text.equal (recordName value) "complete-charge-product-amount-vector" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem compositionCriterion (value : Composition) : SFT.Host.Text.equal (compositionName value) "like-batches-compose-by-counted-addition" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [custodyCriterion, chargeCriterion, stoichiometryCriterion, amountCriterion, remainderCriterion, absenceCriterion, recordCriterion, compositionCriterion]
  cases c with
  | mk custody charge stoichiometry amount remainder absence record composition =>
    cases custody <;> cases charge <;> cases stoichiometry <;> cases amount <;> cases remainder <;> cases absence <;> cases record <;> cases composition
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.custody = .admitted ∧ c.charge = .admitted ∧ c.stoichiometry = .admitted ∧ c.amount = .admitted ∧ c.remainder = .admitted ∧ c.absence = .admitted ∧ c.record = .admitted ∧ c.composition = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk custody charge stoichiometry amount remainder absence record composition =>
      obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩ := h
      cases h0; cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7
      rfl

theorem custody_rejected_rejected (c : Candidate) (h : c.custody = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.custody eq
    rw [h] at field
    cases field

theorem charge_rejected_rejected (c : Candidate) (h : c.charge = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.charge eq
    rw [h] at field
    cases field

theorem stoichiometry_rejected_rejected (c : Candidate) (h : c.stoichiometry = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.stoichiometry eq
    rw [h] at field
    cases field

theorem amount_rejected_rejected (c : Candidate) (h : c.amount = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.amount eq
    rw [h] at field
    cases field

theorem remainder_rejected_rejected (c : Candidate) (h : c.remainder = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.remainder eq
    rw [h] at field
    cases field

theorem absence_rejected_rejected (c : Candidate) (h : c.absence = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.absence eq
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

theorem composition_rejected_rejected (c : Candidate) (h : c.composition = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.composition eq
    rw [h] at field
    cases field

end SFT.Chemistry.ElectrolysisProductGrammar
