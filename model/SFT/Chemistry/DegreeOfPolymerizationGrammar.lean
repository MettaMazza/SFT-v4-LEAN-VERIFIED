import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.DegreeOfPolymerizationGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Carrier where
  | rejected | admitted

def carrierName : Carrier → String
  | .rejected => "sample-average-without-chain"
  | .admitted => "one-complete-finite-chain-carrier"

inductive Repeat where
  | rejected | admitted

def repeatName : Repeat → String
  | .rejected => "anonymous-backbone-mass"
  | .admitted => "held-repeat-unit-identity"

inductive Extent where
  | rejected | admitted

def extentName : Extent → String
  | .rejected => "continuum-chain-length"
  | .admitted => "positive-exact-repeat-count"

inductive Mass where
  | rejected | admitted

def massName : Mass → String
  | .rejected => "total-mass-with-ends-conflated"
  | .admitted => "repeat-supported-mass-separated-from-ends"

inductive Ratio where
  | rejected | admitted

def ratioName : Ratio → String
  | .rejected => "rounded-decimal-quotient"
  | .admitted => "exact-positive-rational-relation"

inductive Ends where
  | rejected | admitted

def endsName : Ends → String
  | .rejected => "terminal-groups-erased"
  | .admitted => "terminal-support-retained"

inductive Population where
  | rejected | admitted

def populationName : Population → String
  | .rejected => "single-value-replaces-population"
  | .admitted => "per-chain-result-before-population-summary"

inductive Certificate where
  | rejected | admitted

def certificateName : Certificate → String
  | .rejected => "degree-only-output"
  | .admitted => "chain-repeat-end-and-ratio-trace"

set_option genInjectivity false in
structure Candidate where
  carrier : Carrier
  «repeat» : Repeat
  extent : Extent
  mass : Mass
  ratio : Ratio
  ends : Ends
  population : Population
  certificate : Certificate

