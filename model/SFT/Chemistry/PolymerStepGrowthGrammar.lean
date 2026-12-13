import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.PolymerStepGrowthGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Population where
  | rejected | admitted

def populationName : Population → String
  | .rejected => "mean-chain-only"
  | .admitted => "complete-molecule-and-reactive-group-population"

inductive Reaction where
  | rejected | admitted

def reactionName : Reaction → String
  | .rejected => "conversion-without-bond"
  | .admitted => "one-explicit-intermolecular-bond-transition"

inductive Components where
  | rejected | admitted

def componentsName : Components → String
  | .rejected => "component-count-untracked"
  | .admitted => "each-bond-merges-two-components"

inductive Groups where
  | rejected | admitted

def groupsName : Groups → String
  | .rejected => "reactive-groups-erased"
  | .admitted => "every-reactive-group-identity-retained"

inductive Products where
  | rejected | admitted

def productsName : Products → String
  | .rejected => "selected-chain-products"
  | .admitted => "all-connected-component-products"

inductive Cycles where
  | rejected | admitted

def cyclesName : Cycles → String
  | .rejected => "cycle-bond-counts-as-merge"
  | .admitted => "cycle-and-intermolecular-bonds-distinguished"

inductive Arithmetic where
  | rejected | admitted

def arithmeticName : Arithmetic → String
  | .rejected => "imported-conversion-equation"
  | .admitted => "exact-initial-minus-merge-count"

inductive Certificate where
  | rejected | admitted

def certificateName : Certificate → String
  | .rejected => "degree-only-output"
  | .admitted => "groups-bonds-components-products-and-boundary-trace"

set_option genInjectivity false in
structure Candidate where
  population : Population
  reaction : Reaction
  components : Components
  groups : Groups
  products : Products
  cycles : Cycles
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


def sourceFields (c : Candidate) : List String := [populationName c.population, reactionName c.reaction, componentsName c.components, groupsName c.groups, productsName c.products, cyclesName c.cycles, arithmeticName c.arithmetic, certificateName c.certificate]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "population=" (populationName c.population), SFT.Host.Text.append "reaction=" (reactionName c.reaction), SFT.Host.Text.append "components=" (componentsName c.components), SFT.Host.Text.append "groups=" (groupsName c.groups), SFT.Host.Text.append "products=" (productsName c.products), SFT.Host.Text.append "cycles=" (cyclesName c.cycles), SFT.Host.Text.append "arithmetic=" (arithmeticName c.arithmetic), SFT.Host.Text.append "certificate=" (certificateName c.certificate)]
def survivorId : String := "complete-molecule-and-reactive-group-population__one-explicit-intermolecular-bond-transition__each-bond-merges-two-components__every-reactive-group-identity-retained__all-connected-component-products__cycle-and-intermolecular-bonds-distinguished__exact-initial-minus-merge-count__groups-bonds-components-products-and-boundary-trace"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (populationName c.population) "complete-molecule-and-reactive-group-population" &&
  SFT.Host.Text.equal (reactionName c.reaction) "one-explicit-intermolecular-bond-transition" &&
  SFT.Host.Text.equal (componentsName c.components) "each-bond-merges-two-components" &&
  SFT.Host.Text.equal (groupsName c.groups) "every-reactive-group-identity-retained" &&
  SFT.Host.Text.equal (productsName c.products) "all-connected-component-products" &&
  SFT.Host.Text.equal (cyclesName c.cycles) "cycle-and-intermolecular-bonds-distinguished" &&
  SFT.Host.Text.equal (arithmeticName c.arithmetic) "exact-initial-minus-merge-count" &&
  SFT.Host.Text.equal (certificateName c.certificate) "groups-bonds-components-products-and-boundary-trace"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (populationName c.population) "complete-molecule-and-reactive-group-population") then "mean-chain-only closes a distinction required by population." else
  if !(SFT.Host.Text.equal (reactionName c.reaction) "one-explicit-intermolecular-bond-transition") then "conversion-without-bond closes a distinction required by reaction." else
  if !(SFT.Host.Text.equal (componentsName c.components) "each-bond-merges-two-components") then "component-count-untracked closes a distinction required by components." else
  if !(SFT.Host.Text.equal (groupsName c.groups) "every-reactive-group-identity-retained") then "reactive-groups-erased closes a distinction required by groups." else
  if !(SFT.Host.Text.equal (productsName c.products) "all-connected-component-products") then "selected-chain-products closes a distinction required by products." else
  if !(SFT.Host.Text.equal (cyclesName c.cycles) "cycle-and-intermolecular-bonds-distinguished") then "cycle-bond-counts-as-merge closes a distinction required by cycles." else
  if !(SFT.Host.Text.equal (arithmeticName c.arithmetic) "exact-initial-minus-merge-count") then "imported-conversion-equation closes a distinction required by arithmetic." else
  if !(SFT.Host.Text.equal (certificateName c.certificate) "groups-bonds-components-products-and-boundary-trace") then "degree-only-output closes a distinction required by certificate." else
  "complete-molecule-and-reactive-group-population__one-explicit-intermolecular-bond-transition__each-bond-merges-two-components__every-reactive-group-identity-retained__all-connected-component-products__cycle-and-intermolecular-bonds-distinguished__exact-initial-minus-merge-count__groups-bonds-components-products-and-boundary-trace"

