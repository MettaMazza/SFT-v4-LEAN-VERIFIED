from pathlib import Path
import sys,json,platform
from types import SimpleNamespace
w=Path('work');stage=w/'pinned_pericyclic1942';sys.path.insert(0,str((w/'radiochemical1122_pdf6142').resolve()));sys.path.insert(0,str((w/'v3-runtime500').resolve()))
from sft.chemistry.pericyclic_reaction_validation_v1 import PericyclicReactionValidator
from sft.claim_evidence import snapshot_protected_tree
from sft.engine.canonical import canonical_value
before=snapshot_protected_tree(stage);seal='native-pericyclic1943';result=PericyclicReactionValidator(stage).validate(SimpleNamespace(seal_hash=seal));after=snapshot_protected_tree(stage);assert before==after
(w/'pericyclic1943_validation_expected.json').write_text(json.dumps(canonical_value(result),indent=2)+'\n')
input=json.loads((w/'pericyclic1942_analysis_input.json').read_text());input.update(before=canonical_value(before),after=canonical_value(after),derivation=seal,host=platform.system()or'host',implementation=platform.python_implementation())
(w/'pericyclic1943_validation_input.json').write_text(json.dumps(input,ensure_ascii=False)+'\n');print('Original full validator PASS'if result.passed else'Original full validator rejected',flush=True)
s=(w/'PericyclicAnalysis1942.lean').read_text().replace('import SFT.Chemistry.PericyclicAnalysis','import SFT.Chemistry.PericyclicValidation').replace('pericyclic1942_analysis_input.json','pericyclic1943_validation_input.json')
helper=(w/'turn1064_recovery/SocialMultiAgentValidationProgram1808.lean').read_text();helper=helper[helper.index('def protectedSnapshot'):helper.index('set_option maxRecDepth')].replace('HostilePackage.Snapshot','SFT.Physics.HostilePackage.Snapshot');s=s.replace('set_option maxRecDepth 100000',helper+'set_option maxRecDepth 100000')
a=s.index(' let sourceCheck :=');s=s[:a]+''' let before ← IO.ofExcept (field j "before" >>= protectedSnapshot)
 let after ← IO.ofExcept (field j "after" >>= protectedSnapshot)
 let derivation ← IO.ofExcept (text j "derivation")
 let host ← IO.ofExcept (text j "host")
 let implementation ← IO.ofExcept (text j "implementation")
 let result ← IO.ofExcept (PericyclicValidation.validate input derivation host implementation before after)
 IO.println (SFT.Host.Canonical.render result.value)
''';(w/'PericyclicValidation1943.lean').write_text(s)
s=(w/'build_pericyclic1942_native.py').read_text().replace('pericyclic1942_analysis','pericyclic1943_validation').replace('PericyclicAnalysis1942','PericyclicValidation1943').replace("visit('SFT.Chemistry.PericyclicAnalysis')","visit('SFT.Chemistry.PericyclicValidation')")
needle="'rearrangement1504_validation_native_build.json']";assert needle in s;s=s.replace(needle,"'rearrangement1504_validation_native_build.json', 'pericyclic1942_analysis_native_build.json']");(w/'build_pericyclic1943_native.py').write_text(s)