theorem _root_.SFT.Chemistry.DegreeOfPolymerizationGrammar.Candidate.mk.inj : ∀ {carrier : SFT.Chemistry.DegreeOfPolymerizationGrammar.Carrier}
  {«repeat» : SFT.Chemistry.DegreeOfPolymerizationGrammar.Repeat}
  {extent : SFT.Chemistry.DegreeOfPolymerizationGrammar.Extent}
  {mass : SFT.Chemistry.DegreeOfPolymerizationGrammar.Mass} {ratio : SFT.Chemistry.DegreeOfPolymerizationGrammar.Ratio}
  {ends : SFT.Chemistry.DegreeOfPolymerizationGrammar.Ends}
  {population : SFT.Chemistry.DegreeOfPolymerizationGrammar.Population}
  {certificate : SFT.Chemistry.DegreeOfPolymerizationGrammar.Certificate}
  {carrier_1 : SFT.Chemistry.DegreeOfPolymerizationGrammar.Carrier}
  {repeat_1 : SFT.Chemistry.DegreeOfPolymerizationGrammar.Repeat}
  {extent_1 : SFT.Chemistry.DegreeOfPolymerizationGrammar.Extent}
  {mass_1 : SFT.Chemistry.DegreeOfPolymerizationGrammar.Mass}
  {ratio_1 : SFT.Chemistry.DegreeOfPolymerizationGrammar.Ratio}
  {ends_1 : SFT.Chemistry.DegreeOfPolymerizationGrammar.Ends}
  {population_1 : SFT.Chemistry.DegreeOfPolymerizationGrammar.Population}
  {certificate_1 : SFT.Chemistry.DegreeOfPolymerizationGrammar.Certificate},
  SFT.Chemistry.DegreeOfPolymerizationGrammar.Candidate.mk carrier «repeat» extent mass ratio ends population
        certificate =
      SFT.Chemistry.DegreeOfPolymerizationGrammar.Candidate.mk carrier_1 repeat_1 extent_1 mass_1 ratio_1 ends_1
        population_1 certificate_1 →
    carrier = carrier_1 ∧
      «repeat» = repeat_1 ∧
        extent = extent_1 ∧
          mass = mass_1 ∧ ratio = ratio_1 ∧ ends = ends_1 ∧ population = population_1 ∧ certificate = certificate_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.DegreeOfPolymerizationGrammar.Candidate.mk.inj_iff : ∀ (carrier : SFT.Chemistry.DegreeOfPolymerizationGrammar.Carrier)
  («repeat» : SFT.Chemistry.DegreeOfPolymerizationGrammar.Repeat)
  (extent : SFT.Chemistry.DegreeOfPolymerizationGrammar.Extent)
  (mass : SFT.Chemistry.DegreeOfPolymerizationGrammar.Mass) (ratio : SFT.Chemistry.DegreeOfPolymerizationGrammar.Ratio)
  (ends : SFT.Chemistry.DegreeOfPolymerizationGrammar.Ends)
  (population : SFT.Chemistry.DegreeOfPolymerizationGrammar.Population)
  (certificate : SFT.Chemistry.DegreeOfPolymerizationGrammar.Certificate)
  (carrier_1 : SFT.Chemistry.DegreeOfPolymerizationGrammar.Carrier)
  (repeat_1 : SFT.Chemistry.DegreeOfPolymerizationGrammar.Repeat)
  (extent_1 : SFT.Chemistry.DegreeOfPolymerizationGrammar.Extent)
  (mass_1 : SFT.Chemistry.DegreeOfPolymerizationGrammar.Mass)
  (ratio_1 : SFT.Chemistry.DegreeOfPolymerizationGrammar.Ratio)
  (ends_1 : SFT.Chemistry.DegreeOfPolymerizationGrammar.Ends)
  (population_1 : SFT.Chemistry.DegreeOfPolymerizationGrammar.Population)
  (certificate_1 : SFT.Chemistry.DegreeOfPolymerizationGrammar.Certificate),
  SFT.Chemistry.DegreeOfPolymerizationGrammar.Candidate.mk carrier «repeat» extent mass ratio ends population
        certificate =
      SFT.Chemistry.DegreeOfPolymerizationGrammar.Candidate.mk carrier_1 repeat_1 extent_1 mass_1 ratio_1 ends_1
        population_1 certificate_1 ↔
    carrier = carrier_1 ∧
      «repeat» = repeat_1 ∧
        extent = extent_1 ∧
          mass = mass_1 ∧ ratio = ratio_1 ∧ ends = ends_1 ∧ population = population_1 ∧ certificate = certificate_1 := by
  intros
  constructor
  · exact SFT.Chemistry.DegreeOfPolymerizationGrammar.Candidate.mk.inj
  · rintro ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
    rfl

