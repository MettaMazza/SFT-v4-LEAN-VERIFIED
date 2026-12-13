import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.PolymerMassAverageGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Population where
  | rejected | admitted

def populationName : Population → String
  | .rejected => "selected-heavy-chains"
  | .admitted => "complete-resolved-chain-population"

inductive Sizes where
  | rejected | admitted

def sizesName : Sizes → String
  | .rejected => "nominal-class-labels"
  | .admitted => "exact-positive-chain-sizes"

inductive Multiplicity where
  | rejected | admitted

def multiplicityName : Multiplicity → String
  | .rejected => "frequency-erased"
  | .admitted => "positive-multiplicity-per-size"

inductive Weight where
  | rejected | admitted

def weightName : Weight → String
  | .rejected => "free-statistical-weight"
  | .admitted => "one-held-mass-copy-per-carrier-mass"

inductive Numerator where
  | rejected | admitted

def numeratorName : Numerator → String
  | .rejected => "first-moment-only"
  | .admitted => "complete-second-size-moment"

inductive Denominator where
  | rejected | admitted

def denominatorName : Denominator → String
  | .rejected => "chain-count-denominator"
  | .admitted => "complete-first-size-moment"

inductive Arithmetic where
  | rejected | admitted

def arithmeticName : Arithmetic → String
  | .rejected => "floating-moment-ratio"
  | .admitted => "exact-positive-rational-moment-ratio"

inductive Certificate where
  | rejected | admitted

def certificateName : Certificate → String
  | .rejected => "weighted-mean-only-output"
  | .admitted => "all-rows-moments-ratio-and-boundary-trace"

set_option genInjectivity false in
structure Candidate where
  population : Population
  sizes : Sizes
  multiplicity : Multiplicity
  weight : Weight
  numerator : Numerator
  denominator : Denominator
  arithmetic : Arithmetic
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


def sourceFields (c : Candidate) : List String := [populationName c.population, sizesName c.sizes, multiplicityName c.multiplicity, weightName c.weight, numeratorName c.numerator, denominatorName c.denominator, arithmeticName c.arithmetic, certificateName c.certificate]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "population=" (populationName c.population), SFT.Host.Text.append "sizes=" (sizesName c.sizes), SFT.Host.Text.append "multiplicity=" (multiplicityName c.multiplicity), SFT.Host.Text.append "weight=" (weightName c.weight), SFT.Host.Text.append "numerator=" (numeratorName c.numerator), SFT.Host.Text.append "denominator=" (denominatorName c.denominator), SFT.Host.Text.append "arithmetic=" (arithmeticName c.arithmetic), SFT.Host.Text.append "certificate=" (certificateName c.certificate)]
def survivorId : String := "complete-resolved-chain-population__exact-positive-chain-sizes__positive-multiplicity-per-size__one-held-mass-copy-per-carrier-mass__complete-second-size-moment__complete-first-size-moment__exact-positive-rational-moment-ratio__all-rows-moments-ratio-and-boundary-trace"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (populationName c.population) "complete-resolved-chain-population" &&
  SFT.Host.Text.equal (sizesName c.sizes) "exact-positive-chain-sizes" &&
  SFT.Host.Text.equal (multiplicityName c.multiplicity) "positive-multiplicity-per-size" &&
  SFT.Host.Text.equal (weightName c.weight) "one-held-mass-copy-per-carrier-mass" &&
  SFT.Host.Text.equal (numeratorName c.numerator) "complete-second-size-moment" &&
  SFT.Host.Text.equal (denominatorName c.denominator) "complete-first-size-moment" &&
  SFT.Host.Text.equal (arithmeticName c.arithmetic) "exact-positive-rational-moment-ratio" &&
  SFT.Host.Text.equal (certificateName c.certificate) "all-rows-moments-ratio-and-boundary-trace"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (populationName c.population) "complete-resolved-chain-population") then "selected-heavy-chains closes a distinction required by population." else
  if !(SFT.Host.Text.equal (sizesName c.sizes) "exact-positive-chain-sizes") then "nominal-class-labels closes a distinction required by sizes." else
  if !(SFT.Host.Text.equal (multiplicityName c.multiplicity) "positive-multiplicity-per-size") then "frequency-erased closes a distinction required by multiplicity." else
  if !(SFT.Host.Text.equal (weightName c.weight) "one-held-mass-copy-per-carrier-mass") then "free-statistical-weight closes a distinction required by weight." else
  if !(SFT.Host.Text.equal (numeratorName c.numerator) "complete-second-size-moment") then "first-moment-only closes a distinction required by numerator." else
  if !(SFT.Host.Text.equal (denominatorName c.denominator) "complete-first-size-moment") then "chain-count-denominator closes a distinction required by denominator." else
  if !(SFT.Host.Text.equal (arithmeticName c.arithmetic) "exact-positive-rational-moment-ratio") then "floating-moment-ratio closes a distinction required by arithmetic." else
  if !(SFT.Host.Text.equal (certificateName c.certificate) "all-rows-moments-ratio-and-boundary-trace") then "weighted-mean-only-output closes a distinction required by certificate." else
  "complete-resolved-chain-population__exact-positive-chain-sizes__positive-multiplicity-per-size__one-held-mass-copy-per-carrier-mass__complete-second-size-moment__complete-first-size-moment__exact-positive-rational-moment-ratio__all-rows-moments-ratio-and-boundary-trace"

