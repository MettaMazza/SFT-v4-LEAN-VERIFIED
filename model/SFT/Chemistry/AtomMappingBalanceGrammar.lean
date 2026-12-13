import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.AtomMappingBalanceGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Sources where
  | rejected | admitted

def sourcesName : Sources → String
  | .rejected => "unmapped-reactant-string"
  | .admitted => "held-reactant-atom-support"

inductive Products where
  | rejected | admitted

def productsName : Products → String
  | .rejected => "unmapped-product-string"
  | .admitted => "held-product-atom-support"

inductive Mapping where
  | rejected | admitted

def mappingName : Mapping → String
  | .rejected => "partial-atom-map"
  | .admitted => "complete-source-product-carrier-bijection"

inductive Elements where
  | rejected | admitted

def elementsName : Elements → String
  | .rejected => "mass-total-only-balance"
  | .admitted => "element-by-element-conservation"

inductive Isotopes where
  | rejected | admitted

def isotopesName : Isotopes → String
  | .rejected => "isotope-label-erasure"
  | .admitted => "isotope-carrier-conservation"

inductive Charge where
  | rejected | admitted

def chargeName : Charge → String
  | .rejected => "signed-net-only-balance"
  | .admitted => "held-charge-hand-and-magnitude-custody"

inductive Components where
  | rejected | admitted

def componentsName : Components → String
  | .rejected => "selected-main-component"
  | .admitted => "all-reactant-product-components-retained"

inductive Certificate where
  | rejected | admitted

def certificateName : Certificate → String
  | .rejected => "balanced-boolean-only"
  | .admitted => "mapping-inventory-and-change-certificate"

set_option genInjectivity false in
structure Candidate where
  sources : Sources
  products : Products
  mapping : Mapping
  elements : Elements
  isotopes : Isotopes
  charge : Charge
  components : Components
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


def sourceFields (c : Candidate) : List String := [sourcesName c.sources, productsName c.products, mappingName c.mapping, elementsName c.elements, isotopesName c.isotopes, chargeName c.charge, componentsName c.components, certificateName c.certificate]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "sources=" (sourcesName c.sources), SFT.Host.Text.append "products=" (productsName c.products), SFT.Host.Text.append "mapping=" (mappingName c.mapping), SFT.Host.Text.append "elements=" (elementsName c.elements), SFT.Host.Text.append "isotopes=" (isotopesName c.isotopes), SFT.Host.Text.append "charge=" (chargeName c.charge), SFT.Host.Text.append "components=" (componentsName c.components), SFT.Host.Text.append "certificate=" (certificateName c.certificate)]
def survivorId : String := "held-reactant-atom-support__held-product-atom-support__complete-source-product-carrier-bijection__element-by-element-conservation__isotope-carrier-conservation__held-charge-hand-and-magnitude-custody__all-reactant-product-components-retained__mapping-inventory-and-change-certificate"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (sourcesName c.sources) "held-reactant-atom-support" &&
  SFT.Host.Text.equal (productsName c.products) "held-product-atom-support" &&
  SFT.Host.Text.equal (mappingName c.mapping) "complete-source-product-carrier-bijection" &&
  SFT.Host.Text.equal (elementsName c.elements) "element-by-element-conservation" &&
  SFT.Host.Text.equal (isotopesName c.isotopes) "isotope-carrier-conservation" &&
  SFT.Host.Text.equal (chargeName c.charge) "held-charge-hand-and-magnitude-custody" &&
  SFT.Host.Text.equal (componentsName c.components) "all-reactant-product-components-retained" &&
  SFT.Host.Text.equal (certificateName c.certificate) "mapping-inventory-and-change-certificate"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (sourcesName c.sources) "held-reactant-atom-support") then "unmapped-reactant-string closes a distinction required by sources." else
  if !(SFT.Host.Text.equal (productsName c.products) "held-product-atom-support") then "unmapped-product-string closes a distinction required by products." else
  if !(SFT.Host.Text.equal (mappingName c.mapping) "complete-source-product-carrier-bijection") then "partial-atom-map closes a distinction required by mapping." else
  if !(SFT.Host.Text.equal (elementsName c.elements) "element-by-element-conservation") then "mass-total-only-balance closes a distinction required by elements." else
  if !(SFT.Host.Text.equal (isotopesName c.isotopes) "isotope-carrier-conservation") then "isotope-label-erasure closes a distinction required by isotopes." else
  if !(SFT.Host.Text.equal (chargeName c.charge) "held-charge-hand-and-magnitude-custody") then "signed-net-only-balance closes a distinction required by charge." else
  if !(SFT.Host.Text.equal (componentsName c.components) "all-reactant-product-components-retained") then "selected-main-component closes a distinction required by components." else
  if !(SFT.Host.Text.equal (certificateName c.certificate) "mapping-inventory-and-change-certificate") then "balanced-boolean-only closes a distinction required by certificate." else
  "held-reactant-atom-support__held-product-atom-support__complete-source-product-carrier-bijection__element-by-element-conservation__isotope-carrier-conservation__held-charge-hand-and-magnitude-custody__all-reactant-product-components-retained__mapping-inventory-and-change-certificate"

