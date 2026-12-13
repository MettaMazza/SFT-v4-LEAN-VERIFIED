from pathlib import Path as P
o=P('SFT/MathematicsTranslation')
s=(o/'FormalKernel.lean').read_text().replace('FormalKernel','ReversibleKernel')
a=s.index(' unless s.claimId');b=s.index('def candidateRecords',a)
s=s[:a]+''' unless s.claimId.startsWith "SFT-QUANTUM-" && !s.dependencies.isEmpty && s.dimensions.length==8 do
  throw "quantum law identity, dependencies or dimensions are invalid"
 for d in s.dimensions do
  unless d.choices.length==2 do throw "quantum dimensions must be exact binary classes"
  unless (d.choices.filter Choice.admitted).length==1 do throw s!"dimension {d.key} must have one admitted coordinate"
 unless (s.dimensions.map Dimension.key).eraseDups.length==8 && !s.witnesses.isEmpty && s.witnesses.all Witness.passed do
  throw "quantum law uniqueness or operational witnesses failed"

'''+s[b:]
a=s.index(' ("claim_id"',s.index('def completenessDocument'));b=s.index('def census',a)
s=s[:a]+''' ("claim_id",.text s.claimId),("boundary",.text s.grammarBoundary),
 ("dimensions",.array (s.dimensions.map fun d => .array [.text d.key,texts (d.choices.map Choice.name)])),
 ("candidate_ids",texts (rs.map Candidate.candidateId)),
 ("exhaustion",.text "Every coordinate combination in the registered eight-axis product occurs once.")]
def candidate (s : LawSpec) (r : Candidate) : SFT.Engine.Candidate where
 candidateId := r.candidateId
 exactForm := r.exactForm
 traceHash := identity (.array [.text s.claimId,record r])

'''+s[b:]
s=s.replace('branch := "computation"','branch := "quantum_computation"')
a=s.index('  let proofHash');b=s.index('  return { candidateId',a);s=s[:a]+'''  let proofHash := identity (.array [.text s.claimId,record r,.boolean survives,.text reason])
'''+s[b:]
a=s.index('  let cr :=');b=s.index('  return { scope',a)
s=s[:a]+'''  let witnesses := s.witnesses.map fun w => Value.object [("name",.text w.name),("statement",.text w.statement),("passed",.boolean w.passed)]
  let ph := identity (.object [("result",.text s.exactResult),("laws",texts s.laws),("base",.text s.inductionBase),
    ("step",.text s.inductionStep),("witnesses",.array witnesses),("decisions",.array (ds.map SFT.Engine.decisionValue))])
  let gh := identity (texts [s.claimId,s.inductionBase,s.inductionStep])
'''+s[b:]
for a,b in [('reject the generated form lacking complete first-axis coverage','reject incomplete state support'),('reject a changed official source identity','reject changed source identity'),('changed source identity differs','changed source differs'),('artifactPass rs id','(rs.filter (fun r => r.candidateId==id)).length==1'),('reject missing, duplicated or additional survivors','reject altered survivor support'),('literal product contains one survivor and unique identities','one literal survivor'),('halt imported models, parameters or excluded quantum machinery','halt complex amplitude, stochastic collapse or imported quantum postulate')]:s=s.replace(a,b)
(o/'ReversibleKernel.lean').write_text(s)
t=(o/'FiniteProductCensus.lean').read_text()
s='import SFT.MathematicsTranslation.ReversibleKernel\nimport SFT.MathematicsTranslation.FiniteProductCensus\nnamespace SFT.MathematicsTranslation.ReversibleCensus\nopen FiniteProductCensus\n'+t[t.index('private theorem productPass'):t.index('theorem info')]+t[t.index('theorem formal'):].replace('theorem formal','theorem reversible').replace('FormalKernel','ReversibleKernel').replace('end SFT.MathematicsTranslation.FiniteProductCensus','end SFT.MathematicsTranslation.ReversibleCensus')
(o/'ReversibleCensus.lean').write_text(s)
