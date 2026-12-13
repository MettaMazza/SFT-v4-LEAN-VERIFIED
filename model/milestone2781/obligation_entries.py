"""Bind compiled obligation implementations to the hashes actually in each certificate."""
from pathlib import Path
import json
import hashlib

d=Path('milestone2781/review')
sources=Path('milestone1500/pinned')
lean=Path('SFT/MathematicsTranslation')
read=lambda p:json.loads(p.read_bytes())
for i in range(2757,2781):
    validity=i>=2769
    family='ValidityChecks' if validity else 'ReconstructionChecks'
    info=read(d/(f'{i}-source.json' if validity else f'{i}-manifest-difference.json'))
    manifest=info['manifest' if validity else 'declared_files']
    cert=read(sources/info['certificate'])
    cid=cert['claim_id']
    claimdir='claims/'+cid+'/'
    spec=read(sources/claimdir/('derivation_spec_v2.json' if validity else 'derivation_spec_v1.json'))
    linked=set()
    if validity:
        sb=read(sources/claimdir/'source_binding_v2.json')
        linked={sb['source_statement_path'],sb['source_file_path']}
    base=[r['path'] for r in manifest if r['path'] not in linked and not any(r['path'].startswith('claims/'+dep+'/') for dep in spec['dependencies'])]
    validator=next(path for path in base if path.endswith('_validator_v1.py') or path.endswith('_validator_v2.py'))
    kind='sourceValidity' if validity else 'reconstruction'
    q=json.dumps
    module=f'ObligationEntry{i}'
    checks=f'{family}{i}'
    s=f'''import SFT.MathematicsTranslation.ObligationExecution
import SFT.MathematicsTranslation.{checks}
import SFT.MathematicsTranslation.RegisteredChain{i}
namespace SFT.MathematicsTranslation.{module}
def binding : ObligationExecution.Binding := ⟨.{kind}, {q(cid)},
  {q(base)}, {q(cert['source_manifest_hash'])},
  {q(validator)}, "sha256:{hashlib.sha256((sources/validator).read_bytes()).hexdigest()}",
  ⟨{q(cert['independent_validator_id'])}, {q(cert['independent_implementation_hash'])}⟩⟩
def execute := ObligationExecution.execute binding
set_option maxRecDepth 12000
set_option maxHeartbeats 4000000
theorem completeRegisteredGraph : RegisteredChain{i}.check.toOption = some () := by first | decide +kernel | cbv
theorem instantiatedChecks : ({checks}.checks.map Prod.snd).all id = true := by first | decide +kernel | cbv
end SFT.MathematicsTranslation.{module}
'''
    if i==2766:
        s='import SFT.MathematicsTranslation.RamseyColourings\n'+s
        s=s.replace('all id = true := by first | decide +kernel | cbv','all id = true := by\n  simp only [ReconstructionChecks2766.checks, RamseyColourings.allMasks]\n  first | decide +kernel | cbv')
    p=lean/(module+'.lean')
    if p.exists() and (Path("milestone1500/checks")/(module+".json")).exists():assert p.read_text()==s
    else:p.write_text(s)
