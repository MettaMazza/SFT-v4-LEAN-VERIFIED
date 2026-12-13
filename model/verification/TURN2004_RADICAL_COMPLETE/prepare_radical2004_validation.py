from pathlib import Path
import sys,json,platform
from types import SimpleNamespace
w=Path('work');stage=w/'pinned_radical2004';sys.path.insert(0,str((w/'radiochemical1122_pdf6142').resolve()));sys.path.insert(0,str((w/'v3-runtime500').resolve()))
from sft.chemistry.radical_reaction_network_validation_v1 import RadicalReactionNetworkValidator
from sft.claim_evidence import snapshot_protected_tree
from sft.engine.canonical import canonical_value
before=snapshot_protected_tree(stage);seal='native-radical2004';result=RadicalReactionNetworkValidator(stage).validate(SimpleNamespace(seal_hash=seal));after=snapshot_protected_tree(stage);assert before==after
(w/'radical2004_validation_expected.json').write_text(json.dumps(canonical_value(result),indent=2)+'\n')
input=json.loads((w/'radical2004_analysis_input.json').read_text());input.update(before=canonical_value(before),after=canonical_value(after),derivation=seal,host=platform.system()or'host',implementation=platform.python_implementation())
(w/'radical2004_validation_input.json').write_text(json.dumps(input,ensure_ascii=False)+'\n');print('Original full validator PASS'if result.passed else'Original full validator rejected',flush=True)
s=(w/'RadicalNetworkAnalysis2004.lean').read_text().replace('import SFT.Chemistry.RadicalNetworkAnalysis','import SFT.Chemistry.RadicalNetworkValidation').replace('radical2004_analysis_input.json','radical2004_validation_input.json')
helper=(w/'turn1064_recovery/SocialMultiAgentValidationProgram1808.lean').read_text();helper=helper[helper.index('def protectedSnapshot'):helper.index('set_option maxRecDepth')].replace('HostilePackage.Snapshot','SFT.Physics.HostilePackage.Snapshot');s=s.replace('set_option maxRecDepth 100000',helper+'set_option maxRecDepth 100000')
a=s.index(' IO.ofExcept (RadicalNetworkSource.authority');s=s[:a]+''' let before ← IO.ofExcept (field j "before" >>= protectedSnapshot)
 let after ← IO.ofExcept (field j "after" >>= protectedSnapshot)
 let derivation ← IO.ofExcept (text j "derivation")
 let host ← IO.ofExcept (text j "host")
 let implementation ← IO.ofExcept (text j "implementation")
 let result ← IO.ofExcept (RadicalNetworkValidation.validate input derivation host implementation before after)
 IO.println (SFT.Host.Canonical.render result.value)
''';(w/'RadicalNetworkValidation2004.lean').write_text(s)
s=(w/'build_radical2004_native.py').read_text().replace('radical2004_analysis','radical2004_validation').replace('RadicalNetworkAnalysis2004','RadicalNetworkValidation2004').replace("visit('SFT.Chemistry.RadicalNetworkAnalysis')","visit('SFT.Chemistry.RadicalNetworkValidation')")
s=s.replace("'pericyclic1943_validation_native_build.json']:","'pericyclic1943_validation_native_build.json', 'radical2004_analysis_native_build.json']:")
(w/'build_radical2004_validation_native.py').write_text(s)