def generationRule : String := "Generate the literal product of the eight frozen COMP-008 chemical-information custody decisions."
def grammarBoundary : String := "Eight binary dimensions exhaust the registered COMP-008 identity, exact-support, equivalence, provenance, falsification and extension forms; 2^8 = 256 generated candidates."

def candidates : List Candidate :=
  ([Sources.rejected,Sources.admitted]).flatMap fun sources =>
  ([Products.rejected,Products.admitted]).flatMap fun products =>
  ([Mapping.rejected,Mapping.admitted]).flatMap fun mapping =>
  ([Elements.rejected,Elements.admitted]).flatMap fun elements =>
  ([Isotopes.rejected,Isotopes.admitted]).flatMap fun isotopes =>
  ([Charge.rejected,Charge.admitted]).flatMap fun charge =>
  ([Components.rejected,Components.admitted]).flatMap fun components =>
  ([Certificate.rejected,Certificate.admitted]).map fun certificate =>
  ⟨sources,products,mapping,elements,isotopes,charge,components,certificate⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk sources products mapping elements isotopes charge components certificate =>
    have hsources : sources ∈ [Sources.rejected,Sources.admitted] := by
      cases sources <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hproducts : products ∈ [Products.rejected,Products.admitted] := by
      cases products <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hmapping : mapping ∈ [Mapping.rejected,Mapping.admitted] := by
      cases mapping <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have helements : elements ∈ [Elements.rejected,Elements.admitted] := by
      cases elements <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hisotopes : isotopes ∈ [Isotopes.rejected,Isotopes.admitted] := by
      cases isotopes <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcharge : charge ∈ [Charge.rejected,Charge.admitted] := by
      cases charge <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcomponents : components ∈ [Components.rejected,Components.admitted] := by
      cases components <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcertificate : certificate ∈ [Certificate.rejected,Certificate.admitted] := by
      cases certificate <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ sources _ hsources
    apply CommonRefinement.memFlatMap _ _ products _ hproducts
    apply CommonRefinement.memFlatMap _ _ mapping _ hmapping
    apply CommonRefinement.memFlatMap _ _ elements _ helements
    apply CommonRefinement.memFlatMap _ _ isotopes _ hisotopes
    apply CommonRefinement.memFlatMap _ _ charge _ hcharge
    apply CommonRefinement.memFlatMap _ _ components _ hcomponents
    exact Count.TraceDerivation.memMap _ certificate _ hcertificate

theorem sourceDecisionBlock0000 (isotopes : Isotopes) (charge : Charge) (components : Components) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,isotopes,charge,components,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,isotopes,charge,components,certificate⟩ := by
 cases isotopes <;> cases charge <;> cases components <;> cases certificate <;> rfl

