from pathlib import Path
d=Path('SFT/MathematicsTranslation')
s=(d/'InformationKernel.lean').read_text().replace('InformationKernel','FormalKernel')
a=s.index('def validate');b=s.index('def candidateRecords')
s=s[:a]+'''def validate (s : LawSpec) : Except String Unit := do
 unless s.claimId.startsWith "SFT-COMP-" do throw "classical-computation claim identity is invalid"
 if s.dependencies.isEmpty || s.dimensions.length!=8 || s.witnesses.isEmpty then
  throw "classical-computation law lacks dependencies, eight dimensions or witnesses"
 let keys := s.dimensions.map Dimension.key
 unless keys.eraseDups.length==keys.length do throw "classical-computation law contains duplicate dimensions"
 for d in s.dimensions do
  unless d.choices.length==2 do throw "every computation dimension must exhaust exactly two registered classes"
  unless (d.choices.filter Choice.admitted).length==1 do throw s!"dimension {d.key} must have exactly one admitted coordinate"
 unless s.witnesses.all Witness.passed do throw "an operational computation witness failed"

'''+s[b:]
a=s.index('def census')
s=s[:a]+'''def completenessDocument (s : LawSpec) (rs : List Candidate) : Value := .object [
 ("claim_id",.text s.claimId),("generation_rule",.text s.generationRule),("grammar_boundary",.text s.grammarBoundary),
 ("dimensions",.array (s.dimensions.map fun d => .array [.text d.key,.text d.question,
   .array (d.choices.map fun c => texts [c.name,c.reason])])),
 ("candidate_ids",texts (rs.map Candidate.candidateId)),
 ("exhaustion",.text "The literal Cartesian product contains every registered coordinate combination once.")]
def candidate (s : LawSpec) (r : Candidate) : SFT.Engine.Candidate where
 candidateId := r.candidateId
 exactForm := r.exactForm
 traceHash := identity (.object [("claim_id",.text s.claimId),("record",record r)])
def closureDocument (s : LawSpec) (id : String) : Value := .object [
 ("exact_result",.text s.exactResult),("laws",texts s.laws),
 ("witnesses",.array (s.witnesses.map fun w => .array [.text w.name,.text w.statement,.boolean w.passed])),
 ("minimality",.text "Changing any admitted coordinate removes a registered carrier, relation, trace, boundary, composition, generality or no-extra condition."),
 ("uniqueness",.text ("Exactly one product member has every admitted coordinate: " ++ id ++ ".")),
 ("base",.text s.inductionBase),("successor",.text s.inductionStep),("exclusions",texts s.boundaryExclusions)]

'''+s[a:]
s=s.replace('"information_science"','"computation"').replace('(completeness s rs)','(completenessDocument s rs)').replace('(generated s)','(candidate s)').replace('closureRecord s','closureDocument s').replace('("claim_id",.text s.claimId),("dependencies",texts s.dependencies),','("claim_id",.text s.claimId),')
a=s.index('("successor",.text s.inductionStep),("laws"',s.index('let gh'));b=s.index('  return {',a)
s=s[:a]+'("successor",.text s.inductionStep)])\n'+s[b:]
for a,b in [('reject a generated form missing the first required structural condition','reject the generated form lacking complete first-axis coverage'),('the changed identity differs from the registered source manifest','changed source identity differs'),('reject a missing, duplicated or additional survivor','reject missing, duplicated or additional survivors'),('the generated product contains exactly one registered survivor','literal product contains one survivor and unique identities'),('halt any attempt to import an excluded object or answer-producing model','halt imported models, parameters or excluded quantum machinery')]:s=s.replace(a,b)
s=s.replace('SFT.Engine.controlResultValue (SFT.Foundation.FoldControls.resultData c)','SFT.Engine.controlResultValue {kind := c.kind, passed := c.passed, expectedBehavior := c.expected, observedBehavior := c.observed, receiptHash := identity (.array [.text s.claimId,.text (SFT.Engine.kindName c.kind),.text c.expected,.text c.observed,.boolean c.passed])}')
(d/'FormalKernel.lean').write_text(s)