def generationRule : String := "Generate the literal product of the eight frozen POLY-006 decisions."
def grammarBoundary : String := "The eight POLY-006 dimensions exhaust the registered carrier, operation, boundary and certificate distinctions."

def candidates : List Candidate :=
  ([Population.rejected,Population.admitted]).flatMap fun population =>
  ([Reaction.rejected,Reaction.admitted]).flatMap fun reaction =>
  ([Components.rejected,Components.admitted]).flatMap fun components =>
  ([Groups.rejected,Groups.admitted]).flatMap fun groups =>
  ([Products.rejected,Products.admitted]).flatMap fun products =>
  ([Cycles.rejected,Cycles.admitted]).flatMap fun cycles =>
  ([Arithmetic.rejected,Arithmetic.admitted]).flatMap fun arithmetic =>
  ([Certificate.rejected,Certificate.admitted]).map fun certificate =>
  ⟨population,reaction,components,groups,products,cycles,arithmetic,certificate⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk population reaction components groups products cycles arithmetic certificate =>
    have hpopulation : population ∈ [Population.rejected,Population.admitted] := by
      cases population <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hreaction : reaction ∈ [Reaction.rejected,Reaction.admitted] := by
      cases reaction <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcomponents : components ∈ [Components.rejected,Components.admitted] := by
      cases components <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hgroups : groups ∈ [Groups.rejected,Groups.admitted] := by
      cases groups <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hproducts : products ∈ [Products.rejected,Products.admitted] := by
      cases products <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcycles : cycles ∈ [Cycles.rejected,Cycles.admitted] := by
      cases cycles <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have harithmetic : arithmetic ∈ [Arithmetic.rejected,Arithmetic.admitted] := by
      cases arithmetic <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcertificate : certificate ∈ [Certificate.rejected,Certificate.admitted] := by
      cases certificate <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ population _ hpopulation
    apply CommonRefinement.memFlatMap _ _ reaction _ hreaction
    apply CommonRefinement.memFlatMap _ _ components _ hcomponents
    apply CommonRefinement.memFlatMap _ _ groups _ hgroups
    apply CommonRefinement.memFlatMap _ _ products _ hproducts
    apply CommonRefinement.memFlatMap _ _ cycles _ hcycles
    apply CommonRefinement.memFlatMap _ _ arithmetic _ harithmetic
    exact Count.TraceDerivation.memMap _ certificate _ hcertificate

theorem sourceDecisionBlock0000 (products : Products) (cycles : Cycles) (arithmetic : Arithmetic) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,products,cycles,arithmetic,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,products,cycles,arithmetic,certificate⟩ := by
 cases products <;> cases cycles <;> cases arithmetic <;> cases certificate <;> rfl

