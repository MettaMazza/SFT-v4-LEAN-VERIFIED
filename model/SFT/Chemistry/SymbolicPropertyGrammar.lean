import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.SymbolicPropertyGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Input where
  | rejected | admitted

def inputName : Input → String
  | .rejected => "unparsed-chemical-name"
  | .admitted => "held-canonical-chemical-carrier"

inductive Property where
  | rejected | admitted

def propertyName : Property → String
  | .rejected => "opaque-prediction-target"
  | .admitted => "registered-admitted-property-law"

inductive Arithmetic where
  | rejected | admitted

def arithmeticName : Arithmetic → String
  | .rejected => "floating-or-continuum-evaluator"
  | .admitted => "exact-count-and-rational-arithmetic"

inductive Dependencies where
  | rejected | admitted

def dependenciesName : Dependencies → String
  | .rejected => "hidden-library-model"
  | .admitted => "complete-admitted-dependency-trace"

inductive Units where
  | rejected | admitted

def unitsName : Units → String
  | .rejected => "unitless-number"
  | .admitted => "held-unit-and-correspondence-boundary"

inductive Uncertainty where
  | rejected | admitted

def uncertaintyName : Uncertainty → String
  | .rejected => "discarded-source-bound"
  | .admitted => "exact-bound-and-status-custody"

inductive Unsupported where
  | rejected | admitted

def unsupportedName : Unsupported → String
  | .rejected => "silent-extrapolation"
  | .admitted => "missing-distinction-halt"

inductive Certificate where
  | rejected | admitted

def certificateName : Certificate → String
  | .rejected => "value-only-output"
  | .admitted => "input-law-steps-result-certificate"

set_option genInjectivity false in
structure Candidate where
  input : Input
  property : Property
  arithmetic : Arithmetic
  dependencies : Dependencies
  units : Units
  uncertainty : Uncertainty
  unsupported : Unsupported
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


def sourceFields (c : Candidate) : List String := [inputName c.input, propertyName c.property, arithmeticName c.arithmetic, dependenciesName c.dependencies, unitsName c.units, uncertaintyName c.uncertainty, unsupportedName c.unsupported, certificateName c.certificate]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "input=" (inputName c.input), SFT.Host.Text.append "property=" (propertyName c.property), SFT.Host.Text.append "arithmetic=" (arithmeticName c.arithmetic), SFT.Host.Text.append "dependencies=" (dependenciesName c.dependencies), SFT.Host.Text.append "units=" (unitsName c.units), SFT.Host.Text.append "uncertainty=" (uncertaintyName c.uncertainty), SFT.Host.Text.append "unsupported=" (unsupportedName c.unsupported), SFT.Host.Text.append "certificate=" (certificateName c.certificate)]
def survivorId : String := "held-canonical-chemical-carrier__registered-admitted-property-law__exact-count-and-rational-arithmetic__complete-admitted-dependency-trace__held-unit-and-correspondence-boundary__exact-bound-and-status-custody__missing-distinction-halt__input-law-steps-result-certificate"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (inputName c.input) "held-canonical-chemical-carrier" &&
  SFT.Host.Text.equal (propertyName c.property) "registered-admitted-property-law" &&
  SFT.Host.Text.equal (arithmeticName c.arithmetic) "exact-count-and-rational-arithmetic" &&
  SFT.Host.Text.equal (dependenciesName c.dependencies) "complete-admitted-dependency-trace" &&
  SFT.Host.Text.equal (unitsName c.units) "held-unit-and-correspondence-boundary" &&
  SFT.Host.Text.equal (uncertaintyName c.uncertainty) "exact-bound-and-status-custody" &&
  SFT.Host.Text.equal (unsupportedName c.unsupported) "missing-distinction-halt" &&
  SFT.Host.Text.equal (certificateName c.certificate) "input-law-steps-result-certificate"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (inputName c.input) "held-canonical-chemical-carrier") then "unparsed-chemical-name closes a distinction required by input." else
  if !(SFT.Host.Text.equal (propertyName c.property) "registered-admitted-property-law") then "opaque-prediction-target closes a distinction required by property." else
  if !(SFT.Host.Text.equal (arithmeticName c.arithmetic) "exact-count-and-rational-arithmetic") then "floating-or-continuum-evaluator closes a distinction required by arithmetic." else
  if !(SFT.Host.Text.equal (dependenciesName c.dependencies) "complete-admitted-dependency-trace") then "hidden-library-model closes a distinction required by dependencies." else
  if !(SFT.Host.Text.equal (unitsName c.units) "held-unit-and-correspondence-boundary") then "unitless-number closes a distinction required by units." else
  if !(SFT.Host.Text.equal (uncertaintyName c.uncertainty) "exact-bound-and-status-custody") then "discarded-source-bound closes a distinction required by uncertainty." else
  if !(SFT.Host.Text.equal (unsupportedName c.unsupported) "missing-distinction-halt") then "silent-extrapolation closes a distinction required by unsupported." else
  if !(SFT.Host.Text.equal (certificateName c.certificate) "input-law-steps-result-certificate") then "value-only-output closes a distinction required by certificate." else
  "held-canonical-chemical-carrier__registered-admitted-property-law__exact-count-and-rational-arithmetic__complete-admitted-dependency-trace__held-unit-and-correspondence-boundary__exact-bound-and-status-custody__missing-distinction-halt__input-law-steps-result-certificate"

