from pin import *
import re
entries=sp.check_output(repo+['ls-tree','-r',pin,'audits'],text=True).splitlines()
pattern=re.compile(r'audits/(?:(?:mathematics|math)_(?:linear|alg|order|geom|topo|calc|anal|eqn|meas|prob|opt|dyn|logic|cat|num|symb|xint|valid|hand)|(?:information_science|info)_symrep)_',re.I)
files={}
for entry in entries:
 meta,path=entry.split('\t',1)
 if not pattern.match(path):continue
 tree[path]=meta.split()[2]
 files[path]=sha(raw(path))
(root/'milestone2000/review/family-history.json').write_text(dump(dict(pin=pin,files=files)))
print(len(files),[k for k in files if 'HALT' in k])