theorem sourceDecisionBlock0001 (isotopes : Isotopes) (charge : Charge) (components : Components) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,isotopes,charge,components,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,isotopes,charge,components,certificate⟩ := by
 cases isotopes <;> cases charge <;> cases components <;> cases certificate <;> rfl

theorem sourceDecisionBlock0010 (isotopes : Isotopes) (charge : Charge) (components : Components) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,isotopes,charge,components,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,isotopes,charge,components,certificate⟩ := by
 cases isotopes <;> cases charge <;> cases components <;> cases certificate <;> rfl

theorem sourceDecisionBlock0011 (isotopes : Isotopes) (charge : Charge) (components : Components) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,isotopes,charge,components,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,isotopes,charge,components,certificate⟩ := by
 cases isotopes <;> cases charge <;> cases components <;> cases certificate <;> rfl

theorem sourceDecisionBlock0100 (isotopes : Isotopes) (charge : Charge) (components : Components) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,isotopes,charge,components,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,isotopes,charge,components,certificate⟩ := by
 cases isotopes <;> cases charge <;> cases components <;> cases certificate <;> rfl

theorem sourceDecisionBlock0101 (isotopes : Isotopes) (charge : Charge) (components : Components) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,isotopes,charge,components,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,isotopes,charge,components,certificate⟩ := by
 cases isotopes <;> cases charge <;> cases components <;> cases certificate <;> rfl

theorem sourceDecisionBlock0110 (isotopes : Isotopes) (charge : Charge) (components : Components) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,isotopes,charge,components,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,isotopes,charge,components,certificate⟩ := by
 cases isotopes <;> cases charge <;> cases components <;> cases certificate <;> rfl

theorem sourceDecisionBlock0111 (isotopes : Isotopes) (charge : Charge) (components : Components) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,isotopes,charge,components,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,isotopes,charge,components,certificate⟩ := by
 cases isotopes <;> cases charge <;> cases components <;> cases certificate <;> rfl

theorem sourceDecisionBlock1000 (isotopes : Isotopes) (charge : Charge) (components : Components) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,isotopes,charge,components,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,isotopes,charge,components,certificate⟩ := by
 cases isotopes <;> cases charge <;> cases components <;> cases certificate <;> rfl

theorem sourceDecisionBlock1001 (isotopes : Isotopes) (charge : Charge) (components : Components) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,isotopes,charge,components,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,isotopes,charge,components,certificate⟩ := by
 cases isotopes <;> cases charge <;> cases components <;> cases certificate <;> rfl

theorem sourceDecisionBlock1010 (isotopes : Isotopes) (charge : Charge) (components : Components) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,isotopes,charge,components,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,isotopes,charge,components,certificate⟩ := by
 cases isotopes <;> cases charge <;> cases components <;> cases certificate <;> rfl

theorem sourceDecisionBlock1011 (isotopes : Isotopes) (charge : Charge) (components : Components) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,isotopes,charge,components,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,isotopes,charge,components,certificate⟩ := by
 cases isotopes <;> cases charge <;> cases components <;> cases certificate <;> rfl

theorem sourceDecisionBlock1100 (isotopes : Isotopes) (charge : Charge) (components : Components) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,isotopes,charge,components,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,isotopes,charge,components,certificate⟩ := by
 cases isotopes <;> cases charge <;> cases components <;> cases certificate <;> rfl

theorem sourceDecisionBlock1101 (isotopes : Isotopes) (charge : Charge) (components : Components) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,isotopes,charge,components,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,isotopes,charge,components,certificate⟩ := by
 cases isotopes <;> cases charge <;> cases components <;> cases certificate <;> rfl

theorem sourceDecisionBlock1110 (isotopes : Isotopes) (charge : Charge) (components : Components) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,isotopes,charge,components,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,isotopes,charge,components,certificate⟩ := by
 cases isotopes <;> cases charge <;> cases components <;> cases certificate <;> rfl

