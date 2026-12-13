"""Look for recorded file identities across groups written by distinct historical sources."""
from pathlib import Path
import hashlib,itertools,json
review=Path('milestone2781/review')
pinned=Path('milestone1500/pinned')
digest=lambda b:'sha256:'+hashlib.sha256(b).hexdigest()
def group(path,claim):
    if path.startswith('claims/'):
        directory=path.split('/')[1]
        return ('claim' if directory==claim else 'dependency')+':'+Path(path).name
    return str(Path(path).parent)+':'+Path(path).suffix
def recover(i):
    file=review/f'{i}-manifest-difference.json'
    rec=json.loads(file.read_bytes());rows=rec['declared_files']
    groups={};pieces=[]
    for n,row in enumerate(rows):
        path=row['path']
        data=(pinned/path).read_bytes()
        crlf=data.replace(b'\r\n',b'\n').replace(b'\n',b'\r\n')
        assert digest(data)==row['content_hash']
        serialize=lambda h:json.dumps(dict(path=path,content_hash=h),sort_keys=True,separators=(',',':')).encode()
        choices=(serialize(row['content_hash']),serialize(digest(crlf)))
        pieces.append(choices)
        if choices[0]!=choices[1]:groups.setdefault(group(path,rec['claim']),[]).append(n)
    names=list(groups)
    rowgroups={index:n for n,k in enumerate(names) for index in groups[k]}
    for flags in itertools.product((False,True),repeat=len(names)):
        if sum(flags) in [0,len(names)]:continue
        manifest=b'['+b','.join(parts[flags[rowgroups[n]]] if n in rowgroups else parts[0] for n,parts in enumerate(pieces))+b']'
        if digest(manifest)==rec['required']:
            return dict(position=i,matched=True,crlf_paths=[r['path'] for n,r in enumerate(rows) if n in rowgroups and flags[rowgroups[n]]],manifest=json.loads(manifest))
    return dict(position=i,matched=False,groups=names,source_groups_examined=2**len(names)-2)
rows=[recover(i) for i in range(2757,2769)]
(review/'reconstruction-line-ending-groups.json').write_text(json.dumps(rows,indent=2)+'\n')
print([(r['position'],r['matched']) for r in rows])
