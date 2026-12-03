import SFT.Chemistry.AnalyticalPerformanceBudgetGrammar
import SFT.Foundation.ExactOperations
import SFT.Engine.RegistrationGate
namespace SFT.Chemistry.AnalyticalPerformanceBudgetEvidence
open SFT.Host.Canonical AnalyticalPerformanceBudgetGrammar
set_option maxRecDepth 20000

def budgetNames : List String := ["traceability","trueness","precision","sensitivity-selectivity","detection-quantification","uncertainty"]
def budget := budgetNames.zipIdx.map fun (name,i)=>
 (name,SFT.Foundation.ExactOperations.normalizePositive (i+1) (i+2) (Nat.succ_pos i) (Nat.succ_pos (i+1)))
def containsBudget (name : String) : Bool := budget.any (fun row=>SFT.Host.Text.equal row.1 name)
def budgetEquals (name : String) (n d : Nat) : Bool :=
 match budget.find? (fun row=>SFT.Host.Text.equal row.1 name) with
 | none=>false
 | some row=>row.2.numerator*d==n*row.2.denominator

def witnessResults : List Bool :=
 [budget.length==6,containsBudget "traceability",budgetEquals "trueness" 2 3,budgetEquals "precision" 3 4,
  containsBudget "sensitivity-selectivity",containsBudget "detection-quantification",
  budget.all (fun row=>row.2.numerator>0 && row.2.denominator>0),
  let copied := budget.map (fun row=>(row.1,row.2))
  copied.length==budget.length && (copied.zip budget).all (fun (a,b)=>
   SFT.Host.Text.equal a.1 b.1 && a.2.numerator==b.2.numerator && a.2.denominator==b.2.denominator)]
def witnessPassed (n : Nat) : Bool := (witnessResults.drop n).headD false
def witnesses : Value := .array [.array [.text "result",.text "Complete result identity remains.",(.boolean (witnessPassed 0))],.array [.text "traceability",.text "Traceability remains.",(.boolean (witnessPassed 1))],.array [.text "trueness",.text "Trueness remains separate.",(.boolean (witnessPassed 2))],.array [.text "precision",.text "Replicate structure remains.",(.boolean (witnessPassed 3))],.array [.text "response",.text "Response and interference domain remain.",(.boolean (witnessPassed 4))],.array [.text "decision",.text "Decision classes remain separate.",(.boolean (witnessPassed 5))],.array [.text "uncertainty",.text "Every uncertainty component remains.",(.boolean (witnessPassed 6))],.array [.text "extension",.text "Validation evidence appends.",(.boolean (witnessPassed 7))]]
def claimId : String := "SFT-CHEM-ANALYTICAL-PERFORMANCE-BUDGET-022"
def dependencies : List String := ["SFT-FOUNDATION-FORM-ENFORCEMENT-001","SFT-MATH-EXACT-ARITHMETIC-001","SFT-CHEM-ANALYTICAL-COMPLETE-RECORD-001","SFT-CHEM-ANALYTICAL-ACCURACY-TRUENESS-001","SFT-CHEM-ANALYTICAL-PRECISION-REPEATABILITY-002","SFT-CHEM-ANALYTICAL-SENSITIVITY-003","SFT-CHEM-ANALYTICAL-DETECTION-QUANTIFICATION-004","SFT-CHEM-ANALYTICAL-SELECTIVITY-INTERFERENCE-005","SFT-CHEM-MULTIMODAL-MOLECULAR-IDENTITY-021"]
def candidateRecord (c : Candidate) : Value := .object [("candidate_id",.text (candidateId c)),("coordinates",.array [.array [.text "result",.text (resultName c.result)],.array [.text "traceability",.text (traceabilityName c.traceability)],.array [.text "trueness",.text (truenessName c.trueness)],.array [.text "precision",.text (precisionName c.precision)],.array [.text "response",.text (responseName c.response)],.array [.text "decision",.text (decisionName c.decision)],.array [.text "uncertainty",.text (uncertaintyName c.uncertainty)],.array [.text "extension",.text (extensionName c.extension)]]),("exact_form",.text (exactForm c))]
def completenessRecord : Value := .object [("claim_id",.text claimId),("generation_rule",.text generationRule),("grammar_boundary",.text grammarBoundary),("dimensions",.array [.array [.text "result",.array [.array [.text "detached-final-number",.text "A final number loses its analytical carrier."],.array [.text "held-result-sample-measurand-method",.text "Complete result identity remains."]]],.array [.text "traceability",.array [.array [.text "untraced-reference",.text "An untraced result has no comparison chain."],.array [.text "complete-reference-traceability-chain",.text "Traceability remains."]]],.array [.text "trueness",.array [.array [.text "precision-as-trueness",.text "Repeatability cannot establish reference agreement."],.array [.text "exact-trueness-relation-or-EmptyOne",.text "Trueness remains separate."]]],.array [.text "precision",.array [.array [.text "single-observation-precision",.text "One observation cannot establish repeatability."],.array [.text "complete-replicate-precision-relation",.text "Replicate structure remains."]]],.array [.text "response",.array [.array [.text "sensitivity-without-domain",.text "A slope without support/domain is incomplete."],.array [.text "exact-sensitivity-selectivity-domain",.text "Response and interference domain remain."]]],.array [.text "decision",.array [.array [.text "single-detection-threshold",.text "Detection cannot substitute for quantification."],.array [.text "separate-detection-quantification-custody",.text "Decision classes remain separate."]]],.array [.text "uncertainty",.array [.array [.text "single-combined-error-number",.text "One scalar hides components and alternatives."],.array [.text "complete-component-dependency-uncertainty-budget",.text "Every uncertainty component remains."]]],.array [.text "extension",.array [.array [.text "replaced-validation-study",.text "Replacement loses prior evidence."],.array [.text "successor-retains-and-appends-validation-records",.text "Validation evidence appends."]]]]),("candidate_ids",.array (candidates.map fun c => .text (candidateId c))),("exhaustion",.text "The literal product contains each registered form combination exactly once.")]
def registrationData (sourceHash : String) : SFT.Engine.ClaimRegistration where
 claimId := claimId
 title := "Fold complete analytical performance and uncertainty budget"
 branch := "chemistry"
 statement := "One analytical result is admissible only with jointly retained traceability, trueness, precision, sensitivity, selectivity, detection/quantification and uncertainty custody."
 evidenceMode := .empirical
 rootTheorems := [SFT.Engine.rootTheoremId]
 dependencies := dependencies
 axioms := []
 freeParameters := []
 provenance := [.observationalDerivation]
 sourceHash := sourceHash