def sourceFields (c : Candidate) : List String := [carrierName c.carrier, repeatName c.«repeat», extentName c.extent, massName c.mass, ratioName c.ratio, endsName c.ends, populationName c.population, certificateName c.certificate]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "carrier=" (carrierName c.carrier), SFT.Host.Text.append "repeat=" (repeatName c.«repeat»), SFT.Host.Text.append "extent=" (extentName c.extent), SFT.Host.Text.append "mass=" (massName c.mass), SFT.Host.Text.append "ratio=" (ratioName c.ratio), SFT.Host.Text.append "ends=" (endsName c.ends), SFT.Host.Text.append "population=" (populationName c.population), SFT.Host.Text.append "certificate=" (certificateName c.certificate)]
def survivorId : String := "one-complete-finite-chain-carrier__held-repeat-unit-identity__positive-exact-repeat-count__repeat-supported-mass-separated-from-ends__exact-positive-rational-relation__terminal-support-retained__per-chain-result-before-population-summary__chain-repeat-end-and-ratio-trace"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (carrierName c.carrier) "one-complete-finite-chain-carrier" &&
  SFT.Host.Text.equal (repeatName c.«repeat») "held-repeat-unit-identity" &&
  SFT.Host.Text.equal (extentName c.extent) "positive-exact-repeat-count" &&
  SFT.Host.Text.equal (massName c.mass) "repeat-supported-mass-separated-from-ends" &&
  SFT.Host.Text.equal (ratioName c.ratio) "exact-positive-rational-relation" &&
  SFT.Host.Text.equal (endsName c.ends) "terminal-support-retained" &&
  SFT.Host.Text.equal (populationName c.population) "per-chain-result-before-population-summary" &&
  SFT.Host.Text.equal (certificateName c.certificate) "chain-repeat-end-and-ratio-trace"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (carrierName c.carrier) "one-complete-finite-chain-carrier") then "sample-average-without-chain closes a distinction required by carrier." else
  if !(SFT.Host.Text.equal (repeatName c.«repeat») "held-repeat-unit-identity") then "anonymous-backbone-mass closes a distinction required by repeat." else
  if !(SFT.Host.Text.equal (extentName c.extent) "positive-exact-repeat-count") then "continuum-chain-length closes a distinction required by extent." else
  if !(SFT.Host.Text.equal (massName c.mass) "repeat-supported-mass-separated-from-ends") then "total-mass-with-ends-conflated closes a distinction required by mass." else
  if !(SFT.Host.Text.equal (ratioName c.ratio) "exact-positive-rational-relation") then "rounded-decimal-quotient closes a distinction required by ratio." else
  if !(SFT.Host.Text.equal (endsName c.ends) "terminal-support-retained") then "terminal-groups-erased closes a distinction required by ends." else
  if !(SFT.Host.Text.equal (populationName c.population) "per-chain-result-before-population-summary") then "single-value-replaces-population closes a distinction required by population." else
  if !(SFT.Host.Text.equal (certificateName c.certificate) "chain-repeat-end-and-ratio-trace") then "degree-only-output closes a distinction required by certificate." else
  "one-complete-finite-chain-carrier__held-repeat-unit-identity__positive-exact-repeat-count__repeat-supported-mass-separated-from-ends__exact-positive-rational-relation__terminal-support-retained__per-chain-result-before-population-summary__chain-repeat-end-and-ratio-trace"

def generationRule : String := "Generate the literal product of the eight frozen POLY-001 decisions."
def grammarBoundary : String := "The eight POLY-001 dimensions exhaust the registered carrier, operation, boundary and certificate distinctions."

def candidates : List Candidate :=
  ([Carrier.rejected,Carrier.admitted]).flatMap fun carrier =>
  ([Repeat.rejected,Repeat.admitted]).flatMap fun «repeat» =>
  ([Extent.rejected,Extent.admitted]).flatMap fun extent =>
  ([Mass.rejected,Mass.admitted]).flatMap fun mass =>
  ([Ratio.rejected,Ratio.admitted]).flatMap fun ratio =>
  ([Ends.rejected,Ends.admitted]).flatMap fun ends =>
  ([Population.rejected,Population.admitted]).flatMap fun population =>
  ([Certificate.rejected,Certificate.admitted]).map fun certificate =>
  ⟨carrier,«repeat»,extent,mass,ratio,ends,population,certificate⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk carrier «repeat» extent mass ratio ends population certificate =>
    have hcarrier : carrier ∈ [Carrier.rejected,Carrier.admitted] := by
      cases carrier <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hrepeat : «repeat» ∈ [Repeat.rejected,Repeat.admitted] := by
      cases «repeat» <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hextent : extent ∈ [Extent.rejected,Extent.admitted] := by
      cases extent <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hmass : mass ∈ [Mass.rejected,Mass.admitted] := by
      cases mass <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hratio : ratio ∈ [Ratio.rejected,Ratio.admitted] := by
      cases ratio <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hends : ends ∈ [Ends.rejected,Ends.admitted] := by
      cases ends <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hpopulation : population ∈ [Population.rejected,Population.admitted] := by
      cases population <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcertificate : certificate ∈ [Certificate.rejected,Certificate.admitted] := by
      cases certificate <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ carrier _ hcarrier
    apply CommonRefinement.memFlatMap _ _ «repeat» _ hrepeat
    apply CommonRefinement.memFlatMap _ _ extent _ hextent
    apply CommonRefinement.memFlatMap _ _ mass _ hmass
    apply CommonRefinement.memFlatMap _ _ ratio _ hratio
    apply CommonRefinement.memFlatMap _ _ ends _ hends
    apply CommonRefinement.memFlatMap _ _ population _ hpopulation
    exact Count.TraceDerivation.memMap _ certificate _ hcertificate

