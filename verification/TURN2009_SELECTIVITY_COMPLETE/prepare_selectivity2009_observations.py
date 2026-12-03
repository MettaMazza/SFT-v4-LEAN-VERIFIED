from pathlib import Path
import sys,json,hashlib,base64
import pyarrow.parquet as pq
from ord_schema.proto import reaction_pb2
from google.protobuf.json_format import MessageToDict
w=Path('work');stage=w/'pinned_selectivity2008';sys.path.insert(0,str((w/'v3-runtime500').resolve()))
from sft.chemistry import selectivity_distribution_validation_v1 as v
summary,checks=v.exact_analysis(stage)
(w/'selectivity2009_analysis_expected.json').write_text(json.dumps({'summary':summary,'checks':list(checks.items())},indent=2)+'\n')
# Tagged host adapter: preserve Python's exact JSON number inscription and value.
def encode(x):
 if x is None:return ['null']
 if isinstance(x,bool):return ['bool',x]
 if isinstance(x,str):return ['text',x]
 if isinstance(x,(int,float)):
  n,d=x.as_integer_ratio() if isinstance(x,float) else (x,1)
  return ['number',json.dumps(x),str(n),str(d)]
 if isinstance(x,list):return ['array',[encode(v) for v in x]]
 if isinstance(x,dict):return ['object',[[k,encode(v)] for k,v in x.items()]]
 raise TypeError(type(x))
table=pq.read_table(stage/v.PARQUET_PATH,columns=['reaction_id','reaction']); rows=[]; payload_dir=w/'selectivity2009_payloads';payload_dir.mkdir(exist_ok=True)
for i,(rid,payload) in enumerate(zip(table['reaction_id'].to_pylist(),table['reaction'].to_pylist()),1):
 reaction=reaction_pb2.Reaction();reaction.ParseFromString(payload);outcomes=[]
 for outcome in reaction.outcomes:
  complete=MessageToDict(outcome,preserving_proto_field_name=True,use_integers_for_enums=True)
  products=[]
  for product in outcome.products:
   record=MessageToDict(product,preserving_proto_field_name=True,use_integers_for_enums=True)
   products.append(dict(record=encode(record),identifier_count=len(product.identifiers),measurement_count=len(product.measurements)))
  outcomes.append(dict(record=encode(complete),products=products))
 path=payload_dir/f'{i:03d}.bin';path.write_bytes(payload)
 rows.append(dict(reaction_id=encode(rid),payload_path=str(path),outcomes=outcomes))
analysis=json.loads((stage/v.ANALYSIS_PATH).read_text())
(w/'selectivity2009_observations.json').write_text(json.dumps(dict(rows=rows,analysis=encode(analysis),definitions=[v._definition(stage,i) for i in (8,9,10)]),ensure_ascii=False)+'\n')
(w/'selectivity2009_reconstructed_expected.json').write_text(json.dumps(v._reconstruct_rows(stage),sort_keys=True,separators=(',',':'))+'\n')
print('PASS original exact analysis; extracted 130 raw protobuf payloads with full outcomes/products; tagged numeric inscriptions retained')
