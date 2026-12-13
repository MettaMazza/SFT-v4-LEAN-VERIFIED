import «work».PolymerNumberAverageCarrier2076
import SFT.Foundation.CommonRefinement
namespace SFT.Physics.PolymerNumberAverageGrammar
open SFT.Foundation
set_option maxRecDepth 20000

inductive Population where
  | rejected | admitted

def populationName : Population → String
  | .rejected => "selected-representative-chains"
  | .admitted => "complete-resolved-chain-population"

inductive Sizes where
  | rejected | admitted

def sizesName : Sizes → String
  | .rejected => "binned-or-rounded-sizes"
  | .admitted => "exact-positive-chain-sizes"

inductive Multiplicity where
  | rejected | admitted

def multiplicityName : Multiplicity → String
  | .rejected => "duplicate-carriers-collapsed"
  | .admitted => "positive-multiplicity-per-size"

inductive Numerator where
  | rejected | admitted

def numeratorName : Numerator → String
  | .rejected => "unweighted-size-total"
  | .admitted => "multiplicity-weighted-size-total"

inductive Denominator where
  | rejected | admitted

def denominatorName : Denominator → String
  | .rejected => "mass-total-denominator"
  | .admitted => "complete-chain-count-denominator"

inductive Arithmetic where
  | rejected | admitted

def arithmeticName : Arithmetic → String
  | .rejected => "floating-average"
  | .admitted => "exact-positive-rational-average"

inductive Scope where
  | rejected | admitted

def scopeName : Scope → String
  | .rejected => "unbounded-population-claim"
  | .admitted => "sample-and-method-boundary-retained"

inductive Certificate where
  | rejected | admitted

def certificateName : Certificate → String
  | .rejected => "mean-only-output"
  | .admitted => "all-rows-sums-ratio-and-boundary-trace"

structure Candidate where
  population : Population
  sizes : Sizes
  multiplicity : Multiplicity
  numerator : Numerator
  denominator : Denominator
  arithmetic : Arithmetic
  scope : Scope
  certificate : Certificate

def sourceFields (c : Candidate) : List String := [populationName c.population, sizesName c.sizes, multiplicityName c.multiplicity, numeratorName c.numerator, denominatorName c.denominator, arithmeticName c.arithmetic, scopeName c.scope, certificateName c.certificate]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "population=" (populationName c.population), SFT.Host.Text.append "sizes=" (sizesName c.sizes), SFT.Host.Text.append "multiplicity=" (multiplicityName c.multiplicity), SFT.Host.Text.append "numerator=" (numeratorName c.numerator), SFT.Host.Text.append "denominator=" (denominatorName c.denominator), SFT.Host.Text.append "arithmetic=" (arithmeticName c.arithmetic), SFT.Host.Text.append "scope=" (scopeName c.scope), SFT.Host.Text.append "certificate=" (certificateName c.certificate)]
def survivorId : String := "complete-resolved-chain-population__exact-positive-chain-sizes__positive-multiplicity-per-size__multiplicity-weighted-size-total__complete-chain-count-denominator__exact-positive-rational-average__sample-and-method-boundary-retained__all-rows-sums-ratio-and-boundary-trace"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (populationName c.population) "complete-resolved-chain-population" &&
  SFT.Host.Text.equal (sizesName c.sizes) "exact-positive-chain-sizes" &&
  SFT.Host.Text.equal (multiplicityName c.multiplicity) "positive-multiplicity-per-size" &&
  SFT.Host.Text.equal (numeratorName c.numerator) "multiplicity-weighted-size-total" &&
  SFT.Host.Text.equal (denominatorName c.denominator) "complete-chain-count-denominator" &&
  SFT.Host.Text.equal (arithmeticName c.arithmetic) "exact-positive-rational-average" &&
  SFT.Host.Text.equal (scopeName c.scope) "sample-and-method-boundary-retained" &&
  SFT.Host.Text.equal (certificateName c.certificate) "all-rows-sums-ratio-and-boundary-trace"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (populationName c.population) "complete-resolved-chain-population") then "selected-representative-chains closes a distinction required by population." else
  if !(SFT.Host.Text.equal (sizesName c.sizes) "exact-positive-chain-sizes") then "binned-or-rounded-sizes closes a distinction required by sizes." else
  if !(SFT.Host.Text.equal (multiplicityName c.multiplicity) "positive-multiplicity-per-size") then "duplicate-carriers-collapsed closes a distinction required by multiplicity." else
  if !(SFT.Host.Text.equal (numeratorName c.numerator) "multiplicity-weighted-size-total") then "unweighted-size-total closes a distinction required by numerator." else
  if !(SFT.Host.Text.equal (denominatorName c.denominator) "complete-chain-count-denominator") then "mass-total-denominator closes a distinction required by denominator." else
  if !(SFT.Host.Text.equal (arithmeticName c.arithmetic) "exact-positive-rational-average") then "floating-average closes a distinction required by arithmetic." else
  if !(SFT.Host.Text.equal (scopeName c.scope) "sample-and-method-boundary-retained") then "unbounded-population-claim closes a distinction required by scope." else
  if !(SFT.Host.Text.equal (certificateName c.certificate) "all-rows-sums-ratio-and-boundary-trace") then "mean-only-output closes a distinction required by certificate." else
  "complete-resolved-chain-population__exact-positive-chain-sizes__positive-multiplicity-per-size__multiplicity-weighted-size-total__complete-chain-count-denominator__exact-positive-rational-average__sample-and-method-boundary-retained__all-rows-sums-ratio-and-boundary-trace"