def generationRule : String := "Generate the literal product of the eight frozen COMP-012 chemical-information custody decisions."
def grammarBoundary : String := "Eight binary dimensions exhaust the registered COMP-012 identity, exact-support, equivalence, provenance, falsification and extension forms; 2^8 = 256 generated candidates."

def candidates : List Candidate :=
  ([Input.rejected,Input.admitted]).flatMap fun input =>
  ([Property.rejected,Property.admitted]).flatMap fun property =>
  ([Arithmetic.rejected,Arithmetic.admitted]).flatMap fun arithmetic =>
  ([Dependencies.rejected,Dependencies.admitted]).flatMap fun dependencies =>
  ([Units.rejected,Units.admitted]).flatMap fun units =>
  ([Uncertainty.rejected,Uncertainty.admitted]).flatMap fun uncertainty =>
  ([Unsupported.rejected,Unsupported.admitted]).flatMap fun unsupported =>
  ([Certificate.rejected,Certificate.admitted]).map fun certificate =>
  ⟨input,property,arithmetic,dependencies,units,uncertainty,unsupported,certificate⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk input property arithmetic dependencies units uncertainty unsupported certificate =>
    have hinput : input ∈ [Input.rejected,Input.admitted] := by
      cases input <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hproperty : property ∈ [Property.rejected,Property.admitted] := by
      cases property <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have harithmetic : arithmetic ∈ [Arithmetic.rejected,Arithmetic.admitted] := by
      cases arithmetic <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hdependencies : dependencies ∈ [Dependencies.rejected,Dependencies.admitted] := by
      cases dependencies <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hunits : units ∈ [Units.rejected,Units.admitted] := by
      cases units <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have huncertainty : uncertainty ∈ [Uncertainty.rejected,Uncertainty.admitted] := by
      cases uncertainty <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hunsupported : unsupported ∈ [Unsupported.rejected,Unsupported.admitted] := by
      cases unsupported <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcertificate : certificate ∈ [Certificate.rejected,Certificate.admitted] := by
      cases certificate <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ input _ hinput
    apply CommonRefinement.memFlatMap _ _ property _ hproperty
    apply CommonRefinement.memFlatMap _ _ arithmetic _ harithmetic
    apply CommonRefinement.memFlatMap _ _ dependencies _ hdependencies
    apply CommonRefinement.memFlatMap _ _ units _ hunits
    apply CommonRefinement.memFlatMap _ _ uncertainty _ huncertainty
    apply CommonRefinement.memFlatMap _ _ unsupported _ hunsupported
    exact Count.TraceDerivation.memMap _ certificate _ hcertificate

theorem sourceDecisionBlock0000 (units : Units) (uncertainty : Uncertainty) (unsupported : Unsupported) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,units,uncertainty,unsupported,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,units,uncertainty,unsupported,certificate⟩ := by
 cases units <;> cases uncertainty <;> cases unsupported <;> cases certificate <;> rfl

theorem sourceDecisionBlock0001 (units : Units) (uncertainty : Uncertainty) (unsupported : Unsupported) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,units,uncertainty,unsupported,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,units,uncertainty,unsupported,certificate⟩ := by
 cases units <;> cases uncertainty <;> cases unsupported <;> cases certificate <;> rfl