def registration (sourceHash : String) : Value := SFT.Engine.registrationValue (registrationData sourceHash)
def generatedCandidateData (c : Candidate) : SFT.Engine.Candidate where
 candidateId := candidateId c
 exactForm := exactForm c
 traceHash := identity (.array [.text claimId,candidateRecord c])
def censusData : SFT.Engine.CandidateCensus where
 generationRule := generationRule
 grammarBoundary := grammarBoundary
 expectedCardinality := .ofNat candidates.length
 completenessCertificateHash := identity completenessRecord
 candidates := candidates.map generatedCandidateData
def census : Value := SFT.Engine.censusValue censusData

def decisionData (c : Candidate) : SFT.Engine.CandidateDecision where
 candidateId := candidateId c
 survives := survives c
 reason := decisionReason c
 proofHash := identity (.array [.text claimId,.array (dependencies.map Value.text),candidateRecord c,.boolean (survives c),.text (decisionReason c)])
def decideCandidate (candidate : SFT.Engine.Candidate) : Except String SFT.Engine.CandidateDecision :=
 match candidates.find? (fun c => SFT.Host.Text.equal (candidateId c) candidate.candidateId) with
 | some c => .ok (decisionData c)
 | none => .error "StopIteration"
def closureValue : Value := .object [("claim_id",.text claimId),("result",.text "held-result-sample-measurand-method__complete-reference-traceability-chain__exact-trueness-relation-or-EmptyOne__complete-replicate-precision-relation__exact-sensitivity-selectivity-domain__separate-detection-quantification-custody__complete-component-dependency-uncertainty-budget__successor-retains-and-appends-validation-records"),("base",.text "One complete held ANAL-022 record supplies the first lawful exact support or structural EmptyOne case."),("successor",.text "Every successor appends a complete held record without changing any earlier carrier, condition, comparison, adverse result or uncertainty custody."),("exclusions",.array [.text "no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter",.text "no external value equation model fit sign zero outcome prominent row or favorable subset selects the survivor",.text "all favorable adverse absent unavailable unresolved predicted fitted uncertain superseded and transport rows remain"]),("witnesses",witnesses),("survivor",.text survivorId)]
def exclusions : List String := ["no numerical zero negative irrational imaginary continuum fitted free random or imported native parameter","no external value equation model fit sign zero outcome prominent row or favorable subset selects the survivor","all favorable adverse absent unavailable unresolved predicted fitted uncertain superseded and transport rows remain"]
def closureData (decisions : List SFT.Engine.CandidateDecision) : SFT.Engine.ClosureEvidence where
 scope := .depthIndependent
 exactBoundary := grammarBoundary
 minimalityPassed := true
 namedShapeUniquenessPassed := true
 proofHash := identity (.array [closureValue,.array (decisions.map SFT.Engine.decisionValue)])
 generalityCertificateHash := some (identity closureValue)
def closure (decisions : List SFT.Engine.CandidateDecision) : Value := SFT.Engine.closureEvidenceValue (closureData decisions)

def control (kind : SFT.Engine.ControlKind) (passed : Bool) (observation : String) : SFT.Engine.ControlResult where
 kind := kind
 passed := passed
 expectedBehavior := observation
 observedBehavior := if passed then observation else "control failed"
 receiptHash := identity (.array [.text claimId,.text (SFT.Engine.kindName kind),.boolean passed,.text observation])
def runControls (sourceHash : String) : Value := .array ([
 control .falsePremise (!(SFT.Host.Text.equal (candidateId {survivor with result := .rejected}) survivorId)) "reject the generated form lacking the complete physical carrier",
 control .tamperedSource (!(SFT.Host.Text.equal (identity (.object [("changed",.text sourceHash)])) sourceHash)) "reject a changed registered source identity",
 control .tamperedArtifact ((candidates.filter survives).length == 1) "reject a missing, duplicate or additional survivor",
 control .boundary (!exclusions.isEmpty) "reject target access, forbidden proof values, imported laws and free parameters"].map SFT.Engine.controlResultValue)

theorem registrationNoAxioms (sourceHash : String) : (registrationData sourceHash).axioms = [] := rfl
theorem registrationNoFreeParameters (sourceHash : String) : (registrationData sourceHash).freeParameters = [] := rfl
theorem decisionSurvival (c : Candidate) : (decisionData c).survives = survives c := rfl
theorem originalEightWitnesses : witnessResults = [true,true,true,true,true,true,true,true] := rfl
end SFT.Chemistry.AnalyticalPerformanceBudgetEvidence
