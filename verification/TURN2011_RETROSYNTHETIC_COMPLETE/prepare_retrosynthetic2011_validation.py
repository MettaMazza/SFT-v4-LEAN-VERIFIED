from pathlib import Path
import sys,json,platform
from types import SimpleNamespace
w=Path('work');stage=w/'pinned_retrosynthetic2011';sys.path.insert(0,str((w/'v3-runtime500').resolve()))
from sft.chemistry.retrosynthetic_reconstruction_validation_v1 import RetrosynthesisValidator,exact_analysis
from sft.chemistry.retrosynthetic_reconstruction_batch_v1 import AUTHORITIES,COMPLETENESS_CERTIFICATE
from sft.claim_evidence import snapshot_protected_tree
from sft.engine.canonical import canonical_value
before=snapshot_protected_tree(stage);seal='native-retrosynthetic2011';result=RetrosynthesisValidator(stage).validate(SimpleNamespace(seal_hash=seal));after=snapshot_protected_tree(stage);assert before==after
(w/'retrosynthetic2011_validation_expected.json').write_text(json.dumps(canonical_value(result),indent=2)+'\n');summary,checks=exact_analysis(stage)
(w/'retrosynthetic2011_analysis_expected.json').write_text(json.dumps(dict(summary=summary,checks=list(checks.items())),indent=2)+'\n')
x=dict(files=json.loads((w/'retrosynthetic2011_source_pin.json').read_text())['files'],protection=json.loads((stage/AUTHORITIES[5][0]).read_text()),deprotection=json.loads((stage/AUTHORITIES[6][0]).read_text()),before=canonical_value(before),after=canonical_value(after),derivation=seal,host=platform.system()or'host',implementation=platform.python_implementation())
(w/'retrosynthetic2011_validation_input.json').write_text(json.dumps(x,ensure_ascii=False)+'\n')
s=(w/'RadicalNetworkValidation2004.lean').read_text();s=s[:s.index('def table')]+s[s.index('def protectedSnapshot'):];s=s.replace('RadicalNetwork','Retrosynthesis').replace('radical2004_validation_input','retrosynthetic2011_validation_input').replace('pinned_radical2004','pinned_retrosynthetic2011')
a=s.index(' let input : Input');b=s.index(' let before',a);s=s[:a]+''' let input : Input := ⟨files,← cv "protection",← cv "deprotection"⟩
 let (summary,checks) ← IO.ofExcept (RetrosynthesisAnalysis.exactAnalysis input)
 let omission := match RetrosynthesisAnalysis.exactAnalysis input true with | .error e => e | .ok _ => "incorrectly accepted"
 IO.println (SFT.Host.Canonical.render (.object [("summary",summary),("checks",.array (checks.map (fun (k,v) => .array [.text k,.boolean v]))),("omission",.text omission)]))
'''+s[b:];s=s.replace('open SFT.Chemistry RetrosynthesisAnalysis','open SFT.Chemistry RetrosynthesisAnalysis').replace('SFT.Host.SHA256Streaming.digest','SFT.Host.SHA256.digest');s=s.replace(' IO.println (SFT.Host.Canonical.render result.value)', ' IO.println (SFT.Host.Canonical.render result.value)\n IO.println (SFT.Host.Canonical.render (.object [("completeness_certificate",.text RetrosynthesisExperiment.completenessCertificate)]))');(w/'RetrosynthesisValidation2011.lean').write_text(s)
s=(w/'build_retrosynthetic2011_program_native.py').read_text().replace("visit('SFT.Chemistry.RetrosynthesisEvidence')","visit('SFT.Chemistry.RetrosynthesisValidation')").replace('RetrosynthesisProgram2011','RetrosynthesisValidation2011').replace('retrosynthetic2011_program_report','retrosynthetic2011_validation_report').replace('retrosynthetic2011_program_native_build','retrosynthetic2011_validation_native_build');(w/'build_retrosynthetic2011_validation_native.py').write_text(s)
print('Original full validator PASS',result.passed,'and',len(checks),'checks')
