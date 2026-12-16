import SFT.MathematicsTranslation.ObligationCensus
import SFT.MathematicsTranslation.ObligationCheckReader
import SFT.MathematicsTranslation.RegisteredProgram
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.ObligationProgram
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource
open DerivationSteps ObligationCensus

def registration (k : Kind) (spec : Value) (source : String) : Except String SFT.Engine.ClaimRegistration := do
  let key := if k == .reconstruction then "native_formula" else "registered_negation"
  return {
    claimId := ← str spec "claim_id", title := ← str spec "title", branch := ← str spec "branch",
    statement := ← str spec key, evidenceMode := .formal, rootTheorems := [SFT.Engine.rootTheoremId],
    dependencies := ← RegisteredDerivation.names spec "dependencies", axioms := [], freeParameters := [],
    provenance := [.forwardForcing], sourceHash := source }

def proofCertificate (k : Kind) (spec : Value) :=
  let (rules,check) := match k with
    | .reconstruction => (ObligationRoutes.reconstructionRules,ObligationCheckReader.reconstruct)
    | .sourceValidity => (ObligationRoutes.sourceValidityRules,ObligationCheckReader.validity)
  RegisteredDerivation.validate k spec ((dimensions k).map Dimension.key) rules check

abbrev Control := SFT.Engine.ControlKind × Bool × String × String

def controlResult (r : Control) : Value :=
  let (kind,passed,expected,observed) := r
  let hash := digest (.object [("kind",.text (SFT.Engine.kindName kind)),("passed",.boolean passed),
    ("expected",.text expected),("observed",.text observed)])
  SFT.Engine.controlResultValue ⟨kind,passed,expected,observed,hash⟩

def controls (k : Kind) (spec : Value) (source : String) : Except String Value := do
  let ds := dimensions k
  let records := (product ds).map candidateOf
  let coords ← admittedCoordinates ds
  let survivor := identityOf coords
  let changed := digest (.object [("changed",.text source)]) != source
  let unique := (records.countP (fun r => r.candidateId == survivor)) == 1
  let valid := truthy (← proofCertificate k spec)
  let cases ← match k with
    | .reconstruction => do
      let some first := ds.head? | throw "missing route dimension"
      let some rejected := first.choices.find? (!·.admitted) | throw "missing rejected route"
      let falseId := identityOf ((first.key,rejected.name)::coords.tail)
      let wrong ← lookupRecord records falseId
      let why ← reason ds wrong (← exactResult k spec)
      pure ([(.falsePremise,falseId != survivor,"reject a changed source target",why),
        (.tamperedSource,changed,"reject a changed source identity","changed source identity differs from the executed source manifest"),
        (.tamperedArtifact,unique,"reject a missing duplicate or additional survivor","the complete route product contains exactly one all-admitted derivation"),
        (.boundary,valid,"reject carrier denial finite examples imported proof authority or incomplete chains","exact correspondence, full proof graph, arbitrary-input closure and executable certificates all passed")] : List Control)
    | .sourceValidity => do
      let axioms ← rows spec "source_declared_axioms"
      pure ([(.falsePremise,!axioms.isEmpty,"reject the false premise that the frozen source axiom vector is empty","the exact three-entry source vector is nonempty"),
        (.tamperedSource,changed,"reject any changed source identity","the changed identity differs from the executed source manifest"),
        (.tamperedArtifact,unique,"reject a missing duplicate or additional complete contradiction route","the complete route product has one all-evidence survivor"),
        (.boundary,valid,"reject transfer from the SFT-native reconstruction to the external artifact","the contradiction proves only the exact source-validity negation and records the reconstruction as distinct")] : List Control)
  return .array (cases.map controlResult)

def run (k : Kind) (spec : Value) (source : String) (authority : List String) :
    Except String (Except Value Value) := do
  let proof ← proofCertificate k spec
  let reg ← registration k spec source
  return RegisteredProgram.run reg source authority (ObligationCensus.census k spec proof) (ObligationCensus.decideCandidate k spec proof)
    (ObligationCensus.closure k spec proof) (controls k spec source)

end SFT.MathematicsTranslation.ObligationProgram