def generationRule : String := "Generate the literal product of the eight frozen POLY-003 decisions."
def grammarBoundary : String := "The eight POLY-003 dimensions exhaust the registered carrier, operation, boundary and certificate distinctions."

def candidates : List Candidate :=
  ([Population.rejected,Population.admitted]).flatMap fun population =>
  ([Sizes.rejected,Sizes.admitted]).flatMap fun sizes =>
  ([Multiplicity.rejected,Multiplicity.admitted]).flatMap fun multiplicity =>
  ([Weight.rejected,Weight.admitted]).flatMap fun weight =>
  ([Numerator.rejected,Numerator.admitted]).flatMap fun numerator =>
  ([Denominator.rejected,Denominator.admitted]).flatMap fun denominator =>
  ([Arithmetic.rejected,Arithmetic.admitted]).flatMap fun arithmetic =>
  ([Certificate.rejected,Certificate.admitted]).map fun certificate =>
  ⟨population,sizes,multiplicity,weight,numerator,denominator,arithmetic,certificate⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk population sizes multiplicity weight numerator denominator arithmetic certificate =>
    have hpopulation : population ∈ [Population.rejected,Population.admitted] := by
      cases population <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hsizes : sizes ∈ [Sizes.rejected,Sizes.admitted] := by
      cases sizes <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hmultiplicity : multiplicity ∈ [Multiplicity.rejected,Multiplicity.admitted] := by
      cases multiplicity <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hweight : weight ∈ [Weight.rejected,Weight.admitted] := by
      cases weight <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hnumerator : numerator ∈ [Numerator.rejected,Numerator.admitted] := by
      cases numerator <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hdenominator : denominator ∈ [Denominator.rejected,Denominator.admitted] := by
      cases denominator <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have harithmetic : arithmetic ∈ [Arithmetic.rejected,Arithmetic.admitted] := by
      cases arithmetic <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcertificate : certificate ∈ [Certificate.rejected,Certificate.admitted] := by
      cases certificate <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ population _ hpopulation
    apply CommonRefinement.memFlatMap _ _ sizes _ hsizes
    apply CommonRefinement.memFlatMap _ _ multiplicity _ hmultiplicity
    apply CommonRefinement.memFlatMap _ _ weight _ hweight
    apply CommonRefinement.memFlatMap _ _ numerator _ hnumerator
    apply CommonRefinement.memFlatMap _ _ denominator _ hdenominator
    apply CommonRefinement.memFlatMap _ _ arithmetic _ harithmetic
    exact Count.TraceDerivation.memMap _ certificate _ hcertificate

theorem sourceDecisionBlock0000 (numerator : Numerator) (denominator : Denominator) (arithmetic : Arithmetic) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,numerator,denominator,arithmetic,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,numerator,denominator,arithmetic,certificate⟩ := by
 cases numerator <;> cases denominator <;> cases arithmetic <;> cases certificate <;> rfl

