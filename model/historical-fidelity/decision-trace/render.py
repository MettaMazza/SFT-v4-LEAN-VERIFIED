import json,os,hashlib,re
from pathlib import Path as P
from html import escape as e
from urllib.parse import quote
os.chdir(P(__file__).resolve().parent)
load=lambda f:json.loads(P(f+'.json').read_text())
rows=load('chain');hist=load('revisions');s=load('../adverse-review/screen')
cases=P('cases.txt').read_text().strip().split('\n\n')
assert len(cases)==len(rows)==14
assert {x['id'] for x in s['rows'] if x['matched']}=={x['id'] for x in rows}
base='https://github.com/MettaMazza/'
v3=base+'ernos-labs-sft-platform/blob/'+s['pin']+'/'
def a(p,t,n=None):
 if not p.startswith(('https:', '#')):
  assert P(p).is_file(),p
  if n:assert len(P(p).read_bytes().splitlines())>=int(n),(p,n)
 return '<a href="'+quote(p,safe='/:#')+('#L'+str(n) if n else '')+'">'+e(t)+(f' · L{n}' if n else '')+'</a>'
def lean(m,n=None):return a('../../SFT/Physics/'+m+'.lean',m,n)
def paper(n):return a('../../ZENODO_PAPER_DRAFT.txt','Manuscript',n)
def cert(k):return a(v3+'claims/SFT-PHYS-'+k+'/certificate.json',k)
out=['''<!doctype html><html lang=en><meta charset=utf-8><meta name=viewport content="width=device-width, initial-scale=1"><title>How fourteen rows became “adverse”</title>
<style>body{max-width:900px;margin:auto;padding:4vw;color:#162937;background:#fafbf8;font:17px/1.58 system-ui}h1,h2{font-family:Georgia,serif;line-height:1.17}h1{font-size:clamp(34px,6vw,58px)}h2{font-size:30px}h3{font-size:18px;margin-bottom:0}p{margin:.4em 0 1em}a{color:#005e77;overflow-wrap:anywhere}small,summary{color:#445865}section{border-top:2px solid #19766d;padding:1em 0}aside{background:#e5f1ec;padding:1em}summary{cursor:pointer}li{margin:.3em 0}details{overflow-wrap:anywhere}nav{columns:2}nav a{display:block;margin:.4em} @media(max-width:650px){nav{columns:1}}@media print{section{break-before:page}details>*{display:block}a{color:inherit}}</style>
<small>SFT · Historical fidelity investigation · 6 December 2026</small><h1>How fourteen rows became “adverse”</h1>
<aside><b>Systematic mishandling is documented.</b> The selection rule confuses language with results. Some validators also require a known miss. In other cases a later rule makes agreement easier to report. The evidence identifies where those decisions matter. It does not establish a common motive or show that every original discrepancy was manufactured.</aside>
<h2>What I got wrong</h2><p>I treated reproducing a classification as an answer to whether my handling helped produce it. That left the choice of claim, evidence and success criterion largely unexamined. I also repeated an adverse framing without showing successful successors alongside their predecessors. Those were my reporting decisions. I withdraw that framing.</p>
<p>Three rows describe physical tension or initial mismatch. Six report favourable measured comparisons and prohibit rewarding a mismatch. Two concern observational limits. Two preserve mixed results with required misses. One records a historical precision miss with an admitted successor. These groups account for all fourteen once. Two of the fourteen are formal. None of these counts measures independent experimental defeats.</p><nav>''']
for i,c in enumerate(cases,1):out.append(a('#r'+str(i),str(i)+'  '+c.split(' | ')[0]))
out.append('</nav>'+a('#method','Evidence, limits and reproduction'))
pub='../../publication/investigations/20261204-exhaustive-v3-audit'
out.append(f'''<h2>Where the distortion entered</h2>
<p>The {a(v3+'tools/build_physics_grand_lock_input.py','V3 selector',109)} searches statement and result text for {e(', '.join(s['keywords']))}. The {a('../adverse-review/screen.json','347-row census')} yields 12 of 234 empirical entries and two formal entries. Negation, technical meanings and successors receive no special treatment. The index can omit the actual discrepancy while selecting its favourable successor. Common scale and thermal history both show this reversal.</p>
<p>V4 preserves that list. {lean('GrandLockObservationAnalysis',16)} checks size, uniqueness and membership. {lean('GrandLockObservationProofMissingAdverse')} tests a particular deletion. In the {a('../adverse-review/check.log','Lean checks')}, replacing all fourteen selected IDs together survived the inner check. The surrounding digest still binds the archived bytes. A different file can fail integrity checks even when its scientific content improves. Lean checks the proposition encoded in each theorem. The deletion result cannot establish completeness of the selection or fidelity to earlier derivations.</p>
<p>The {paper(28669)} describes a narrower test. The stronger claim that hiding an inconvenient point breaks compilation appears in the {a('../../peer-review/EXHAUSTIVE_V3_AUDIT_GEMINI4_NEON_BLOG_POST.md','review copy',413)}, {a(pub+'/manuscript.md','publication',371)} and {a(pub+'-1.1/manuscript.md','revision',376)}. The detailed manuscript retains work missing from that framing. I cannot identify the first editor from these copies.</p>
<h3>Comparison with favourable treatment</h3><p>The same historical gates reject losing an expected agreement and gaining an unexpected one. Criticality and electroweak show both directions under controlled changes. Proton 003 is especially asymmetric because overlap triggers rejection while a far miss can retain the near-scale label. Conversely, pooling critical residuals, changing the primary electroweak comparison and converting helium improve later conclusions. A later improvement may be justified. It still needs its own stated assumptions.</p>
<p>An omitted control is particularly informative. {lean('QuarkComparisonMeasurement',25)} and its {a(v3+'sft/physics/matter_flavour_validation_v1.py','V3 source',167)} require three CKM matches and an s23 miss at three uncertainty widths. The keyword list misses this mixed result. Its successor reports four matches ({paper(24343)}). Thus a required miss can disappear from the index altogether. The comparisons establish inconsistent visibility and outcome-sensitive rules. They do not estimate a population-wide preference or identify a training-induced motive.</p>
<h3>Corrections in order</h3><ol><li>Withdraw the public guarantee. Suggested wording follows. “A text search selected fourteen records, including two formal entries. Lean verifies a specified deletion case. The archive binds a fixed snapshot. Neither check establishes that every discrepancy was selected.”</li><li>Pair proton 003 with 004 and record the successor condition. Pair each mixed comparison with its later treatment. Keep original numerical misses visible.</li><li>Separate historical reproduction from measurement scoring. Return the measured quantities even when the sign changes. Apply the same criteria to improvements and deteriorations. Preserve alternative derivations and label changes in the question.</li></ol>''')
extra={2:[paper(28090)],4:[lean('CommonScaleAxisMeasurement',118)],7:[lean('CriticalObservationValidation',68)],9:[lean('PrecisionValidationOperations')],10:[lean('FiniteLoop'),cert('FIELD-FINITE-LOOP-CLOSURE-003')],13:[paper(24406),cert('MATTER-PROTON-ELECTRON-TERMINAL-004'),a('../adverse-review/proton.log','Changed target')],14:[paper(63500)]}
for i,(c,r) in enumerate(zip(cases,rows),1):
 title,refs,loc,*body=c.splitlines();assert len(body)==4
 m,n=loc.split(';');m,l=m.split();t,u=title.split(' | ')
 links=[]
 for ref in refs.split(';'):
  v,p,line=ref.split();repo='SFT-v'+v;meta=load('../lineage/'+repo+'-audit')
  local='../../publication/emergency/riemann-comparison/original-snapshots/'+repo+'/'+p
  b=P(local).read_bytes();assert hashlib.sha1(b'blob '+str(len(b)).encode()+b'\0'+b).hexdigest()==meta['blobs'][p],p
  links.extend([a(local,repo+' '+p,line),a(meta['url'].replace('/commit/','/blob/')+'/'+p,'public',line)])
 first=hist[r['paths'][0]][0];k=r['id']
 out.append(f'<section id="r{i}"><small>{i:02} / 14 · {k}</small><h2>{e(t)}</h2><b>{e(u)}</b><p>{"Empirical" if r["empirical"] else "Formal"} · Registered {first["date"]} · Matched {e(", ".join(r["matched"]))}</p>')
 for h,b in zip(['Earlier work','What changed through V3 and Lean','Effect and responsibility','Required correction'],body):out.append('<h3>'+h+'</h3><p>'+e(b)+'</p>')
 out.append('<small>Earlier sources · '+' · '.join(links)+'</small><p>'+' · '.join([lean(m,l),paper(n),a('../../'+r['receiptV4'],'Local receipt'),a(base+'SFT-v4-LEAN-VERIFIED/blob/'+r['v4_commit']+'/'+r['receiptV4'],'Public receipt')]+extra.get(i,[]))+'</p>')
 out.append('<details><summary>Selection context, original condition, dependencies and implementation files</summary>')
 x=r['statement']+' '+r['result']
 for w in r['matched']:
  j=x.lower().index(w);out.append('<p>…'+e(x[max(0,j-75):j+len(w)+85])+'…</p>')
 out.append('<b>Certificate condition as recorded</b><p>'+e(str(r['falsification'] or 'No separate condition in this field.'))+'</p>Registered provenance · '+e(str(r['provenance']))+'<p>Direct dependencies · '+e(', '.join(r['dependencies']))+'</p>')
 out.append(a(base+'ernos-labs-sft-platform/commit/'+first['commit'],'Registration commit')+'<ul>'+''.join('<li>'+a(v3+p,p)+'</li>' for p in r['v3_files'])+'</ul></details>'+a('#method','Methods')+' · '+a('#r1','First case')+'</section>')