theorem sourceDecisionBlock1111 (isotopes : Isotopes) (charge : Charge) (components : Components) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,isotopes,charge,components,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,isotopes,charge,components,certificate⟩ := by
 cases isotopes <;> cases charge <;> cases components <;> cases certificate <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk sources products mapping elements isotopes charge components certificate =>
  cases sources <;> cases products <;> cases mapping <;> cases elements
  · exact sourceDecisionBlock0000 isotopes charge components certificate
  · exact sourceDecisionBlock0001 isotopes charge components certificate
  · exact sourceDecisionBlock0010 isotopes charge components certificate
  · exact sourceDecisionBlock0011 isotopes charge components certificate
  · exact sourceDecisionBlock0100 isotopes charge components certificate
  · exact sourceDecisionBlock0101 isotopes charge components certificate
  · exact sourceDecisionBlock0110 isotopes charge components certificate
  · exact sourceDecisionBlock0111 isotopes charge components certificate
  · exact sourceDecisionBlock1000 isotopes charge components certificate
  · exact sourceDecisionBlock1001 isotopes charge components certificate
  · exact sourceDecisionBlock1010 isotopes charge components certificate
  · exact sourceDecisionBlock1011 isotopes charge components certificate
  · exact sourceDecisionBlock1100 isotopes charge components certificate
  · exact sourceDecisionBlock1101 isotopes charge components certificate
  · exact sourceDecisionBlock1110 isotopes charge components certificate
  · exact sourceDecisionBlock1111 isotopes charge components certificate

theorem sourcesCriterion (value : Sources) : SFT.Host.Text.equal (sourcesName value) "held-reactant-atom-support" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem productsCriterion (value : Products) : SFT.Host.Text.equal (productsName value) "held-product-atom-support" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem mappingCriterion (value : Mapping) : SFT.Host.Text.equal (mappingName value) "complete-source-product-carrier-bijection" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem elementsCriterion (value : Elements) : SFT.Host.Text.equal (elementsName value) "element-by-element-conservation" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem isotopesCriterion (value : Isotopes) : SFT.Host.Text.equal (isotopesName value) "isotope-carrier-conservation" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem chargeCriterion (value : Charge) : SFT.Host.Text.equal (chargeName value) "held-charge-hand-and-magnitude-custody" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem componentsCriterion (value : Components) : SFT.Host.Text.equal (componentsName value) "all-reactant-product-components-retained" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem certificateCriterion (value : Certificate) : SFT.Host.Text.equal (certificateName value) "mapping-inventory-and-change-certificate" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [sourcesCriterion, productsCriterion, mappingCriterion, elementsCriterion, isotopesCriterion, chargeCriterion, componentsCriterion, certificateCriterion]
  cases c with
  | mk sources products mapping elements isotopes charge components certificate =>
    cases sources <;> cases products <;> cases mapping <;> cases elements <;> cases isotopes <;> cases charge <;> cases components <;> cases certificate
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.sources = .admitted ∧ c.products = .admitted ∧ c.mapping = .admitted ∧ c.elements = .admitted ∧ c.isotopes = .admitted ∧ c.charge = .admitted ∧ c.components = .admitted ∧ c.certificate = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk sources products mapping elements isotopes charge components certificate =>
      obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩ := h
      cases h0; cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7
      rfl

theorem sources_rejected_rejected (c : Candidate) (h : c.sources = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.sources eq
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

theorem mapping_rejected_rejected (c : Candidate) (h : c.mapping = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.mapping eq
    rw [h] at field
    cases field

theorem elements_rejected_rejected (c : Candidate) (h : c.elements = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.elements eq
    rw [h] at field
    cases field

theorem isotopes_rejected_rejected (c : Candidate) (h : c.isotopes = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.isotopes eq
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

theorem components_rejected_rejected (c : Candidate) (h : c.components = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.components eq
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

end SFT.Chemistry.AtomMappingBalanceGrammar
