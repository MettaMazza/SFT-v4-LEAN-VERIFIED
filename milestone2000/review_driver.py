from pathlib import Path
import json
r=Path('milestone2000/review')
entries=json.loads((r/'translation-order.json').read_text())['entries']
base=Path('milestone1750/review/Run.lean').read_text()
def span(a,b):return base[base.index(a):base.index(b)]
tags=[e['module'][:-9] for e in entries]
# The eight linear proof modules use the same ancillary theorem name.
# Their previously compiled Native entry points are retained individually.
src='import SFT.MathematicsTranslation.LinearRemainingExecution\n'
for e,t in zip(entries,tags):
 if e['position']<=1758:
  src+='import '+t+'\nimport SFT.MathematicsTranslation.Binding'+str(e['position'])+'\n'
 else:src+='import '+t+'Native\n'
src+=span('import Lean.Data.Json','def manifest (files').replace('SFT.Materials ','').replace('Translation1750','Translation2000')
src+=span('structure Inventory where',' | "SFT-MAT-CRYS')
src+=(r/'inventory_cases.txt').read_text()+' | _ => throw "unknown milestone entry"\n\n'
src+=span('def checkedExtras','def archivedValidator')
src+='set_option maxRecDepth 16000 in\nset_option maxHeartbeats 8000000 in\ndef archivedValidator : String → Except String (String × String × String × String × String)\n'
src+=(r/'validator-cases.txt').read_text()+' | _ => throw "unknown historical validator"\n\n'
src+=span('def attachHistoricalIdentity','def vectorSources')+span('def mathPaths','structure Entry where')+span('def loadAuthority','def runArithmetic')
src+='''open SFT.MathematicsTranslation

structure Entry where
  spec : LawSpec
  binding : SourceAssembly.Binding
  beginExecution : (ByteArray → Except String Value) → List File → String → String → List String →
    Except String (SourceAssembly.ReviewStep HostilePackage.Snapshot)

set_option maxRecDepth 16000 in
set_option maxHeartbeats 8000000 in
def selectEntry : String → Except String Entry
'''
for e,t in zip(entries,tags):
 tag=t.split('.')[-1]
 if e['position']<=1758:
  n=e['position'];spec=f'Linear.Entry{n-1744:03}.spec';binding=f'binding{n}'
  identity=json.loads((r/'validator-identities.json').read_text())[e['claim']]
  call=f'fun decode files host impl authority => LinearRemainingExecution.beginExecution decode {spec} {binding} files host impl authority ⟨{json.dumps(identity["validator_id"])},{json.dumps(identity["implementation_hash"])}⟩'
  src+=f' | {json.dumps(e["claim"])} => pure ⟨{spec},{binding},{call}⟩\n'
 else:src+=f' | {json.dumps(e["claim"])} => pure ⟨{tag}Execution.specification, {tag}Execution.binding, {tag}Native.beginExecution⟩\n'
src+=' | _ => throw "unknown milestone entry"\n\n'
body=span('def runArithmetic','def alextEntry').replace('runArithmetic','run').replace('let (spec,binding) ← IO.ofExcept (str config "id" >>= arithmeticEntry)','let e ← IO.ofExcept (str config "id" >>= selectEntry)').replace('binding.manifestHash','e.binding.manifestHash').replace(' let validator ← IO.ofExcept (validatorForReview spec.claimId)\n','').replace('files spec.dependencies','files e.spec.dependencies').replace('SFT.MathematicsTranslation.ArithmeticExecution.beginExecution decode spec binding files host implementation authority validator','e.beginExecution decode files host implementation authority')
src+=body+base[base.index('def blankField'):].replace('Translation1750','Translation2000')
(r/'Run.lean').write_text(src)
