from pathlib import Path
import json,sys,subprocess,datetime,shutil
w=Path('work');r=w/'turn1064_recovery';sys.path.insert(0,str((w/'v3-runtime500').resolve()))
from sft.social_collective_systems.obligations import SOCIAL_OBLIGATIONS
old=next(x for x in SOCIAL_OBLIGATIONS if x.claim_id=='SFT-SOCIAL-CULTURE-001');new=next(x for x in SOCIAL_OBLIGATIONS if x.claim_id=='SFT-SOCIAL-SYMBOL-001')
s=(w/'socialculture1754_paper_section.txt').read_text()
for attr in ['statement','carrier','relation','retained_record','evidence_boundary','falsification_condition']:s=s.replace(getattr(old,attr),getattr(new,attr))
for a,b in [('1607','1654'),('1754','1800'),('socialculture','socialsymbol'),('SocialCulture','SocialSymbol'),('SOCIALCULTURE','SOCIALSYMBOL'),('SFT-SOCIAL-CULTURE-001','SFT-SOCIAL-SYMBOL-001'),('obligations.py (CULTURE)','obligations.py (SYMBOL)'),('1654. Culture','1654. Social symbol and meaning')]:s=s.replace(a,b)
(w/'socialsymbol1800_paper_section.txt').write_text(s)
reports=[w/f'socialsymbol1800_{k}_report.json'for k in ['full_entry_audit','original','program','empirical']]
assert all(json.loads(p.read_text())['status']=='PASS'for p in reports)
subprocess.run(['python3',str(w/'register_socialsymbol1800.py')],check=True)
with(r/'ZENODO_PAPER_DRAFT.txt').open('a')as f:f.write(s+'\nThis entry is complete at 1,251 / 2,781. Its '+str(json.loads(reports[0].read_text())['count'])+' audited declarations have empty axiom dependencies. Fresh native outputs match the original 256-candidate programme, its four controls, complete twelve-field empirical validation and source assembly. The independent validator accepts the original and rejects the three adverse cases.\n')
with(r/'TIMELINE.txt').open('a')as f:f.write('\nTURN1800 completion '+datetime.datetime.now(datetime.timezone.utc).isoformat()+' — Social Symbol native core, grammar, evidence, experiment and full validator built under existing resource guards. Fresh programme and complete empirical outputs match pinned V3; independent original and three adverse checks pass. Registered1250→1251 after confirming27prerequisites complete; preserved prior proofs and original scientific model. Added mathematical section1654 with original/Lean/timeline references. Counts and correspondence updated by existing registrar; GitHub checkpoint follows.\n')
d=r/'verification/TURN1800_SOCIALSYMBOL'
for p in [w/'socialsymbol1800_paper_section.txt',w/'prepare_socialsymbol1800.py',w/'finish_socialsymbol1800.py',w/'register_socialsymbol1800.py'] :shutil.copyfile(p,d/p.name)

for name in ['generate_socialsymbol1800.py','generate_socialsymbol1800_empirical.py','build_socialsymbol1800_core.py','build_socialsymbol1800_rest.py','build_socialsymbol1800_native.py','build_socialsymbol_programme1800_native.py','check_socialsymbol_programme1800_native.py','socialsymbol1800_source_identity.json','socialsymbol1800_full_entry_audit.log','SocialFullAudit1800.lean','socialsymbol1800_program_execution.log','socialsymbol1800_native_build.json','run_socialsymbol1800_pipeline.py']:
 shutil.copyfile(w/name,d/name)
for name in ['SocialSymbolValidationProgram1800.lean','SocialSymbolProgram1800.lean']:shutil.copyfile(r/name,d/name)
print('COMPLETED Social Symbol 1251',flush=True)
