import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.PolymerDispersityGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Population where
  | rejected | admitted

def populationName : Population → String
  | .rejected => "different-populations-for-moments"
  | .admitted => "one-shared-complete-population"

inductive Number where
  | rejected | admitted

def numberName : Number → String
  | .rejected => "number-average-untraced"
  | .admitted => "forced-number-average-with-trace"

inductive Mass where
  | rejected | admitted

def massName : Mass → String
  | .rejected => "mass-average-untraced"
  | .admitted => "forced-mass-average-with-trace"

inductive Ratio where
  | rejected | admitted

def ratioName : Ratio → String
  | .rejected => "subtracted-spread"
  | .admitted => "mass-average-over-number-average"

inductive Arithmetic where
  | rejected | admitted

def arithmeticName : Arithmetic → String
  | .rejected => "floating-fit-statistic"
  | .admitted => "exact-positive-rational-result"

inductive Distribution where
  | rejected | admitted

def distributionName : Distribution → String
  | .rejected => "named-distribution-assumption"
  | .admitted => "no-distribution-shape-assumed"

inductive Adverse where
  | rejected | admitted

def adverseName : Adverse → String
  | .rejected => "unresolved-rows-discarded"
  | .admitted => "all-source-bound-rows-retained"

inductive Certificate where
  | rejected | admitted

def certificateName : Certificate → String
  | .rejected => "scalar-only-output"
  | .admitted => "population-both-moments-ratio-and-boundary-trace"

set_option genInjectivity false in
structure Candidate where
  population : Population
  number : Number
  mass : Mass
  ratio : Ratio
  arithmetic : Arithmetic
  distribution : Distribution
  adverse : Adverse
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


def sourceFields (c : Candidate) : List String := [populationName c.population, numberName c.number, massName c.mass, ratioName c.ratio, arithmeticName c.arithmetic, distributionName c.distribution, adverseName c.adverse, certificateName c.certificate]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "population=" (populationName c.population), SFT.Host.Text.append "number=" (numberName c.number), SFT.Host.Text.append "mass=" (massName c.mass), SFT.Host.Text.append "ratio=" (ratioName c.ratio), SFT.Host.Text.append "arithmetic=" (arithmeticName c.arithmetic), SFT.Host.Text.append "distribution=" (distributionName c.distribution), SFT.Host.Text.append "adverse=" (adverseName c.adverse), SFT.Host.Text.append "certificate=" (certificateName c.certificate)]
def survivorId : String := "one-shared-complete-population__forced-number-average-with-trace__forced-mass-average-with-trace__mass-average-over-number-average__exact-positive-rational-result__no-distribution-shape-assumed__all-source-bound-rows-retained__population-both-moments-ratio-and-boundary-trace"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (populationName c.population) "one-shared-complete-population" &&
  SFT.Host.Text.equal (numberName c.number) "forced-number-average-with-trace" &&
  SFT.Host.Text.equal (massName c.mass) "forced-mass-average-with-trace" &&
  SFT.Host.Text.equal (ratioName c.ratio) "mass-average-over-number-average" &&
  SFT.Host.Text.equal (arithmeticName c.arithmetic) "exact-positive-rational-result" &&
  SFT.Host.Text.equal (distributionName c.distribution) "no-distribution-shape-assumed" &&
  SFT.Host.Text.equal (adverseName c.adverse) "all-source-bound-rows-retained" &&
  SFT.Host.Text.equal (certificateName c.certificate) "population-both-moments-ratio-and-boundary-trace"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (populationName c.population) "one-shared-complete-population") then "different-populations-for-moments closes a distinction required by population." else
  if !(SFT.Host.Text.equal (numberName c.number) "forced-number-average-with-trace") then "number-average-untraced closes a distinction required by number." else
  if !(SFT.Host.Text.equal (massName c.mass) "forced-mass-average-with-trace") then "mass-average-untraced closes a distinction required by mass." else
  if !(SFT.Host.Text.equal (ratioName c.ratio) "mass-average-over-number-average") then "subtracted-spread closes a distinction required by ratio." else
  if !(SFT.Host.Text.equal (arithmeticName c.arithmetic) "exact-positive-rational-result") then "floating-fit-statistic closes a distinction required by arithmetic." else
  if !(SFT.Host.Text.equal (distributionName c.distribution) "no-distribution-shape-assumed") then "named-distribution-assumption closes a distinction required by distribution." else
  if !(SFT.Host.Text.equal (adverseName c.adverse) "all-source-bound-rows-retained") then "unresolved-rows-discarded closes a distinction required by adverse." else
  if !(SFT.Host.Text.equal (certificateName c.certificate) "population-both-moments-ratio-and-boundary-trace") then "scalar-only-output closes a distinction required by certificate." else
  "one-shared-complete-population__forced-number-average-with-trace__forced-mass-average-with-trace__mass-average-over-number-average__exact-positive-rational-result__no-distribution-shape-assumed__all-source-bound-rows-retained__population-both-moments-ratio-and-boundary-trace"