theorem sourceDecisionBlock0000 (ratio : Ratio) (ends : Ends) (population : Population) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,ratio,ends,population,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,ratio,ends,population,certificate⟩ := by
 cases ratio <;> cases ends <;> cases population <;> cases certificate <;> rfl

theorem sourceDecisionBlock0001 (ratio : Ratio) (ends : Ends) (population : Population) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,ratio,ends,population,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,ratio,ends,population,certificate⟩ := by
 cases ratio <;> cases ends <;> cases population <;> cases certificate <;> rfl

theorem sourceDecisionBlock0010 (ratio : Ratio) (ends : Ends) (population : Population) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,ratio,ends,population,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,ratio,ends,population,certificate⟩ := by
 cases ratio <;> cases ends <;> cases population <;> cases certificate <;> rfl

theorem sourceDecisionBlock0011 (ratio : Ratio) (ends : Ends) (population : Population) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,ratio,ends,population,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,ratio,ends,population,certificate⟩ := by
 cases ratio <;> cases ends <;> cases population <;> cases certificate <;> rfl

theorem sourceDecisionBlock0100 (ratio : Ratio) (ends : Ends) (population : Population) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,ratio,ends,population,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,ratio,ends,population,certificate⟩ := by
 cases ratio <;> cases ends <;> cases population <;> cases certificate <;> rfl

theorem sourceDecisionBlock0101 (ratio : Ratio) (ends : Ends) (population : Population) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,ratio,ends,population,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,ratio,ends,population,certificate⟩ := by
 cases ratio <;> cases ends <;> cases population <;> cases certificate <;> rfl

theorem sourceDecisionBlock0110 (ratio : Ratio) (ends : Ends) (population : Population) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,ratio,ends,population,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,ratio,ends,population,certificate⟩ := by
 cases ratio <;> cases ends <;> cases population <;> cases certificate <;> rfl

theorem sourceDecisionBlock0111 (ratio : Ratio) (ends : Ends) (population : Population) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,ratio,ends,population,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,ratio,ends,population,certificate⟩ := by
 cases ratio <;> cases ends <;> cases population <;> cases certificate <;> rfl

theorem sourceDecisionBlock1000 (ratio : Ratio) (ends : Ends) (population : Population) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,ratio,ends,population,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,ratio,ends,population,certificate⟩ := by
 cases ratio <;> cases ends <;> cases population <;> cases certificate <;> rfl

theorem sourceDecisionBlock1001 (ratio : Ratio) (ends : Ends) (population : Population) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,ratio,ends,population,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,ratio,ends,population,certificate⟩ := by
 cases ratio <;> cases ends <;> cases population <;> cases certificate <;> rfl

theorem sourceDecisionBlock1010 (ratio : Ratio) (ends : Ends) (population : Population) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,ratio,ends,population,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,ratio,ends,population,certificate⟩ := by
 cases ratio <;> cases ends <;> cases population <;> cases certificate <;> rfl

theorem sourceDecisionBlock1011 (ratio : Ratio) (ends : Ends) (population : Population) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,ratio,ends,population,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,ratio,ends,population,certificate⟩ := by
 cases ratio <;> cases ends <;> cases population <;> cases certificate <;> rfl

theorem sourceDecisionBlock1100 (ratio : Ratio) (ends : Ends) (population : Population) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,ratio,ends,population,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,ratio,ends,population,certificate⟩ := by
 cases ratio <;> cases ends <;> cases population <;> cases certificate <;> rfl

theorem sourceDecisionBlock1101 (ratio : Ratio) (ends : Ends) (population : Population) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,ratio,ends,population,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,ratio,ends,population,certificate⟩ := by
 cases ratio <;> cases ends <;> cases population <;> cases certificate <;> rfl

