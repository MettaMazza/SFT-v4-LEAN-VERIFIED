from pathlib import Path
import json,sys,itertools
w=Path('work');r=w/'turn1064_recovery';sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.chemistry;sft.chemistry.__path__.insert(0,str((w/'pinned1312/sft/chemistry').resolve()))
from sft.chemistry.computational_chemistry_laws_v1 import ProvenanceRecord
sources=[[]]+[list(x)for n in [1,2,3]for x in itertools.product(['','a','β',' '],repeat=n)]
translations=[[],[('','a')],[('a','')],[('','')],[('a','b')],[(' ','β')],[('a','b'),('b','a')],[('a','b'),('a','b')],[('a','b'),('','c')]]
codes=[[],['carrier'],['β','carrier','β']]
inputs=[];expected=[]
J=lambda x:json.dumps(x,ensure_ascii=False)
L=lambda xs:'['+','.join(J(x)for x in xs)+']'
for code,src,trans in itertools.product(codes,sources,translations):
 inputs.append('('+L(code)+','+L(src)+',['+','.join('('+J(a)+','+J(b)+')'for a,b in trans)+'])')
 try:
  p=ProvenanceRecord(tuple(code),tuple(src),tuple(trans));expected.append({'ok':{'carrier_code':list(p.carrier_code),'source_identities':list(p.source_identities),'reversible_translations':[list(x)for x in p.reversible_translations]}})
 except ValueError as e:expected.append({'error':str(e)})
(r/'ProvenanceProgram2071.lean').write_text('''import SFT.Chemistry.DatabaseProvenance
open SFT.Host.Canonical SFT.Chemistry.DatabaseProvenance
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def inputs : List (List String × List String × List (String × String)) := [\n'''+',\n'.join(inputs)+''']
def encode (r : Except String (Record String)) : Value := match r with
 | .error e=>.object [("error",.text e)]
 | .ok p=>.object [("ok",.object [("carrier_code",.array (p.carrierCode.map .text)),("source_identities",.array (p.sourceIdentities.map .text)),("reversible_translations",.array (p.reversibleTranslations.map fun (a,b)=>.array [.text a,.text b]))])]
def main : IO Unit := IO.println (render (.array (inputs.map fun (c,s,t)=>encode (construct c s t))))
''')
(w/'provenance2071_cases_expected.json').write_text(json.dumps(expected))
s=(w/'build_similarity2070_native.py').read_text().replace('MolecularSimilarity','DatabaseProvenance').replace('Similarity','Provenance').replace('similarity2070','provenance2071').replace('2070','2071')
s=s.replace("visit('SFT.Chemistry.MolecularGraphEnumeration')",'')
(w/'build_provenance2071_native.py').write_text(s)
print(len(inputs))