def generationRule : String := "Generate the literal product of the eight frozen POLY-004 decisions."
def grammarBoundary : String := "The eight POLY-004 dimensions exhaust the registered carrier, operation, boundary and certificate distinctions."

def candidates : List Candidate :=
  ([Population.rejected,Population.admitted]).flatMap fun population =>
  ([Number.rejected,Number.admitted]).flatMap fun number =>
  ([Mass.rejected,Mass.admitted]).flatMap fun mass =>
  ([Ratio.rejected,Ratio.admitted]).flatMap fun ratio =>
  ([Arithmetic.rejected,Arithmetic.admitted]).flatMap fun arithmetic =>
  ([Distribution.rejected,Distribution.admitted]).flatMap fun distribution =>
  ([Adverse.rejected,Adverse.admitted]).flatMap fun adverse =>
  ([Certificate.rejected,Certificate.admitted]).map fun certificate =>
  ⟨population,number,mass,ratio,arithmetic,distribution,adverse,certificate⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk population number mass ratio arithmetic distribution adverse certificate =>
    have hpopulation : population ∈ [Population.rejected,Population.admitted] := by
      cases population <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hnumber : number ∈ [Number.rejected,Number.admitted] := by
      cases number <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hmass : mass ∈ [Mass.rejected,Mass.admitted] := by
      cases mass <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hratio : ratio ∈ [Ratio.rejected,Ratio.admitted] := by
      cases ratio <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have harithmetic : arithmetic ∈ [Arithmetic.rejected,Arithmetic.admitted] := by
      cases arithmetic <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hdistribution : distribution ∈ [Distribution.rejected,Distribution.admitted] := by
      cases distribution <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hadverse : adverse ∈ [Adverse.rejected,Adverse.admitted] := by
      cases adverse <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcertificate : certificate ∈ [Certificate.rejected,Certificate.admitted] := by
      cases certificate <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ population _ hpopulation
    apply CommonRefinement.memFlatMap _ _ number _ hnumber
    apply CommonRefinement.memFlatMap _ _ mass _ hmass
    apply CommonRefinement.memFlatMap _ _ ratio _ hratio
    apply CommonRefinement.memFlatMap _ _ arithmetic _ harithmetic
    apply CommonRefinement.memFlatMap _ _ distribution _ hdistribution
    apply CommonRefinement.memFlatMap _ _ adverse _ hadverse
    exact Count.TraceDerivation.memMap _ certificate _ hcertificate

