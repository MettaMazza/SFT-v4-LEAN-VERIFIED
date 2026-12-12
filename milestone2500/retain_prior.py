from pin import *
r=root/'milestone2500/review'
x=read(r/'earlier-evidence.json')
paths={}
for k,c in x['claims'].items():
 p=c['receipt_path']
 if p not in paths:paths[p]=sha(raw(p))
(r/'earlier-receipt-files.json').write_text(dump(paths))
print(len(paths))