def generationRule : String := "Generate the literal product of the eight frozen POLY-002 decisions."
def grammarBoundary : String := "The eight POLY-002 dimensions exhaust the registered carrier, operation, boundary and certificate distinctions."

def candidates : List Candidate :=
  ([Population.rejected,Population.admitted]).flatMap fun population =>
  ([Sizes.rejected,Sizes.admitted]).flatMap fun sizes =>
  ([Multiplicity.rejected,Multiplicity.admitted]).flatMap fun multiplicity =>
  ([Numerator.rejected,Numerator.admitted]).flatMap fun numerator =>
  ([Denominator.rejected,Denominator.admitted]).flatMap fun denominator =>
  ([Arithmetic.rejected,Arithmetic.admitted]).flatMap fun arithmetic =>
  ([Scope.rejected,Scope.admitted]).flatMap fun scope =>
  ([Certificate.rejected,Certificate.admitted]).map fun certificate =>
  ⟨population,sizes,multiplicity,numerator,denominator,arithmetic,scope,certificate⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk population sizes multiplicity numerator denominator arithmetic scope certificate =>
    have hpopulation : population ∈ [Population.rejected,Population.admitted] := by
      cases population <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hsizes : sizes ∈ [Sizes.rejected,Sizes.admitted] := by
      cases sizes <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hmultiplicity : multiplicity ∈ [Multiplicity.rejected,Multiplicity.admitted] := by
      cases multiplicity <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hnumerator : numerator ∈ [Numerator.rejected,Numerator.admitted] := by
      cases numerator <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hdenominator : denominator ∈ [Denominator.rejected,Denominator.admitted] := by
      cases denominator <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have harithmetic : arithmetic ∈ [Arithmetic.rejected,Arithmetic.admitted] := by
      cases arithmetic <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hscope : scope ∈ [Scope.rejected,Scope.admitted] := by
      cases scope <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcertificate : certificate ∈ [Certificate.rejected,Certificate.admitted] := by
      cases certificate <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ population _ hpopulation
    apply CommonRefinement.memFlatMap _ _ sizes _ hsizes
    apply CommonRefinement.memFlatMap _ _ multiplicity _ hmultiplicity
    apply CommonRefinement.memFlatMap _ _ numerator _ hnumerator
    apply CommonRefinement.memFlatMap _ _ denominator _ hdenominator
    apply CommonRefinement.memFlatMap _ _ arithmetic _ harithmetic
    apply CommonRefinement.memFlatMap _ _ scope _ hscope
    exact Count.TraceDerivation.memMap _ extension _ hextension

set_option maxHeartbeats 20000000 in
theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
  cases c with
  | mk population sizes multiplicity numerator denominator arithmetic scope certificate =>
    cases population <;> cases sizes <;> cases multiplicity <;> cases numerator <;> cases denominator <;> cases arithmetic <;> cases scope <;> cases certificate
    all_goals rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  cases c with
  | mk population sizes multiplicity numerator denominator arithmetic scope certificate =>
    cases population <;> cases sizes <;> cases multiplicity <;> cases numerator <;> cases denominator <;> cases arithmetic <;> cases scope <;> cases certificate
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.population = .admitted ∧ c.sizes = .admitted ∧ c.multiplicity = .admitted ∧ c.numerator = .admitted ∧ c.denominator = .admitted ∧ c.arithmetic = .admitted ∧ c.scope = .admitted ∧ c.certificate = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk population sizes multiplicity numerator denominator arithmetic scope certificate =>
      obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩ := h
      cases h0; cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7
      rfl

theorem population_rejected_rejected (c : Candidate) (h : c.population = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.population eq
    rw [h] at field
    cases field

theorem sizes_rejected_rejected (c : Candidate) (h : c.sizes = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.sizes eq
    rw [h] at field
    cases field

theorem multiplicity_rejected_rejected (c : Candidate) (h : c.multiplicity = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.multiplicity eq
    rw [h] at field
    cases field

theorem numerator_rejected_rejected (c : Candidate) (h : c.numerator = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.numerator eq
    rw [h] at field
    cases field

theorem denominator_rejected_rejected (c : Candidate) (h : c.denominator = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.denominator eq
    rw [h] at field
    cases field

theorem arithmetic_rejected_rejected (c : Candidate) (h : c.arithmetic = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.arithmetic eq
    rw [h] at field
    cases field

theorem scope_rejected_rejected (c : Candidate) (h : c.scope = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.scope eq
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

end SFT.Physics.PolymerNumberAverageGrammar