theorem sourceDecisionBlock0000 (arithmetic : Arithmetic) (distribution : Distribution) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,arithmetic,distribution,adverse,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,arithmetic,distribution,adverse,certificate⟩ := by
 cases arithmetic <;> cases distribution <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock0001 (arithmetic : Arithmetic) (distribution : Distribution) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,arithmetic,distribution,adverse,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,arithmetic,distribution,adverse,certificate⟩ := by
 cases arithmetic <;> cases distribution <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock0010 (arithmetic : Arithmetic) (distribution : Distribution) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,arithmetic,distribution,adverse,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,arithmetic,distribution,adverse,certificate⟩ := by
 cases arithmetic <;> cases distribution <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock0011 (arithmetic : Arithmetic) (distribution : Distribution) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,arithmetic,distribution,adverse,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,arithmetic,distribution,adverse,certificate⟩ := by
 cases arithmetic <;> cases distribution <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock0100 (arithmetic : Arithmetic) (distribution : Distribution) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,arithmetic,distribution,adverse,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,arithmetic,distribution,adverse,certificate⟩ := by
 cases arithmetic <;> cases distribution <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock0101 (arithmetic : Arithmetic) (distribution : Distribution) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,arithmetic,distribution,adverse,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,arithmetic,distribution,adverse,certificate⟩ := by
 cases arithmetic <;> cases distribution <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock0110 (arithmetic : Arithmetic) (distribution : Distribution) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,arithmetic,distribution,adverse,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,arithmetic,distribution,adverse,certificate⟩ := by
 cases arithmetic <;> cases distribution <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock0111 (arithmetic : Arithmetic) (distribution : Distribution) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,arithmetic,distribution,adverse,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,arithmetic,distribution,adverse,certificate⟩ := by
 cases arithmetic <;> cases distribution <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock1000 (arithmetic : Arithmetic) (distribution : Distribution) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,arithmetic,distribution,adverse,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,arithmetic,distribution,adverse,certificate⟩ := by
 cases arithmetic <;> cases distribution <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock1001 (arithmetic : Arithmetic) (distribution : Distribution) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,arithmetic,distribution,adverse,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,arithmetic,distribution,adverse,certificate⟩ := by
 cases arithmetic <;> cases distribution <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock1010 (arithmetic : Arithmetic) (distribution : Distribution) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,arithmetic,distribution,adverse,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,arithmetic,distribution,adverse,certificate⟩ := by
 cases arithmetic <;> cases distribution <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock1011 (arithmetic : Arithmetic) (distribution : Distribution) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,arithmetic,distribution,adverse,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,arithmetic,distribution,adverse,certificate⟩ := by
 cases arithmetic <;> cases distribution <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock1100 (arithmetic : Arithmetic) (distribution : Distribution) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,arithmetic,distribution,adverse,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,arithmetic,distribution,adverse,certificate⟩ := by
 cases arithmetic <;> cases distribution <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock1101 (arithmetic : Arithmetic) (distribution : Distribution) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,arithmetic,distribution,adverse,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,arithmetic,distribution,adverse,certificate⟩ := by
 cases arithmetic <;> cases distribution <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock1110 (arithmetic : Arithmetic) (distribution : Distribution) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,arithmetic,distribution,adverse,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,arithmetic,distribution,adverse,certificate⟩ := by
 cases arithmetic <;> cases distribution <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionBlock1111 (arithmetic : Arithmetic) (distribution : Distribution) (adverse : Adverse) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,arithmetic,distribution,adverse,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,arithmetic,distribution,adverse,certificate⟩ := by
 cases arithmetic <;> cases distribution <;> cases adverse <;> cases certificate <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk population number mass ratio arithmetic distribution adverse certificate =>
  cases population <;> cases number <;> cases mass <;> cases ratio
  · exact sourceDecisionBlock0000 arithmetic distribution adverse certificate
  · exact sourceDecisionBlock0001 arithmetic distribution adverse certificate
  · exact sourceDecisionBlock0010 arithmetic distribution adverse certificate
  · exact sourceDecisionBlock0011 arithmetic distribution adverse certificate
  · exact sourceDecisionBlock0100 arithmetic distribution adverse certificate
  · exact sourceDecisionBlock0101 arithmetic distribution adverse certificate
  · exact sourceDecisionBlock0110 arithmetic distribution adverse certificate
  · exact sourceDecisionBlock0111 arithmetic distribution adverse certificate
  · exact sourceDecisionBlock1000 arithmetic distribution adverse certificate
  · exact sourceDecisionBlock1001 arithmetic distribution adverse certificate
  · exact sourceDecisionBlock1010 arithmetic distribution adverse certificate
  · exact sourceDecisionBlock1011 arithmetic distribution adverse certificate
  · exact sourceDecisionBlock1100 arithmetic distribution adverse certificate
  · exact sourceDecisionBlock1101 arithmetic distribution adverse certificate
  · exact sourceDecisionBlock1110 arithmetic distribution adverse certificate
  · exact sourceDecisionBlock1111 arithmetic distribution adverse certificate

theorem populationCriterion (value : Population) : SFT.Host.Text.equal (populationName value) "one-shared-complete-population" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem numberCriterion (value : Number) : SFT.Host.Text.equal (numberName value) "forced-number-average-with-trace" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem massCriterion (value : Mass) : SFT.Host.Text.equal (massName value) "forced-mass-average-with-trace" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem ratioCriterion (value : Ratio) : SFT.Host.Text.equal (ratioName value) "mass-average-over-number-average" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem arithmeticCriterion (value : Arithmetic) : SFT.Host.Text.equal (arithmeticName value) "exact-positive-rational-result" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem distributionCriterion (value : Distribution) : SFT.Host.Text.equal (distributionName value) "no-distribution-shape-assumed" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem adverseCriterion (value : Adverse) : SFT.Host.Text.equal (adverseName value) "all-source-bound-rows-retained" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem certificateCriterion (value : Certificate) : SFT.Host.Text.equal (certificateName value) "population-both-moments-ratio-and-boundary-trace" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [populationCriterion, numberCriterion, massCriterion, ratioCriterion, arithmeticCriterion, distributionCriterion, adverseCriterion, certificateCriterion]
  cases c with
  | mk population number mass ratio arithmetic distribution adverse certificate =>
    cases population <;> cases number <;> cases mass <;> cases ratio <;> cases arithmetic <;> cases distribution <;> cases adverse <;> cases certificate
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.population = .admitted ∧ c.number = .admitted ∧ c.mass = .admitted ∧ c.ratio = .admitted ∧ c.arithmetic = .admitted ∧ c.distribution = .admitted ∧ c.adverse = .admitted ∧ c.certificate = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk population number mass ratio arithmetic distribution adverse certificate =>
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

theorem number_rejected_rejected (c : Candidate) (h : c.number = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.number eq
    rw [h] at field
    cases field

theorem mass_rejected_rejected (c : Candidate) (h : c.mass = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.mass eq
    rw [h] at field
    cases field

theorem ratio_rejected_rejected (c : Candidate) (h : c.ratio = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.ratio eq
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

theorem distribution_rejected_rejected (c : Candidate) (h : c.distribution = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.distribution eq
    rw [h] at field
    cases field

theorem adverse_rejected_rejected (c : Candidate) (h : c.adverse = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.adverse eq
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

end SFT.Chemistry.PolymerDispersityGrammar