theorem sourceDecisionBlock0010 (units : Units) (uncertainty : Uncertainty) (unsupported : Unsupported) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,units,uncertainty,unsupported,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,units,uncertainty,unsupported,certificate⟩ := by
 cases units <;> cases uncertainty <;> cases unsupported <;> cases certificate <;> rfl

theorem sourceDecisionBlock0011 (units : Units) (uncertainty : Uncertainty) (unsupported : Unsupported) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,units,uncertainty,unsupported,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,units,uncertainty,unsupported,certificate⟩ := by
 cases units <;> cases uncertainty <;> cases unsupported <;> cases certificate <;> rfl

theorem sourceDecisionBlock0100 (units : Units) (uncertainty : Uncertainty) (unsupported : Unsupported) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,units,uncertainty,unsupported,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,units,uncertainty,unsupported,certificate⟩ := by
 cases units <;> cases uncertainty <;> cases unsupported <;> cases certificate <;> rfl

theorem sourceDecisionBlock0101 (units : Units) (uncertainty : Uncertainty) (unsupported : Unsupported) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,units,uncertainty,unsupported,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,units,uncertainty,unsupported,certificate⟩ := by
 cases units <;> cases uncertainty <;> cases unsupported <;> cases certificate <;> rfl

theorem sourceDecisionBlock0110 (units : Units) (uncertainty : Uncertainty) (unsupported : Unsupported) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,units,uncertainty,unsupported,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,units,uncertainty,unsupported,certificate⟩ := by
 cases units <;> cases uncertainty <;> cases unsupported <;> cases certificate <;> rfl

theorem sourceDecisionBlock0111 (units : Units) (uncertainty : Uncertainty) (unsupported : Unsupported) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,units,uncertainty,unsupported,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,units,uncertainty,unsupported,certificate⟩ := by
 cases units <;> cases uncertainty <;> cases unsupported <;> cases certificate <;> rfl

theorem sourceDecisionBlock1000 (units : Units) (uncertainty : Uncertainty) (unsupported : Unsupported) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,units,uncertainty,unsupported,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,units,uncertainty,unsupported,certificate⟩ := by
 cases units <;> cases uncertainty <;> cases unsupported <;> cases certificate <;> rfl

theorem sourceDecisionBlock1001 (units : Units) (uncertainty : Uncertainty) (unsupported : Unsupported) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,units,uncertainty,unsupported,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,units,uncertainty,unsupported,certificate⟩ := by
 cases units <;> cases uncertainty <;> cases unsupported <;> cases certificate <;> rfl

theorem sourceDecisionBlock1010 (units : Units) (uncertainty : Uncertainty) (unsupported : Unsupported) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,units,uncertainty,unsupported,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,units,uncertainty,unsupported,certificate⟩ := by
 cases units <;> cases uncertainty <;> cases unsupported <;> cases certificate <;> rfl

theorem sourceDecisionBlock1011 (units : Units) (uncertainty : Uncertainty) (unsupported : Unsupported) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,units,uncertainty,unsupported,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,units,uncertainty,unsupported,certificate⟩ := by
 cases units <;> cases uncertainty <;> cases unsupported <;> cases certificate <;> rfl

theorem sourceDecisionBlock1100 (units : Units) (uncertainty : Uncertainty) (unsupported : Unsupported) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,units,uncertainty,unsupported,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,units,uncertainty,unsupported,certificate⟩ := by
 cases units <;> cases uncertainty <;> cases unsupported <;> cases certificate <;> rfl

theorem sourceDecisionBlock1101 (units : Units) (uncertainty : Uncertainty) (unsupported : Unsupported) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,units,uncertainty,unsupported,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,units,uncertainty,unsupported,certificate⟩ := by
 cases units <;> cases uncertainty <;> cases unsupported <;> cases certificate <;> rfl

theorem sourceDecisionBlock1110 (units : Units) (uncertainty : Uncertainty) (unsupported : Unsupported) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,units,uncertainty,unsupported,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,units,uncertainty,unsupported,certificate⟩ := by
 cases units <;> cases uncertainty <;> cases unsupported <;> cases certificate <;> rfl

