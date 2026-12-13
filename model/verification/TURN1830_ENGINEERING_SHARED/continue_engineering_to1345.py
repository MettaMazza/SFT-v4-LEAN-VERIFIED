"""Run source-bound Engineering entries after the completed Social handoff, in dependency order."""
from pathlib import Path
import json,subprocess,sys,datetime,shutil,ast
w=Path('work');r=w/'turn1064_recovery';sys.path.insert(0,str((w/'v3-runtime500').resolve()))
from sft.engineering_translation.obligations import ENGINEERING_OBLIGATIONS,FAMILY_ORDER
from sft.social_collective_systems.obligations import SOCIAL_OBLIGATIONS
from sft.engineering_translation.generated_law import BLUEPRINT_BY_CLAIM
base=next(x for x in SOCIAL_OBLIGATIONS if x.claim_id=='SFT-SOCIAL-CULTURE-001')
ordered=r"""For every original lifecycle index \(i\in\{1,2,3,4,5,6\}\),
\[(i+1)/8-i/8=1/8>0,\qquad1/8<2/8<3/8<4/8<5/8<6/8<7/8.\]
This is the source's ordered_lifecycle witness.
"""
identity=r"""The component name is retained while its version differs:
\[(\mathrm{part\!\!-a},\mathrm{v1})\ne(\mathrm{part\!\!-a},\mathrm{v2}).\]
Thus component_identity_retained holds by the unequal second coordinates.
"""
interface=r"""The source and sink labels differ, so the ordered interfaces are distinct:
\[(\mathrm{source},\mathrm{sink})\ne(\mathrm{sink},\mathrm{source}).\]
This is directed_interface_retained.
"""
resources=r"""The original resource account is \(R=(1/8,2/8,1/8,4/8)\). Its exact additions are
\[0+1/8=1/8,\quad1/8+2/8=3/8,\quad3/8+1/8=4/8,\quad4/8+4/8=1.\]
All four parts are positive and resource_account_closes is true.
"""
evidence=r"""The original evidence classes are
\[E=\{\mathrm{requirement},\mathrm{design},\mathrm{test},\mathrm{simulation},\mathrm{demonstration},\mathrm{observation},\mathrm{anomaly}\}.\]
Their seven distinct labels give \(|E|=7\), the evidence_classes_distinct witness.
"""
alternatives=r"""For the source alternatives \(A=(1/7,2/7,4/7)\),
\[0+1/7=1/7,\quad1/7+2/7=3/7,\quad3/7+4/7=1.\]
This proves the exact three_alternatives_complete witness.
"""
feedback=r"""Using the original Fold,
\[F(x)=\begin{cases}2x,&2x\le1,\\2x-1,&2x>1,\end{cases}\]
\[F(1/3)=2/3,\qquad F(2/3)=4/3-1=1/3.\]
The two equalities form feedback_recurrence. The second family conjunct retains the original loss of an unheld predecessor:
\[1/4\ne3/4,\qquad F(1/4)=2/4=1/2,\qquad F(3/4)=6/4-1=1/2.\]
Both original witnesses hold; neither predecessor identity is reconstructed from their common output alone.
"""
platforms=r"""The original platform tuple is \(P=(\mathrm{macOS},\mathrm{Windows},\mathrm{Linux})\). Counting its three positions gives \(\operatorname{length}(P)=3\), exactly cross_platform_count_positive_finite.
"""
math=[ordered,identity+interface,resources,evidence,alternatives,feedback,ordered,evidence,platforms,ordered+resources,evidence,identity]
fw=[['ordered_lifecycle'],['component_identity_retained','directed_interface_retained'],['resource_account_closes'],['evidence_classes_distinct'],['three_alternatives_complete'],['feedback_recurrence','merged_output_loses_unheld_predecessor'],['ordered_lifecycle'],['evidence_classes_distinct'],['cross_platform_count_positive_finite'],['ordered_lifecycle','resource_account_closes'],['evidence_classes_distinct'],['component_identity_retained']]

