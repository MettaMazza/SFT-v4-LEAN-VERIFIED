from pathlib import Path
import sys,json,platform
from types import SimpleNamespace
w=Path('work');stage=w/'pinned_selectivity2008';sys.path.insert(0,str((w/'v3-runtime500').resolve()))
from sft.chemistry.selectivity_distribution_validation_v1 import SelectivityDistributionValidator
from sft.claim_evidence import snapshot_protected_tree
from sft.engine.canonical import canonical_value
before=snapshot_protected_tree(stage);seal='native-selectivity2009';result=SelectivityDistributionValidator(stage).validate(SimpleNamespace(seal_hash=seal));after=snapshot_protected_tree(stage);assert before==after
(w/'selectivity2009_validation_expected.json').write_text(json.dumps(canonical_value(result),indent=2)+'\n')
x=json.loads((w/'selectivity2009_observations.json').read_text());x.update(before=canonical_value(before),after=canonical_value(after),derivation=seal,host=platform.system()or'host',implementation=platform.python_implementation(),files=json.loads((w/'selectivity2008_source_pin.json').read_text())['files'])
(w/'selectivity2009_validation_input.json').write_text(json.dumps(x,ensure_ascii=False)+'\n');print('Original full validator',result.passed,flush=True)
s=(w/'SelectivityDistributionObservationProgram2009.lean').read_text().replace('import SFT.Chemistry.SelectivityDistributionObservation','import SFT.Chemistry.SelectivityDistributionValidation').replace('selectivity2009_observations.json','selectivity2009_validation_input.json')
helper=(w/'turn1064_recovery/SocialMultiAgentValidationProgram1808.lean').read_text();helper=helper[helper.index('def protectedSnapshot'):helper.index('set_option maxRecDepth')].replace('HostilePackage.Snapshot','SFT.Physics.HostilePackage.Snapshot')
s=s.replace('def main :','def field (j : Lean.Json) (key : String) := j.getObjVal? key\ndef text (j : Lean.Json) (key : String) := j.getObjValAs? String key\n'+helper+'\ndef main :')
s=s.replace(' IO.println (render (.array (reconstructRows rows)))',''' let analysis ← IO.ofExcept (doc.getObjVal? "analysis" >>= decode (raw.utf8ByteSize+1))
 let definitions ← IO.ofExcept (items doc "definitions")
 let chemo ← IO.ofExcept ((definitions[0]?.getD Lean.Json.null).getStr?)
 let regio ← IO.ofExcept ((definitions[1]?.getD Lean.Json.null).getStr?)
 let stereo ← IO.ofExcept ((definitions[2]?.getD Lean.Json.null).getStr?)
 let files ← (← IO.ofExcept (items doc "files")).mapM fun f => do
  let path ← IO.ofExcept (text f "path")
  let bytes ← IO.FS.readBinFile (System.FilePath.mk "work/pinned_selectivity2008" / path)
  return ({path:=path,present:=true,bytes:=bytes.size,hash:=SFT.Host.Text.append "sha256:" (SFT.Host.SHA256.digest bytes)} : SFT.Chemistry.AdditionAnalysis.FileReceipt)
 let input : SFT.Chemistry.SelectivityDistributionValidation.Input := ⟨files,analysis,rows,chemo,regio,stereo,raw.utf8ByteSize+1⟩
 let before ← IO.ofExcept (field doc "before" >>= protectedSnapshot)
 let after ← IO.ofExcept (field doc "after" >>= protectedSnapshot)
 let derivation ← IO.ofExcept (text doc "derivation")
 let host ← IO.ofExcept (text doc "host")
 let implementation ← IO.ofExcept (text doc "implementation")
 let result ← IO.ofExcept (SFT.Chemistry.SelectivityDistributionValidation.validate input derivation host implementation before after)
 IO.println (SFT.Host.Canonical.render result.value)''')
(w/'SelectivityDistributionValidationProgram2009.lean').write_text(s)
s=(w/'build_selectivity2009_analysis_native.py').read_text().replace('SelectivityDistributionAnalysis','SelectivityDistributionValidation').replace('selectivity2009_analysis_report','selectivity2009_validation_report').replace('selectivity2009_analysis_native_build','selectivity2009_validation_native_build');(w/'build_selectivity2009_validation_native.py').write_text(s)