theorem sourceDecisionBlock1111 (units : Units) (uncertainty : Uncertainty) (unsupported : Unsupported) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,units,uncertainty,unsupported,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,units,uncertainty,unsupported,certificate⟩ := by
 cases units <;> cases uncertainty <;> cases unsupported <;> cases certificate <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk input property arithmetic dependencies units uncertainty unsupported certificate =>
  cases input <;> cases property <;> cases arithmetic <;> cases dependencies
  · exact sourceDecisionBlock0000 units uncertainty unsupported certificate
  · exact sourceDecisionBlock0001 units uncertainty unsupported certificate
  · exact sourceDecisionBlock0010 units uncertainty unsupported certificate
  · exact sourceDecisionBlock0011 units uncertainty unsupported certificate
  · exact sourceDecisionBlock0100 units uncertainty unsupported certificate
  · exact sourceDecisionBlock0101 units uncertainty unsupported certificate
  · exact sourceDecisionBlock0110 units uncertainty unsupported certificate
  · exact sourceDecisionBlock0111 units uncertainty unsupported certificate
  · exact sourceDecisionBlock1000 units uncertainty unsupported certificate
  · exact sourceDecisionBlock1001 units uncertainty unsupported certificate
  · exact sourceDecisionBlock1010 units uncertainty unsupported certificate
  · exact sourceDecisionBlock1011 units uncertainty unsupported certificate
  · exact sourceDecisionBlock1100 units uncertainty unsupported certificate
  · exact sourceDecisionBlock1101 units uncertainty unsupported certificate
  · exact sourceDecisionBlock1110 units uncertainty unsupported certificate
  · exact sourceDecisionBlock1111 units uncertainty unsupported certificate

theorem inputCriterion (value : Input) : SFT.Host.Text.equal (inputName value) "held-canonical-chemical-carrier" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem propertyCriterion (value : Property) : SFT.Host.Text.equal (propertyName value) "registered-admitted-property-law" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem arithmeticCriterion (value : Arithmetic) : SFT.Host.Text.equal (arithmeticName value) "exact-count-and-rational-arithmetic" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem dependenciesCriterion (value : Dependencies) : SFT.Host.Text.equal (dependenciesName value) "complete-admitted-dependency-trace" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem unitsCriterion (value : Units) : SFT.Host.Text.equal (unitsName value) "held-unit-and-correspondence-boundary" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem uncertaintyCriterion (value : Uncertainty) : SFT.Host.Text.equal (uncertaintyName value) "exact-bound-and-status-custody" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem unsupportedCriterion (value : Unsupported) : SFT.Host.Text.equal (unsupportedName value) "missing-distinction-halt" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem certificateCriterion (value : Certificate) : SFT.Host.Text.equal (certificateName value) "input-law-steps-result-certificate" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [inputCriterion, propertyCriterion, arithmeticCriterion, dependenciesCriterion, unitsCriterion, uncertaintyCriterion, unsupportedCriterion, certificateCriterion]
  cases c with
  | mk input property arithmetic dependencies units uncertainty unsupported certificate =>
    cases input <;> cases property <;> cases arithmetic <;> cases dependencies <;> cases units <;> cases uncertainty <;> cases unsupported <;> cases certificate
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.input = .admitted ∧ c.property = .admitted ∧ c.arithmetic = .admitted ∧ c.dependencies = .admitted ∧ c.units = .admitted ∧ c.uncertainty = .admitted ∧ c.unsupported = .admitted ∧ c.certificate = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk input property arithmetic dependencies units uncertainty unsupported certificate =>
      obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩ := h
      cases h0; cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7
      rfl

theorem input_rejected_rejected (c : Candidate) (h : c.input = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.input eq
    rw [h] at field
    cases field

theorem property_rejected_rejected (c : Candidate) (h : c.property = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.property eq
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

theorem dependencies_rejected_rejected (c : Candidate) (h : c.dependencies = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.dependencies eq
    rw [h] at field
    cases field

theorem units_rejected_rejected (c : Candidate) (h : c.units = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.units eq
    rw [h] at field
    cases field

theorem uncertainty_rejected_rejected (c : Candidate) (h : c.uncertainty = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.uncertainty eq
    rw [h] at field
    cases field

theorem unsupported_rejected_rejected (c : Candidate) (h : c.unsupported = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.unsupported eq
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

end SFT.Chemistry.SymbolicPropertyGrammar
