import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.PolymerNumberAverageGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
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

set_option genInjectivity false in
structure Candidate where
  population : Population
  sizes : Sizes
  multiplicity : Multiplicity
  numerator : Numerator
  denominator : Denominator
  arithmetic : Arithmetic
  scope : Scope
  certificate : Certificate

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
    exact Count.TraceDerivation.memMap _ certificate _ hcertificate

theorem sourceDecisionBlock0000 (denominator : Denominator) (arithmetic : Arithmetic) (scope : Scope) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,denominator,arithmetic,scope,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,denominator,arithmetic,scope,certificate⟩ := by
 cases denominator <;> cases arithmetic <;> cases scope <;> cases certificate <;> rfl

theorem sourceDecisionBlock0001 (denominator : Denominator) (arithmetic : Arithmetic) (scope : Scope) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,denominator,arithmetic,scope,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,denominator,arithmetic,scope,certificate⟩ := by
 cases denominator <;> cases arithmetic <;> cases scope <;> cases certificate <;> rfl

theorem sourceDecisionBlock0010 (denominator : Denominator) (arithmetic : Arithmetic) (scope : Scope) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,denominator,arithmetic,scope,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,denominator,arithmetic,scope,certificate⟩ := by
 cases denominator <;> cases arithmetic <;> cases scope <;> cases certificate <;> rfl

theorem sourceDecisionBlock0011 (denominator : Denominator) (arithmetic : Arithmetic) (scope : Scope) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,denominator,arithmetic,scope,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,denominator,arithmetic,scope,certificate⟩ := by
 cases denominator <;> cases arithmetic <;> cases scope <;> cases certificate <;> rfl

theorem sourceDecisionBlock0100 (denominator : Denominator) (arithmetic : Arithmetic) (scope : Scope) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,denominator,arithmetic,scope,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,denominator,arithmetic,scope,certificate⟩ := by
 cases denominator <;> cases arithmetic <;> cases scope <;> cases certificate <;> rfl

theorem sourceDecisionBlock0101 (denominator : Denominator) (arithmetic : Arithmetic) (scope : Scope) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,denominator,arithmetic,scope,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,denominator,arithmetic,scope,certificate⟩ := by
 cases denominator <;> cases arithmetic <;> cases scope <;> cases certificate <;> rfl

theorem sourceDecisionBlock0110 (denominator : Denominator) (arithmetic : Arithmetic) (scope : Scope) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,denominator,arithmetic,scope,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,denominator,arithmetic,scope,certificate⟩ := by
 cases denominator <;> cases arithmetic <;> cases scope <;> cases certificate <;> rfl

theorem sourceDecisionBlock0111 (denominator : Denominator) (arithmetic : Arithmetic) (scope : Scope) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,denominator,arithmetic,scope,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,denominator,arithmetic,scope,certificate⟩ := by
 cases denominator <;> cases arithmetic <;> cases scope <;> cases certificate <;> rfl

theorem sourceDecisionBlock1000 (denominator : Denominator) (arithmetic : Arithmetic) (scope : Scope) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,denominator,arithmetic,scope,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,denominator,arithmetic,scope,certificate⟩ := by
 cases denominator <;> cases arithmetic <;> cases scope <;> cases certificate <;> rfl

theorem sourceDecisionBlock1001 (denominator : Denominator) (arithmetic : Arithmetic) (scope : Scope) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,denominator,arithmetic,scope,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,denominator,arithmetic,scope,certificate⟩ := by
 cases denominator <;> cases arithmetic <;> cases scope <;> cases certificate <;> rfl

theorem sourceDecisionBlock1010 (denominator : Denominator) (arithmetic : Arithmetic) (scope : Scope) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,denominator,arithmetic,scope,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,denominator,arithmetic,scope,certificate⟩ := by
 cases denominator <;> cases arithmetic <;> cases scope <;> cases certificate <;> rfl

theorem sourceDecisionBlock1011 (denominator : Denominator) (arithmetic : Arithmetic) (scope : Scope) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,denominator,arithmetic,scope,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,denominator,arithmetic,scope,certificate⟩ := by
 cases denominator <;> cases arithmetic <;> cases scope <;> cases certificate <;> rfl

