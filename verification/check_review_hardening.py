"""Regressions for Jesse Tuohy's GitHub review, issue 1 comment 7199998323.
Runs only Lean and Python's standard JSON library, never original SFT programs.
"""
import json, random
from pathlib import Path
from current_checks import PROJECT, OUTPUT, run, environment_audit, validate_environment_report, compile_support

def main():
 for module in ['verification/fixtures/DeclarationDiscovery','verification/fixtures/GrandLockOriginalVector']:
  compile_support(module)
 regression=run('env','lean',str(PROJECT/'verification/ReviewRegression.lean'))
 assert regression.count('does not depend on any axioms')==9 and 'depends on axioms:' not in regression
 (OUTPUT/'REVIEW_REGRESSION.log').write_text(regression)
 # The fixture deliberately contains an unused axiom and a definition depending on it.
 try:
  environment_audit(['verification.fixtures.DeclarationDiscovery'])
 except AssertionError as error:
  assert 'Untrusted declarations:' in str(error), str(error)
 else:
  raise AssertionError('Audit accepted the deliberately untrusted fixture')
 rows=json.loads((OUTPUT/'ELABORATED_DECLARATIONS.json').read_text())
 names={r['name'] for r in rows}
 assert {'Outer.shorthand','Outer.Nested.instLabel','Outer.Nested.sealed',
         'Outer.Nested.deliberatelyUntrusted','Outer.Nested.usesUntrusted'} <= names
 assert any(n.endswith('.Outer.Nested.hidden') for n in names)
 safe=[r for r in rows if not r['axioms']]
 validate_environment_report(safe,{'verification.fixtures.DeclarationDiscovery'})
 (OUTPUT/'DISCOVERY_NEGATIVE_CONTROL.json').write_text(json.dumps(rows,indent=2)+'\n')
 # Differential duplicate-key and nested-object tests against Python dict semantics.
 rng=random.Random(1755)
 cases=[[("x",1),("x",2)],[("z",0),("a",1),("z",2)]]
 keys=['a','z','é','😀','quote"','line\n','']
 for _ in range(100):cases.append([(rng.choice(keys),rng.randrange(-50,51)) for _ in range(rng.randrange(15))])
 def leanstr(s):return json.dumps(s,ensure_ascii=False)
 def obj(pairs):return '.object ['+','.join('('+leanstr(k)+',.integer ('+str(v)+'))' for k,v in pairs)+']'
 expressions=[obj(c) for c in cases]
 expected=[json.dumps(dict(c),sort_keys=True,ensure_ascii=True,separators=(',',':')) for c in cases]
 expressions += ['.object [("nested",'+obj(c)+')]' for c in cases]
 expected += [json.dumps({'nested':dict(c)},sort_keys=True,ensure_ascii=True,separators=(',',':')) for c in cases]
 target=OUTPUT/'CANONICAL_DIFFERENTIAL.json'
 driver=OUTPUT/'CanonicalDifferential.lean'
 driver.write_text('import SFT.Host.Canonical\nimport Lean\nopen SFT.Host.Canonical\n#eval IO.FS.writeFile '+leanstr(str(target))+' (Lean.toJson ((['+','.join(expressions)+'] : List Value).map render)).compress\n')
 run('env','lean',str(driver))
 actual=json.loads(target.read_text());assert actual==expected
 modules=['SFT.Host.Canonical','SFT.Physics.GrandLockVector','SFT.Physics.GrandLockProbe','SFT.Physics.GrandLockCertificate','SFT.Physics.GrandLockCertificateAssembly']
 _,audit=environment_audit(modules)
 report={'status':'PASS','review':'https://github.com/MettaMazza/SFT-v4-LEAN-VERIFIED/issues/1#issuecomment-7199998323',
         'kernel_regressions':9,'canonical_python_differential_cases':len(cases)*2,
         'unused_axiom_and_transitive_dependency_rejected':True,
         'abbrev_instance_opaque_nested_private_discovered':True,'environment_audit':audit}
 (OUTPUT/'REVIEW_HARDENING.json').write_text(json.dumps(report,indent=2)+'\n')
 print(json.dumps(report))
if __name__=='__main__':main()
