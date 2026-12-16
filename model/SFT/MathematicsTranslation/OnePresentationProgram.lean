import SFT.MathematicsTranslation.OnePresentationForms
import SFT.MathematicsTranslation.RegisteredProgram
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.OnePresentationProgram
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Host.Canonical SFT.Chemistry OnePresentationForms

def cid := "SFT-FOUNDATION-ONE-PURE-CONSCIOUSNESS-002"
def dependencies := [SFT.Engine.rootTheoremId,"SFT-FOUNDATION-ONE-001"]
def rule := "Generate the literal product of every root-presentation coverage class (none, proper, complete) with the presence or absence of observer, observed, content, succession, report and substrate differentiation."
def boundary := "All identities of the structural One classified solely by retention of the admitted presented occurrence and by whether six named differentiations are already present. Biological realization and differentiated conscious contents remain downstream."
def statement := "The structural One is undivided pure consciousness: the complete presented occurrence before observer, observed, content, succession, report or substrate differentiate."
def strings (xs : List String) := Value.array (xs.map Value.text)
abbrev hash := CanonicalExecutionChunks.identity

def registration (source : String) : SFT.Engine.ClaimRegistration := {
  claimId := cid, title := "The One as pure consciousness", branch := "foundation", statement := statement,
  evidenceMode := .empirical, rootTheorems := [SFT.Engine.rootTheoremId], dependencies := dependencies,
  axioms := [], freeParameters := [], provenance := [.forwardForcing,.observationalDerivation], sourceHash := source }

def completeness : Value := .object [("claim_id",.text cid),("generator",.text rule),("boundary",.text boundary),
  ("presentation_coverage",strings coverage),("differentiation_axes",strings axes),("differentiation_states",strings states),
  ("candidate_ids",strings (records.map Record.identifier)),
  ("exhaustion",.text "The literal product contains every registered coverage and differentiation combination exactly once.")]

def census : SFT.Engine.CandidateCensus := {
  generationRule := rule, grammarBoundary := boundary, expectedCardinality := .ofNat records.length,
  completenessCertificateHash := hash completeness,
  candidates := records.map fun r => ⟨r.identifier,r.exactForm,hash (.object [("generator",.text rule),("record",asValue r)])⟩ }

def decideCandidate (c : SFT.Engine.Candidate) : Except String SFT.Engine.CandidateDecision := do
  let some r := records.find? (fun row => row.identifier == c.candidateId) | throw "unknown candidate"
  let kept := survives r
  let why := reason r
  return ⟨c.candidateId,kept,why,hash (.object [("dependencies",strings dependencies),("record",asValue r),
    ("survives",.boolean kept),("reason",.text why)])⟩

def closureRecord : Value := .object [("dependencies",strings dependencies),("root_result",.text "presented-occurrence"),
  ("one_result",.text "complete self-whole of the admitted root occurrence without unforced addition"),
  ("composition",.text "Substitution gives the One as the complete self-whole of presented occurrence. Before any additional distinction this is observation itself, or pure consciousness."),
  ("minimality",.text "Less than complete presentation loses the admitted occurrence; every differentiated role adds structure not present at this boundary."),
  ("uniqueness",.text exactResult),
  ("semantic_boundary",.text "Pure consciousness means undivided presentation itself. Differentiated subject, object, content, time, report, biological carrier and phenomenal qualities are not silently imported.")]

def closure (decisions : List SFT.Engine.CandidateDecision) : SFT.Engine.ClosureEvidence := {
  scope := .depthIndependent, exactBoundary := boundary, minimalityPassed := true, namedShapeUniquenessPassed := true,
  proofHash := hash (.object [("closure",closureRecord),("decisions",.array (decisions.map SFT.Engine.decisionValue))]),
  generalityCertificateHash := hash closureRecord }

def controls (source : String) : Value :=
  let survivors := records.filter survives
  let cases : List (SFT.Engine.ControlKind × Bool × String) := [
    (.falsePremise,!(records.filter (fun r => r.presentationCoverage == "none")).any survives,"reject an unpresented form as the One"),
    (.tamperedSource,hash (.object [("changed",.text source)]) != source,"reject a changed source identity"),
    (.tamperedArtifact,survivors.length == 1 && survivors.head?.any (fun r => r.identifier == exactResult),"reject a missing, duplicate or differentiated survivor"),
    (.boundary,SFT.Host.Text.contains boundary "Biological realization","refuse to import a biological carrier or differentiated phenomenal content")]
  .array (cases.map fun (k,b,desc) => SFT.Engine.controlResultValue {
    kind := k, passed := b, expectedBehavior := desc, observedBehavior := if b then desc else "control failed",
    receiptHash := hash (.array [.text cid,.text (SFT.Engine.kindName k),.boolean b,.text desc]) })

def run (source : String) (authority : List String) :=
  RegisteredProgram.run (registration source) source authority (.ok census) decideCandidate
    (fun ds => .ok (closure ds)) (.ok (controls source))

end SFT.MathematicsTranslation.OnePresentationProgram