theorem sourceDecisionBlock1100 (denominator : Denominator) (arithmetic : Arithmetic) (scope : Scope) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,denominator,arithmetic,scope,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,denominator,arithmetic,scope,certificate⟩ := by
 cases denominator <;> cases arithmetic <;> cases scope <;> cases certificate <;> rfl

theorem sourceDecisionBlock1101 (denominator : Denominator) (arithmetic : Arithmetic) (scope : Scope) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,denominator,arithmetic,scope,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,denominator,arithmetic,scope,certificate⟩ := by
 cases denominator <;> cases arithmetic <;> cases scope <;> cases certificate <;> rfl

theorem sourceDecisionBlock1110 (denominator : Denominator) (arithmetic : Arithmetic) (scope : Scope) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,denominator,arithmetic,scope,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,denominator,arithmetic,scope,certificate⟩ := by
 cases denominator <;> cases arithmetic <;> cases scope <;> cases certificate <;> rfl

theorem sourceDecisionBlock1111 (denominator : Denominator) (arithmetic : Arithmetic) (scope : Scope) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,denominator,arithmetic,scope,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,denominator,arithmetic,scope,certificate⟩ := by
 cases denominator <;> cases arithmetic <;> cases scope <;> cases certificate <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk population sizes multiplicity numerator denominator arithmetic scope certificate =>
  cases population <;> cases sizes <;> cases multiplicity <;> cases numerator
  · exact sourceDecisionBlock0000 denominator arithmetic scope certificate
  · exact sourceDecisionBlock0001 denominator arithmetic scope certificate
  · exact sourceDecisionBlock0010 denominator arithmetic scope certificate
  · exact sourceDecisionBlock0011 denominator arithmetic scope certificate
  · exact sourceDecisionBlock0100 denominator arithmetic scope certificate
  · exact sourceDecisionBlock0101 denominator arithmetic scope certificate
  · exact sourceDecisionBlock0110 denominator arithmetic scope certificate
  · exact sourceDecisionBlock0111 denominator arithmetic scope certificate
  · exact sourceDecisionBlock1000 denominator arithmetic scope certificate
  · exact sourceDecisionBlock1001 denominator arithmetic scope certificate
  · exact sourceDecisionBlock1010 denominator arithmetic scope certificate
  · exact sourceDecisionBlock1011 denominator arithmetic scope certificate
  · exact sourceDecisionBlock1100 denominator arithmetic scope certificate
  · exact sourceDecisionBlock1101 denominator arithmetic scope certificate
  · exact sourceDecisionBlock1110 denominator arithmetic scope certificate
  · exact sourceDecisionBlock1111 denominator arithmetic scope certificate

theorem populationCriterion (value : Population) : SFT.Host.Text.equal (populationName value) "complete-resolved-chain-population" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem sizesCriterion (value : Sizes) : SFT.Host.Text.equal (sizesName value) "exact-positive-chain-sizes" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem multiplicityCriterion (value : Multiplicity) : SFT.Host.Text.equal (multiplicityName value) "positive-multiplicity-per-size" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem numeratorCriterion (value : Numerator) : SFT.Host.Text.equal (numeratorName value) "multiplicity-weighted-size-total" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem denominatorCriterion (value : Denominator) : SFT.Host.Text.equal (denominatorName value) "complete-chain-count-denominator" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem arithmeticCriterion (value : Arithmetic) : SFT.Host.Text.equal (arithmeticName value) "exact-positive-rational-average" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem scopeCriterion (value : Scope) : SFT.Host.Text.equal (scopeName value) "sample-and-method-boundary-retained" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem certificateCriterion (value : Certificate) : SFT.Host.Text.equal (certificateName value) "all-rows-sums-ratio-and-boundary-trace" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [populationCriterion, sizesCriterion, multiplicityCriterion, numeratorCriterion, denominatorCriterion, arithmeticCriterion, scopeCriterion, certificateCriterion]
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

end SFT.Chemistry.PolymerNumberAverageGrammar