theorem sourceDecisionBlock0001 (numerator : Numerator) (denominator : Denominator) (arithmetic : Arithmetic) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,numerator,denominator,arithmetic,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,numerator,denominator,arithmetic,certificate⟩ := by
 cases numerator <;> cases denominator <;> cases arithmetic <;> cases certificate <;> rfl

theorem sourceDecisionBlock0010 (numerator : Numerator) (denominator : Denominator) (arithmetic : Arithmetic) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,numerator,denominator,arithmetic,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,numerator,denominator,arithmetic,certificate⟩ := by
 cases numerator <;> cases denominator <;> cases arithmetic <;> cases certificate <;> rfl

theorem sourceDecisionBlock0011 (numerator : Numerator) (denominator : Denominator) (arithmetic : Arithmetic) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,numerator,denominator,arithmetic,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,numerator,denominator,arithmetic,certificate⟩ := by
 cases numerator <;> cases denominator <;> cases arithmetic <;> cases certificate <;> rfl

theorem sourceDecisionBlock0100 (numerator : Numerator) (denominator : Denominator) (arithmetic : Arithmetic) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,numerator,denominator,arithmetic,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,numerator,denominator,arithmetic,certificate⟩ := by
 cases numerator <;> cases denominator <;> cases arithmetic <;> cases certificate <;> rfl

theorem sourceDecisionBlock0101 (numerator : Numerator) (denominator : Denominator) (arithmetic : Arithmetic) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,numerator,denominator,arithmetic,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,numerator,denominator,arithmetic,certificate⟩ := by
 cases numerator <;> cases denominator <;> cases arithmetic <;> cases certificate <;> rfl

theorem sourceDecisionBlock0110 (numerator : Numerator) (denominator : Denominator) (arithmetic : Arithmetic) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,numerator,denominator,arithmetic,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,numerator,denominator,arithmetic,certificate⟩ := by
 cases numerator <;> cases denominator <;> cases arithmetic <;> cases certificate <;> rfl

theorem sourceDecisionBlock0111 (numerator : Numerator) (denominator : Denominator) (arithmetic : Arithmetic) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,numerator,denominator,arithmetic,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,numerator,denominator,arithmetic,certificate⟩ := by
 cases numerator <;> cases denominator <;> cases arithmetic <;> cases certificate <;> rfl

theorem sourceDecisionBlock1000 (numerator : Numerator) (denominator : Denominator) (arithmetic : Arithmetic) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,numerator,denominator,arithmetic,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,numerator,denominator,arithmetic,certificate⟩ := by
 cases numerator <;> cases denominator <;> cases arithmetic <;> cases certificate <;> rfl

theorem sourceDecisionBlock1001 (numerator : Numerator) (denominator : Denominator) (arithmetic : Arithmetic) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,numerator,denominator,arithmetic,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,numerator,denominator,arithmetic,certificate⟩ := by
 cases numerator <;> cases denominator <;> cases arithmetic <;> cases certificate <;> rfl

theorem sourceDecisionBlock1010 (numerator : Numerator) (denominator : Denominator) (arithmetic : Arithmetic) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,numerator,denominator,arithmetic,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,numerator,denominator,arithmetic,certificate⟩ := by
 cases numerator <;> cases denominator <;> cases arithmetic <;> cases certificate <;> rfl

theorem sourceDecisionBlock1011 (numerator : Numerator) (denominator : Denominator) (arithmetic : Arithmetic) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,numerator,denominator,arithmetic,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,numerator,denominator,arithmetic,certificate⟩ := by
 cases numerator <;> cases denominator <;> cases arithmetic <;> cases certificate <;> rfl

theorem sourceDecisionBlock1100 (numerator : Numerator) (denominator : Denominator) (arithmetic : Arithmetic) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,numerator,denominator,arithmetic,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,numerator,denominator,arithmetic,certificate⟩ := by
 cases numerator <;> cases denominator <;> cases arithmetic <;> cases certificate <;> rfl

theorem sourceDecisionBlock1101 (numerator : Numerator) (denominator : Denominator) (arithmetic : Arithmetic) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,numerator,denominator,arithmetic,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,numerator,denominator,arithmetic,certificate⟩ := by
 cases numerator <;> cases denominator <;> cases arithmetic <;> cases certificate <;> rfl