theorem sourceDecisionBlock0001 (products : Products) (cycles : Cycles) (arithmetic : Arithmetic) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,products,cycles,arithmetic,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,products,cycles,arithmetic,certificate⟩ := by
 cases products <;> cases cycles <;> cases arithmetic <;> cases certificate <;> rfl

theorem sourceDecisionBlock0010 (products : Products) (cycles : Cycles) (arithmetic : Arithmetic) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,products,cycles,arithmetic,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,products,cycles,arithmetic,certificate⟩ := by
 cases products <;> cases cycles <;> cases arithmetic <;> cases certificate <;> rfl

theorem sourceDecisionBlock0011 (products : Products) (cycles : Cycles) (arithmetic : Arithmetic) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,products,cycles,arithmetic,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,products,cycles,arithmetic,certificate⟩ := by
 cases products <;> cases cycles <;> cases arithmetic <;> cases certificate <;> rfl

theorem sourceDecisionBlock0100 (products : Products) (cycles : Cycles) (arithmetic : Arithmetic) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,products,cycles,arithmetic,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,products,cycles,arithmetic,certificate⟩ := by
 cases products <;> cases cycles <;> cases arithmetic <;> cases certificate <;> rfl

theorem sourceDecisionBlock0101 (products : Products) (cycles : Cycles) (arithmetic : Arithmetic) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,products,cycles,arithmetic,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,products,cycles,arithmetic,certificate⟩ := by
 cases products <;> cases cycles <;> cases arithmetic <;> cases certificate <;> rfl

theorem sourceDecisionBlock0110 (products : Products) (cycles : Cycles) (arithmetic : Arithmetic) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,products,cycles,arithmetic,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,products,cycles,arithmetic,certificate⟩ := by
 cases products <;> cases cycles <;> cases arithmetic <;> cases certificate <;> rfl

theorem sourceDecisionBlock0111 (products : Products) (cycles : Cycles) (arithmetic : Arithmetic) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,products,cycles,arithmetic,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,products,cycles,arithmetic,certificate⟩ := by
 cases products <;> cases cycles <;> cases arithmetic <;> cases certificate <;> rfl

theorem sourceDecisionBlock1000 (products : Products) (cycles : Cycles) (arithmetic : Arithmetic) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,products,cycles,arithmetic,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,products,cycles,arithmetic,certificate⟩ := by
 cases products <;> cases cycles <;> cases arithmetic <;> cases certificate <;> rfl

theorem sourceDecisionBlock1001 (products : Products) (cycles : Cycles) (arithmetic : Arithmetic) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,products,cycles,arithmetic,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,products,cycles,arithmetic,certificate⟩ := by
 cases products <;> cases cycles <;> cases arithmetic <;> cases certificate <;> rfl

theorem sourceDecisionBlock1010 (products : Products) (cycles : Cycles) (arithmetic : Arithmetic) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,products,cycles,arithmetic,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,products,cycles,arithmetic,certificate⟩ := by
 cases products <;> cases cycles <;> cases arithmetic <;> cases certificate <;> rfl

theorem sourceDecisionBlock1011 (products : Products) (cycles : Cycles) (arithmetic : Arithmetic) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,products,cycles,arithmetic,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,products,cycles,arithmetic,certificate⟩ := by
 cases products <;> cases cycles <;> cases arithmetic <;> cases certificate <;> rfl

theorem sourceDecisionBlock1100 (products : Products) (cycles : Cycles) (arithmetic : Arithmetic) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,products,cycles,arithmetic,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,products,cycles,arithmetic,certificate⟩ := by
 cases products <;> cases cycles <;> cases arithmetic <;> cases certificate <;> rfl

theorem sourceDecisionBlock1101 (products : Products) (cycles : Cycles) (arithmetic : Arithmetic) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,products,cycles,arithmetic,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,products,cycles,arithmetic,certificate⟩ := by
 cases products <;> cases cycles <;> cases arithmetic <;> cases certificate <;> rfl

theorem sourceDecisionBlock1110 (products : Products) (cycles : Cycles) (arithmetic : Arithmetic) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,products,cycles,arithmetic,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,products,cycles,arithmetic,certificate⟩ := by
 cases products <;> cases cycles <;> cases arithmetic <;> cases certificate <;> rfl

