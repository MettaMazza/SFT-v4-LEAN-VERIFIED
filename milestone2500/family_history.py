from pin import *
import re
entries=sp.check_output(repo+['ls-tree','-r',pin,'audits'],text=True).splitlines()
pattern=re.compile(r'audits/(?:(?:computation|comp)_(?:formx|cblx|cplxx|algx|semx|distx|secx|learnx|scix|valid|hand)|(?:quantum_computation|quantum)_revx)_',re.I)
files={}
for entry in entries:
 meta,path=entry.split('\t',1)
 if not pattern.match(path):continue
 tree[path]=meta.split()[2]
 files[path]=sha(raw(path))
(root/'milestone2500/review/family-history.json').write_text(dump(dict(pin=pin,files=files)))
print(len(files),[k for k in files if 'HALT' in k])