out.append(f'''<section id="method"><h2>Evidence and limits</h2>
<p>Earlier links identify the closest recovered arguments in the July 1 and July 7 snapshots. Each cited file matches its pinned Git blob. A related argument alone cannot establish direct descent, deletion or who made a substitution. Local line numbers are provided for text editors. Public source links pin revisions.</p>
<p>The {a('revisions.json','V3 file histories')} place four registrations on July 24 and ten on July 26. July 25 changes include shared manifest handling and provenance assignment. The July 27 {a('../readmission.json','readmissions')} change identity fields for early electroweak, loops, Majorana and proton without changing the stated result or falsification condition. None of the fourteen certificates explicitly names an execution file. I traced the conventional wrapper through imports and completion records. That identification is inferred.</p>
<p>The {a('chain.json','row records')} contain source hashes, dependencies, wrapper imports and Lean files. All fourteen {a('v4-revisions.json','public receipts')} match the local copies. Thirteen provide comparable module hashes, with 197 matching references to 196 files. Cosmic 032 lacks that same evidence format. Both {a('editions.json','0.6 archives')} match all 352 checked paths each, including receipts. This localizes several changes before V4 and rules out drift between those copies on the checked paths. It cannot establish that each translation captured everything.</p>
<p>Registration commits carry the label Maria Smith. The {a(base+'SFT-v4-LEAN-VERIFIED/commit/a49af0235d28d7db93132933d50641ddd95b3bc8','V4 integration')} is associated with MettaMazza. Account metadata does not establish who typed a change, instructed it or approved its interpretation. I attribute decisions to the earliest evidenced implementation and take responsibility for my own summaries. Missing drafts, private instructions and untraced alternatives remain unknown.</p>
<h3>Controlled checks</h3><p>{a('Direction.lean','Direction tests')} · {a('direction.log','Outputs')}. Synthetic changes isolate inner functions while keeping the other inputs fixed. The old electroweak conjunction is restated using current interval operations. The successor predicate runs directly. Majorana changes a status field only. The loop reader is tested in isolation. These inputs were never submitted for admission.</p>
<p>{a('Versions.lean','Version comparisons')} · {a('versions.log','Outputs')}. These Lean calculations isolate selected differences. The cosmology comparison fixes the Hubble interval. The Regge comparison assumes the earlier ground index equals spin minus one. Earlier fitted inputs limit independence. See also {a('../adverse-review/compare.log','comparison results')} and {a('../adverse-review/Check.lean','earlier checks')}.</p>
<p>This report covers every selected row and targeted controls. It does not exhaust all unselected claims, unpublished versions or possible causes. No original engine was run. Restoration remains paused. All corrections here are proposed. No official verdict or publication was edited. The {a('../adverse-review/status.txt','earlier restoration status')} is dated.</p></section></html>''')
P('Report.html').write_text('\n'.join(out))