theorem sourceDecisionBlock1111 (products : Products) (cycles : Cycles) (arithmetic : Arithmetic) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,products,cycles,arithmetic,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,products,cycles,arithmetic,certificate⟩ := by
 cases products <;> cases cycles <;> cases arithmetic <;> cases certificate <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk population reaction components groups products cycles arithmetic certificate =>
  cases population <;> cases reaction <;> cases components <;> cases groups
  · exact sourceDecisionBlock0000 products cycles arithmetic certificate
  · exact sourceDecisionBlock0001 products cycles arithmetic certificate
  · exact sourceDecisionBlock0010 products cycles arithmetic certificate
  · exact sourceDecisionBlock0011 products cycles arithmetic certificate
  · exact sourceDecisionBlock0100 products cycles arithmetic certificate
  · exact sourceDecisionBlock0101 products cycles arithmetic certificate
  · exact sourceDecisionBlock0110 products cycles arithmetic certificate
  · exact sourceDecisionBlock0111 products cycles arithmetic certificate
  · exact sourceDecisionBlock1000 products cycles arithmetic certificate
  · exact sourceDecisionBlock1001 products cycles arithmetic certificate
  · exact sourceDecisionBlock1010 products cycles arithmetic certificate
  · exact sourceDecisionBlock1011 products cycles arithmetic certificate
  · exact sourceDecisionBlock1100 products cycles arithmetic certificate
  · exact sourceDecisionBlock1101 products cycles arithmetic certificate
  · exact sourceDecisionBlock1110 products cycles arithmetic certificate
  · exact sourceDecisionBlock1111 products cycles arithmetic certificate

theorem populationCriterion (value : Population) : SFT.Host.Text.equal (populationName value) "complete-molecule-and-reactive-group-population" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem reactionCriterion (value : Reaction) : SFT.Host.Text.equal (reactionName value) "one-explicit-intermolecular-bond-transition" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem componentsCriterion (value : Components) : SFT.Host.Text.equal (componentsName value) "each-bond-merges-two-components" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem groupsCriterion (value : Groups) : SFT.Host.Text.equal (groupsName value) "every-reactive-group-identity-retained" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem productsCriterion (value : Products) : SFT.Host.Text.equal (productsName value) "all-connected-component-products" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem cyclesCriterion (value : Cycles) : SFT.Host.Text.equal (cyclesName value) "cycle-and-intermolecular-bonds-distinguished" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem arithmeticCriterion (value : Arithmetic) : SFT.Host.Text.equal (arithmeticName value) "exact-initial-minus-merge-count" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem certificateCriterion (value : Certificate) : SFT.Host.Text.equal (certificateName value) "groups-bonds-components-products-and-boundary-trace" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [populationCriterion, reactionCriterion, componentsCriterion, groupsCriterion, productsCriterion, cyclesCriterion, arithmeticCriterion, certificateCriterion]
  cases c with
  | mk population reaction components groups products cycles arithmetic certificate =>
    cases population <;> cases reaction <;> cases components <;> cases groups <;> cases products <;> cases cycles <;> cases arithmetic <;> cases certificate
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.population = .admitted ∧ c.reaction = .admitted ∧ c.components = .admitted ∧ c.groups = .admitted ∧ c.products = .admitted ∧ c.cycles = .admitted ∧ c.arithmetic = .admitted ∧ c.certificate = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk population reaction components groups products cycles arithmetic certificate =>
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

theorem reaction_rejected_rejected (c : Candidate) (h : c.reaction = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.reaction eq
    rw [h] at field
    cases field

theorem components_rejected_rejected (c : Candidate) (h : c.components = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.components eq
    rw [h] at field
    cases field

theorem groups_rejected_rejected (c : Candidate) (h : c.groups = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.groups eq
    rw [h] at field
    cases field

theorem products_rejected_rejected (c : Candidate) (h : c.products = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.products eq
    rw [h] at field
    cases field

theorem cycles_rejected_rejected (c : Candidate) (h : c.cycles = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.cycles eq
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

end SFT.Chemistry.PolymerStepGrowthGrammar