names=['prepare_socialculture1754_original.py','generate_socialculture1754.py','generate_socialculture1754_empirical.py','prepare_socialculture1754_empirical.py','build_socialculture1754_core.py','build_socialculture1754_rest.py','build_socialculture1754_native.py','build_socialculture_programme1754_native.py','check_socialculture_programme1754_native.py','run_socialculture1754_checks.py','run_socialculture1754_pipeline.py']
for i,row in enumerate(ENGINEERING_OBLIGATIONS):
 bp=BLUEPRINT_BY_CLAIM[row.claim_id]
 n=1840+i;count=1273+i;key=row.claim_id.removeprefix('SFT-ENG-').removesuffix('-001');module='Engineering'+''.join(x.title()for x in key.split('-'));tag='engineering'+key.lower().replace('-','')
 coverage=json.loads((r/'COVERAGE.json').read_text());by={x['claim_id']:x for x in coverage['claims']};entry=by[row.claim_id]
 if entry['lean_status']=='complete':continue
 assert coverage['summary']['fully_reconstructed_claims']==count
 assert all(by[d]['lean_status']=='complete'for d in entry['v3_registration']['dependencies'])
 def adapt(s):
  protected={}
  for a,b in [('socialculture',tag),('SocialCulture',module),('SOCIALCULTURE',tag.upper()),('SFT-SOCIAL-CULTURE-001',row.claim_id),('1754',str(n)),('SocialCollectiveSystems','EngineeringTranslation'),('social_collective_systems','engineering_translation'),('social_collective_foundation_complete','engineering_translation_foundation_complete'),('social1705_structural','engineering1830_structural'),('SOCIAL','ENGINEERING'),('Social','Engineering')]:
   if b in [tag,module,tag.upper(),row.claim_id]:
    token="__INSERTED_ID_"+str(len(protected))+"__";protected[token]=b;s=s.replace(a,token)
   else:s=s.replace(a,b)
  for token,value in protected.items():s=s.replace(token,value)
  return s
 for name in names:
  s=adapt((w/name).read_text()).replace("['carrierWitness','relationWitness','boundaryWitness','exactFoldWitness']","['carrierWitness','boundaryWitness','relationWitness','exactFoldWitness']").replace('original.carrier original.relation','original.relation original.retained_record')
  if name.startswith('generate_socialculture1754.py'):
   a=s.index('def exactFoldWitness : Bool :=');b=s.index('theorem carrierWitnessPassed',a)
   body=' &&\n '.join('(match StructuralModel.structuralWitnesses.find? (fun row => SFT.Host.Text.equal row.1 '+json.dumps(x)+') with\n | none => false\n | some row => row.2)'for x in fw[FAMILY_ORDER.index(row.family)])
   s=s[:a]+'def exactFoldWitness : Bool :=\n '+body+'\n'+s[b:]
  (w/adapt(name)).write_text(s)
 for name in ['SocialCultureValidationProgram1754.lean','SocialCultureProgram1754.lean']:(r/adapt(name)).write_text(adapt((r/name).read_text()))
 (w/f'{tag}{n}_native').mkdir(exist_ok=True)
 (w/f'prepare_{tag}{n}_source.py').write_text(adapt((w/'prepare_socialculture1754.py').read_text()))
 for name in [f'prepare_{tag}{n}_source.py',f'build_{tag}{n}_core.py',f'build_{tag}{n}_rest.py',f'run_{tag}{n}_pipeline.py']:
  with(w/(name+'.log')).open('w')as log:subprocess.run(['python3',str(w/name)],stdout=log,stderr=subprocess.STDOUT,check=True)
 s=adapt((w/'register_socialculture1754.py').read_text()).split('# Exact author milestone:')[0].replace('==1249','=='+str(count)).replace('toward1250','toward1500').replace('pause at1250','pause at1500').replace("'next_milestone':1250","'next_milestone':1500")
 for attr in ['carrier','relation','retained_record','evidence_boundary']:s=s.replace(getattr(base,attr),getattr(row,attr))
 s=s.replace('ten original Engineering structural witnesses and originalTenWitnesses','nine original Engineering structural witnesses and originalNineWitnesses').replace('four prohibited-evidence flags','five prohibited-evidence flags')
 if i==0:s=s.replace("if m in ['StructuralModel','Source']:continue","if False:continue")
 s=s.replace("p=r/fn;s=p.read_text()","p=r/fn;s=p.read_text()\n  if fn=='ZENODO_PAPER_DRAFT.txt':\n   s=s.replace(f'Current native verification: {oldCount:,} entries complete.',f'Current native verification: {newCount:,} entries complete.');p.write_text(s);continue")
 (w/f'register_{tag}{n}.py').write_text(s);subprocess.run(['python3',str(w/f'register_{tag}{n}.py')],check=True)
 s=adapt((w/'socialculture1754_paper_section.txt').read_text());s=s[s.index('The other three operational witnesses'):]
 for attr in ['statement','carrier','relation','retained_record','evidence_boundary','falsification_condition']:s=s.replace(getattr(base,attr),getattr(row,attr))
 s=s.replace(r'C\ne R,\qquad B\ne C',r'B\ne C,\qquad R\ne K').replace('for carrier C, relation R and evidence boundary B.','for carrier C, relation R, retained record K and evidence boundary B.')
 s=s.replace('four guards against external selection, prestige, consensus-as-proof and normative judgment being relabelled observation','five guards against external survivor selection, application/performance-selected law, performance relabelled scientific proof, implementation failure relabelled scientific falsification, and simulation/demonstration relabelled observation')
 s=s.replace('The least social carrier retains identified agents, typed relation, context, record, evidence class and root provenance.',bp.induction_base).replace('Adding one lawful finite agent, relation, group, context, period or record preserves earlier identities, minority states, adverse rows and boundaries and appends its trace.',bp.induction_step).replace('social:','engineering:').replace('ten original structural witnesses','nine original structural witnesses')
 s=s.replace('1607',str(1677+i)).replace('obligations.py (CULTURE)','obligations.py ('+key+')')
 intro=f'\n{1677+i}. {row.title}\n\n{row.statement} The original carrier is {row.carrier}; its relation is {row.relation}; its retained record is {row.retained_record}; its evidence boundary is {row.evidence_boundary}. {row.falsification_condition}\n\n'+math[FAMILY_ORDER.index(row.family)]+f'\nStructuralModel.originalNineWitnesses and {module}.exactFoldWitnessPassed preserve the exact original family conjunction for {row.family}.\n\n'
 section=intro+s+f'\nThis entry is complete at {count+1:,} / 2,781. Native axiom audit, full 256 candidate programme, independent controls and complete empirical source assembly/validation match pinned V3.\n'
 with(r/'ZENODO_PAPER_DRAFT.txt').open('a')as f:f.write(section)
 with(r/'TIMELINE.txt').open('a')as f:f.write(f'\nTURN{n} '+datetime.datetime.now(datetime.timezone.utc).isoformat()+f' — Translated {row.claim_id} from exact source obligation and family mapping; reused verified StructuralModel/Source. Built native entry, complete256grammar, evidence, experiment and validation with resource guards. Source-hash-bound axiom audit, fresh native/original outputs and independent adverse controls passed. Registered{count}→{count+1} after all prerequisites complete; added mathematical section{1677+i} with source/Lean/timeline references. Continue toward1500; no publication authorized.\n')
 d=r/f'verification/TURN{n}_{tag.upper()}'
 for name in names+[f'prepare_{tag}{n}_source.py',f'register_{tag}{n}.py']:
  src=w/adapt(name)
  if src.exists():shutil.copyfile(src,d/src.name)
 (d/f'{tag}{n}_paper_section.txt').write_text(section)
 print('REGISTERED',count+1,row.claim_id,flush=True)
print('Engineering branch complete at1345; continue actual next source branch toward1500',flush=True)
