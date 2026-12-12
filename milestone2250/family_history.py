from pin import *
import re
entries=sp.check_output(repo+['ls-tree','-r',pin,'audits'],text=True).splitlines()
pattern=re.compile(r'audits/(?:(?:information_science|info)_(?:record|source|measure|signal|comp|chan|noise|code|rel|coarse|retr|infer|priv|therm|corr|sem|valid|hand)|(?:computation|comp)_formx)_',re.I)
files={}
for entry in entries:
 meta,path=entry.split('\t',1)
 if not pattern.match(path):continue
 tree[path]=meta.split()[2]
 files[path]=sha(raw(path))
(root/'milestone2250/review/family-history.json').write_text(dump(dict(pin=pin,files=files)))
print(len(files),[k for k in files if 'HALT' in k])
