from pin import *
import ast
k='SFT-QUANTUM-VALID-REVERSIBLE-001';f='claims/'+k+'/';c=get(current(k));e=get(c['engine_receipt_path'])
print('certificate',current(k),c['source_manifest_hash']);print('receipt keys',list(e))
def walk(x):
 if isinstance(x,dict):
  for a,b in x.items():
   if 'manifest' in a:print(a,str(b)[:1000])
   elif isinstance(b,(list,dict)):walk(b)
 elif isinstance(x,list):
  for y in x:walk(y)
walk(e)