theorem sourceDecisionBlock1110 (ratio : Ratio) (ends : Ends) (population : Population) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,ratio,ends,population,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,ratio,ends,population,certificate⟩ := by
 cases ratio <;> cases ends <;> cases population <;> cases certificate <;> rfl

theorem sourceDecisionBlock1111 (ratio : Ratio) (ends : Ends) (population : Population) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,ratio,ends,population,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,ratio,ends,population,certificate⟩ := by
 cases ratio <;> cases ends <;> cases population <;> cases certificate <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk carrier «repeat» extent mass ratio ends population certificate =>
  cases carrier <;> cases «repeat» <;> cases extent <;> cases mass
  · exact sourceDecisionBlock0000 ratio ends population certificate
  · exact sourceDecisionBlock0001 ratio ends population certificate
  · exact sourceDecisionBlock0010 ratio ends population certificate
  · exact sourceDecisionBlock0011 ratio ends population certificate
  · exact sourceDecisionBlock0100 ratio ends population certificate
  · exact sourceDecisionBlock0101 ratio ends population certificate
  · exact sourceDecisionBlock0110 ratio ends population certificate
  · exact sourceDecisionBlock0111 ratio ends population certificate
  · exact sourceDecisionBlock1000 ratio ends population certificate
  · exact sourceDecisionBlock1001 ratio ends population certificate
  · exact sourceDecisionBlock1010 ratio ends population certificate
  · exact sourceDecisionBlock1011 ratio ends population certificate
  · exact sourceDecisionBlock1100 ratio ends population certificate
  · exact sourceDecisionBlock1101 ratio ends population certificate
  · exact sourceDecisionBlock1110 ratio ends population certificate
  · exact sourceDecisionBlock1111 ratio ends population certificate

theorem carrierCriterion (value : Carrier) : SFT.Host.Text.equal (carrierName value) "one-complete-finite-chain-carrier" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem repeatCriterion (value : Repeat) : SFT.Host.Text.equal (repeatName value) "held-repeat-unit-identity" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem extentCriterion (value : Extent) : SFT.Host.Text.equal (extentName value) "positive-exact-repeat-count" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem massCriterion (value : Mass) : SFT.Host.Text.equal (massName value) "repeat-supported-mass-separated-from-ends" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem ratioCriterion (value : Ratio) : SFT.Host.Text.equal (ratioName value) "exact-positive-rational-relation" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem endsCriterion (value : Ends) : SFT.Host.Text.equal (endsName value) "terminal-support-retained" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem populationCriterion (value : Population) : SFT.Host.Text.equal (populationName value) "per-chain-result-before-population-summary" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem certificateCriterion (value : Certificate) : SFT.Host.Text.equal (certificateName value) "chain-repeat-end-and-ratio-trace" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [carrierCriterion, repeatCriterion, extentCriterion, massCriterion, ratioCriterion, endsCriterion, populationCriterion, certificateCriterion]
  cases c with
  | mk carrier «repeat» extent mass ratio ends population certificate =>
    cases carrier <;> cases «repeat» <;> cases extent <;> cases mass <;> cases ratio <;> cases ends <;> cases population <;> cases certificate
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.carrier = .admitted ∧ c.«repeat» = .admitted ∧ c.extent = .admitted ∧ c.mass = .admitted ∧ c.ratio = .admitted ∧ c.ends = .admitted ∧ c.population = .admitted ∧ c.certificate = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk carrier «repeat» extent mass ratio ends population certificate =>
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

theorem repeat_rejected_rejected (c : Candidate) (h : c.«repeat» = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.«repeat» eq
    rw [h] at field
    cases field

theorem extent_rejected_rejected (c : Candidate) (h : c.extent = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.extent eq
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

theorem ends_rejected_rejected (c : Candidate) (h : c.ends = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.ends eq
    rw [h] at field
    cases field

theorem population_rejected_rejected (c : Candidate) (h : c.population = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.population eq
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

end SFT.Chemistry.DegreeOfPolymerizationGrammar
