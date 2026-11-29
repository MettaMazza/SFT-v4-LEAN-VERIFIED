from pathlib import Path
import re,json
w=Path('work');r=w/'turn1064_recovery';p=r/'ZENODO_PAPER_DRAFT.txt';old=p.read_text();changes=[]
pattern=re.compile(r'(?<![\w./\\])((?:all|after|complete|full))(\d[\d,]*)([A-Za-z]*)',re.I)
def fix_chunk(s):
 def sub(m):
  new=m[1]+' '+m[2]+(' '+m[3]if m[3]else'');changes.append({'before':m[0],'after':new});return new
 return re.sub(r'-fieldanalysis\b','-field analysis',pattern.sub(sub,s))
parts=re.split(r'(```[\s\S]*?```|`[^`\n]*`)',old);new=''.join(x if i%2 else fix_chunk(x)for i,x in enumerate(parts))
assert re.sub(r'\s+','',new)==re.sub(r'\s+','',old),'Only whitespace corrections authorized'
assert 'NuclearBindingScoreClosure1/2/4/8.complete0' in new
p.write_text(new)
(w/'paper1947_spacing_corrections.json').write_text(json.dumps({'status':'PASS','scope':'Working manuscript prose; code spans and qualified identifiers protected','only_whitespace_changed':True,'changes':changes},indent=2)+'\n')
# The queued Engineering controller has not started; adjust only its paper prose.
p=w/'continue_engineering_to1345.py';s=p.read_text();assert 'full256candidate' in s;p.write_text(s.replace('full256candidate','full 256 candidate'))
print('Corrected',len(changes),'compressed number/word occurrences; mathematical/source tokens unchanged')
