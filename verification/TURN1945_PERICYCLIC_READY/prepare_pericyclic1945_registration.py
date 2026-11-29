from pathlib import Path
w=Path('work');s=(w/'register_rearrangement1504.py').read_text().replace('Rearrangement','Pericyclic').replace('rearrangement1504','pericyclic1945').replace('TURN1504_REARRANGEMENT','TURN1945_PERICYCLIC').replace('SFT-CHEM-REARRANGEMENT-REACTION-FAMILY-011','SFT-CHEM-PERICYCLIC-REACTION-FAMILY-012').replace('rearrangement_reaction','pericyclic_reaction')
a=s.index('reports=');b=s.index('lock=open',a)
s=s[:a]+'''reports=['pericyclic1944_full_audit_report.json','pericyclic1941_program_report.json','pericyclic1941_independent_report.json','pericyclic1942_analysis_report.json','pericyclic1943_validation_report.json']
for f in reports:assert json.load(open(w/f))['status']=='PASS',f
audit=json.load(open(w/reports[0]));names=audit['declarations']
for rel,h in audit['source_sha256'].items():assert H(r/rel)==h
assert json.load(open(w/'pericyclic1943_validation_output.json'))==json.load(open(w/'pericyclic1943_validation_expected.json'))
assert json.load(open(w/'pericyclic1943_validation_output.json'))['passed']
independent=json.load(open(w/'pericyclic1941_independent_report.json'))['cases'];assert len(independent)==4
assert all(x['result']['passed']==(x['case']=='original') for x in independent)
'''+s[b:]
s=s.replace("old=c['summary'].copy();assert old['fully_reconstructed_claims']==1055","old=c['summary'].copy();oldCount=old['fully_reconstructed_claims'];newCount=oldCount+1\nstate=json.load(open(r/'CONTINUATION_STATE.json'));assert state['scientific_cursor']['next']==cid, 'Preserve source order; current entry is not Pericyclic'")
a=s.index('scopeText={');b=s.index('scopes={}',a)
s=s[:a]+'''scopeText={
'Pericyclic':'Original ordered atom/support guards; complete generated cycle; positive cycle-confined moved-support family; all10returned fields, four face assignments, two relative classes, complement pairs, exact reverse and unchanged extension.',
'PericyclicWitnesses':'Original six-occurrence constructor and all10operational witnesses; kernel proofs of four assignments, two relative classes and originalTenWitnesses.',
'PericyclicGrammar':'Original8axes, all256alternatives in source order, complete census, source decision/criteria equivalence and unique preserving form.',
'PericyclicEvidence':'Original registration, ten computed witnesses, all256decisions, closure, four controls and unknown-ID behavior.',
'PericyclicSource':'All15original authority hashes, original preseal payload/three flags and32ordered primary-row boundary.',
'PericyclicAnalysis':'Original archive custody/all43file hashes, XML row reconstruction with carried image,32primary rows,12article/203supplement page normalization and hashes,CIF,twoIUPACrecords,38targetchecks and all12summaryfields.',
'PericyclicExperiment':'Original38target/source references,8dimensions,10witnesses, capability-closed prediction, envelope, registration and spec guards.',
'PericyclicValidation':'Original capability execution, package audit, prediction seal, isolation, custody, release, all comparisons, omitted-row control,seven measurements and12field empirical report.'}
'''+s[b:]
a=s.index(" if '/PericyclicWitnessGraphs/'");b=s.index(' scopes[rel]=',a)
s=s[:a]+" source=(batch if m in ['PericyclicSource','PericyclicExperiment'] else val if m in ['PericyclicAnalysis','PericyclicValidation'] else law);scope=scopeText[m]\n"+s[b:]
s=s.replace("artifact_runtime_parity='PASS fresh complete256-candidate programme; three original ten-field results/reverse/successor and both rejection controls; full9-field analysis/16checks and12-field seven-message empirical report match pinnedV3; original independent controls pass; combined eleven-witness kernel equality empty axioms.'","artifact_runtime_parity='PASS complete256candidate programme, original independent validator and three adverse cases; all10kernel witnesses; full12field analysis/38checks and complete12field/seven-message empirical report match pinnedV3;132audited declarations empty axioms.'")
s=s.replace('fully_reconstructed_claims=1056','fully_reconstructed_claims=newCount')
a=s.index("for fn in ['README.md'");b=s.index('nextId=',a)
s=s[:a]+'''for fn in ['README.md','docs/assets/sft-banner.svg','ZENODO_PAPER_DRAFT.txt']:
 p=r/fn;s=p.read_text()
 if fn=='ZENODO_PAPER_DRAFT.txt':
  s=s.replace(f'Current native verification: {oldCount:,} entries complete.',f'Current native verification: {newCount:,} entries complete.')
 else:
  for a,b in [(f'{oldCount:,} / 2,781',f'{newCount:,} / 2,781'),(f'{oldCount} / 2,781',f'{newCount} / 2,781'),(f'{oldCount:,} entries complete',f'{newCount:,} entries complete'),(f'{2781-oldCount:,} entries remain unfinished.',f'{2781-newCount:,} entries remain unfinished.')]:s=s.replace(a,b)
  for key in ['axiom_free_exported_results','axiom_free_audited_definitions_and_theorems']:s=s.replace(f'{old[key]:,}',f'{c["summary"][key]:,}')
 if fn=='README.md':
  s=re.sub(r'\\[latest completion evidence\\]\\([^)]*\\)','[latest completion evidence]('+receipt+')',s)
  s=re.sub(r'([0-9,]+) candidate records matched',lambda m:f'{int(m[1].replace(",",""))+256:,} candidate records matched',s)
 p.write_text(s)
'''+s[b:]
a=s.index("s=json.load(open(r/'CONTINUATION_STATE.json'));")
s=s[:a]+'''s=json.load(open(r/'CONTINUATION_STATE.json'));s['scientific_cursor']={'completed':cid,'next':nextId,'next_milestone':1500,'action':'Continue '+nextId+' from pinned V3; Pericyclic complete. Preserve all current source-bound proof and output evidence.'};s['authorized_action']=f'{newCount} complete. Continue '+nextId+' in dependency order toward1500; bounded processes; update counts,paper,timeline,push; pause at1500 for review.';s['pericyclic1945']=record;(r/'CONTINUATION_STATE.json').write_text(json.dumps(s,indent=2)+'\\n')
with(r/'ZENODO_PAPER_DRAFT.txt').open('a')as f:f.write('\\n'+(w/'pericyclic1944_paper_section.txt').read_text()+f'\\nRegistered complete at {newCount:,} / 2,781. All original programme, independent-validator, analysis and empirical comparisons passed. Completion evidence: '+receipt+'; chronology TURN1945.\\n')
with(r/'TIMELINE.txt').open('a')as f:f.write('\\nTURN1945 '+now+f' — Registered Pericyclic012 after exact current-source audit132declarations/8modules, complete256programme, original independent validator plus3adverse cases, full38target analysis and complete empirical comparison passed. Reused verified core and native outputs without rerunning. All actual prerequisite records complete and recorded cursor matches this entry. Updated completion{oldCount}→{newCount}, source correspondence, theorem imports/counts, README/banner numerator and complete mathematical paper section with source/Lean/timeline references. Next '+nextId+' toward1500.\\n')
print('REGISTERED',newCount,'next',nextId)
'''
(w/'register_pericyclic1945.py').write_text(s)
compile(s,'register_pericyclic1945.py','exec')
print('Prepared exact-source registration; guarded by reports, prerequisites and current cursor; not executed')