theorem sourceDecisionBlock1110 (numerator : Numerator) (denominator : Denominator) (arithmetic : Arithmetic) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,numerator,denominator,arithmetic,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,numerator,denominator,arithmetic,certificate⟩ := by
 cases numerator <;> cases denominator <;> cases arithmetic <;> cases certificate <;> rfl

theorem sourceDecisionBlock1111 (numerator : Numerator) (denominator : Denominator) (arithmetic : Arithmetic) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,numerator,denominator,arithmetic,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,numerator,denominator,arithmetic,certificate⟩ := by
 cases numerator <;> cases denominator <;> cases arithmetic <;> cases certificate <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk population sizes multiplicity weight numerator denominator arithmetic certificate =>
  cases population <;> cases sizes <;> cases multiplicity <;> cases weight
  · exact sourceDecisionBlock0000 numerator denominator arithmetic certificate
  · exact sourceDecisionBlock0001 numerator denominator arithmetic certificate
  · exact sourceDecisionBlock0010 numerator denominator arithmetic certificate
  · exact sourceDecisionBlock0011 numerator denominator arithmetic certificate
  · exact sourceDecisionBlock0100 numerator denominator arithmetic certificate
  · exact sourceDecisionBlock0101 numerator denominator arithmetic certificate
  · exact sourceDecisionBlock0110 numerator denominator arithmetic certificate
  · exact sourceDecisionBlock0111 numerator denominator arithmetic certificate
  · exact sourceDecisionBlock1000 numerator denominator arithmetic certificate
  · exact sourceDecisionBlock1001 numerator denominator arithmetic certificate
  · exact sourceDecisionBlock1010 numerator denominator arithmetic certificate
  · exact sourceDecisionBlock1011 numerator denominator arithmetic certificate
  · exact sourceDecisionBlock1100 numerator denominator arithmetic certificate
  · exact sourceDecisionBlock1101 numerator denominator arithmetic certificate
  · exact sourceDecisionBlock1110 numerator denominator arithmetic certificate
  · exact sourceDecisionBlock1111 numerator denominator arithmetic certificate

theorem populationCriterion (value : Population) : SFT.Host.Text.equal (populationName value) "complete-resolved-chain-population" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem sizesCriterion (value : Sizes) : SFT.Host.Text.equal (sizesName value) "exact-positive-chain-sizes" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem multiplicityCriterion (value : Multiplicity) : SFT.Host.Text.equal (multiplicityName value) "positive-multiplicity-per-size" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem weightCriterion (value : Weight) : SFT.Host.Text.equal (weightName value) "one-held-mass-copy-per-carrier-mass" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem numeratorCriterion (value : Numerator) : SFT.Host.Text.equal (numeratorName value) "complete-second-size-moment" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem denominatorCriterion (value : Denominator) : SFT.Host.Text.equal (denominatorName value) "complete-first-size-moment" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem arithmeticCriterion (value : Arithmetic) : SFT.Host.Text.equal (arithmeticName value) "exact-positive-rational-moment-ratio" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem certificateCriterion (value : Certificate) : SFT.Host.Text.equal (certificateName value) "all-rows-moments-ratio-and-boundary-trace" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [populationCriterion, sizesCriterion, multiplicityCriterion, weightCriterion, numeratorCriterion, denominatorCriterion, arithmeticCriterion, certificateCriterion]
  cases c with
  | mk population sizes multiplicity weight numerator denominator arithmetic certificate =>
    cases population <;> cases sizes <;> cases multiplicity <;> cases weight <;> cases numerator <;> cases denominator <;> cases arithmetic <;> cases certificate
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.population = .admitted ∧ c.sizes = .admitted ∧ c.multiplicity = .admitted ∧ c.weight = .admitted ∧ c.numerator = .admitted ∧ c.denominator = .admitted ∧ c.arithmetic = .admitted ∧ c.certificate = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk population sizes multiplicity weight numerator denominator arithmetic certificate =>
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

theorem weight_rejected_rejected (c : Candidate) (h : c.weight = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.weight eq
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

theorem certificate_rejected_rejected (c : Candidate) (h : c.certificate = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.certificate eq
    rw [h] at field
    cases field

end SFT.Chemistry.PolymerMassAverageGrammar
