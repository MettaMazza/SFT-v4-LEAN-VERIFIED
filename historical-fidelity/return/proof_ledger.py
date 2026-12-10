"""Reconcile every named review query with its evidence. No compiler runs by default."""
import argparse,collections,json,re,sys
from pathlib import Path as P
import pending as p
root=p.root
here=p.here
ledger=here/'proof-ledger.json'
summary='verification/TURN1409_IDENTITYCONTINUITY/identitycontinuity1409_full_entry_audit_report.json'
def names(path):
 return re.findall(r'(?m)^#print axioms (\S+)[ \t]*$',path.read_text())
def declarations(path,defs=False):
 stack=[]
 for number,line in enumerate(path.read_text().splitlines(),1):
  if line.startswith('namespace '):stack.append(line.split()[1])
  elif line.startswith('end ') and stack and line.split()[1]==stack[-1]:stack.pop()
  m=re.match((r"^(?:theorem|lemma|def)" if defs else r"^(?:theorem|lemma)")+r"\s+([\w'.]+)",line)
  if m:yield '.'.join(stack+[m[1]]),[p.rel(path),number]
def build(review):
 roots=[root/path for path in [*review.checks,*review.drivers] if names(root/path)]
 groups=[];wanted=set();deps={};locations={};queries=collections.defaultdict(list)
 for path in roots:
  ns=names(path)
  p.check(len(set(ns))==len(ns),str(path))
  closure=list(review.modules([path.relative_to(root)]))
  for dep in closure:
   if dep not in deps:deps[dep]=p.digest(root/dep)
  for n in ns:queries[n].append(p.rel(path))
  wanted.update(ns)
  groups.append(dict(group=path.stem,audit=p.rel(path),audit_sha256=p.digest(path),
   imports=len(closure),import_sha256=p.identity([(str(d),deps[d]) for d in closure]),
   declarations=[dict(name=n) for n in ns]))
 p.check(len({g['group'] for g in groups})==len(groups),'duplicate group')
 for path in [*roots,*(root/d for d in review.modules() if 'Historical' in str(d) or 'CrossHost' in str(d))]:
  for n,loc in declarations(path):
   p.check(n in wanted,'Missing named check for '+n)
   p.check(n not in locations or locations[n]==loc,'Duplicate source for '+n)
   locations[n]=loc
 for path in deps:
  if path.name.startswith('GrandLock'):
   for n,loc in declarations(root/path,True):
    if n in wanted:locations.setdefault(n,loc)
 logs=json.loads((here/'proof-logs.json').read_bytes())
 records=collections.defaultdict(list);hashes={}
 for log in logs:
  path=root/log;hashes[log]=p.digest(path)
  for i,line in enumerate(path.read_text().splitlines(),1):
   m=re.fullmatch(r"'([^']+)' does not depend on any axioms",line)
   if m and m[1] in wanted:records[m[1]].append([log,i])
 doc=json.loads((root/summary).read_bytes());hashes[summary]=p.digest(root/summary)
 completion=json.loads((root/'verification/TURN1409_IDENTITYCONTINUITY_COMPLETION.json').read_bytes())
 p.check(doc['status']=='PASS' and not completion['axiom_dependencies'] and
         doc['declarations']==completion['audited_declarations'] and
         len(set(doc['declarations']))==doc['count'],'Incorrect summary evidence')
 summary_names=set(doc['declarations'])
 p.check(summary_names<=wanted,'Unmapped summary names')
 env='verification/TURN1755_REVIEW_HARDENING/ELABORATED_DECLARATIONS.json'
 hashes[env]=p.digest(root/env)
 entries=json.loads((root/env).read_bytes())
 environment={}
 for index,item in enumerate(entries):
  n=item['name']
  if n not in wanted:continue
  p.check(n not in environment and item['axioms']==[] and not any(item[k] for k in ['unsafe','partial','generated_auxiliary']),n)
  environment[n]=[env,index]
 rows={};counts=collections.Counter()
 for n in sorted(wanted):
  kind='log' if n in records else 'summary' if n in summary_names else 'environment' if n in environment else 'open'
  if kind=='open':p.check(n in locations,'Missing source for '+n)
  counts[kind]+=1
  rows[n]=dict(evidence=kind,queries=queries[n],source=locations.get(n),logs=records.get(n,[]),
               environment_file_and_zero_based_index=environment.get(n),summary=summary if n in summary_names else None)
 counts.setdefault("open",0)
 for g in groups:
  g['open_names']=[x['name'] for x in g['declarations'] if rows[x['name']]['evidence']=='open']
 return dict(toolchain=(root/'lean-toolchain').read_text().strip(),groups=groups,counts=dict(counts),
             imports=len(deps),evidence_sha256=hashes,rows=rows)
def verify(review):
 data=build(review)
 p.check(data==json.loads(ledger.read_bytes()),'Named review evidence changed')
 print('Named review queries',len(data['rows']),data['counts'],'Saved evidence, including the completed supplementary checks.',flush=True)
 return data
def selected(data,choice):
 if choice=='all':return {g['group'] for g in data['groups']}
 if choice=='open':return {g['group'] for g in data['groups'] if g['open_names']}
 p.check(any(g['group']==choice for g in data['groups']),'Unknown group '+choice)
 return {choice}
def require_queries(data,visited):
 required={g['audit'] for g in data['groups']}
 p.check(required==set(visited),'Review query coverage differs: '+str(sorted(required.symmetric_difference(visited))))
if __name__=='__main__':
 if not __debug__:raise SystemExit('Assertions must be enabled')
 import review_build as review
 parser=argparse.ArgumentParser(description=__doc__)
 parser.add_argument('--check',metavar='open|all|GROUP',help='Run complete selected query files serially through the macOS guard')
 args=parser.parse_args()
 data=verify(review)
 if args.check:p.run(selected(data,args.check),data,lambda:build(review))
