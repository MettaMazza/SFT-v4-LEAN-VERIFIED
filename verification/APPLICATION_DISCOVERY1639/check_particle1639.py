from pathlib import Path
import csv,json,struct,hashlib
root=Path('work/particle0262_source/src/particle/data');rows={}
for name in ['particle2025.csv','nuclei2022.csv']:
 for r in csv.DictReader(l for l in (root/name).read_text().splitlines() if not l.startswith('#')):
  rows[int(r['ID'])]=r
ids=sorted(rows,key=lambda n:abs(4*n-1))
actual=list(csv.reader(Path('work/particle_rows1639.tsv').read_text().splitlines(),delimiter='\t'))
assert [int(r[0])for r in actual]==ids
bits=lambda x:struct.pack('>d',float(x))
for line in actual:
 raw=rows[int(line[0])]
 for i,k in [(2,'Mass'),(3,'MassUpper'),(4,'MassLower')]:
  if float(raw[k])<0:assert line[i]=='None',(line[0],k,line[i])
  else:assert bits(line[i])==bits(raw[k]),(line[0],k,line[i],raw[k])
names={r['STR']:int(r['PDGID'])for r in csv.DictReader(l for l in (root/'pdgid_to_evtgenname.csv').read_text().splitlines() if not l.startswith('#'))}
queries=list(csv.reader(Path('work/particle_queries1639.tsv').read_text().splitlines(),delimiter='\t'))
for name,mass in queries:assert bits(mass)==bits(rows[names[name]]['Mass']),name
report=dict(status='PASS',records=len(actual),mass_fields_bit_equal=3*len(actual),query_fields_bit_equal=len(queries),ordered_identifiers_equal=True,source_files=[dict(file=n,sha256=hashlib.sha256((root/n).read_bytes()).hexdigest())for n in ['particle2025.csv','nuclei2022.csv','pdgid_to_evtgenname.csv']],original_programs_executed=False)
Path('work/particle_source1639.json').write_text(json.dumps(report,indent=2)+'\n');print(report)
