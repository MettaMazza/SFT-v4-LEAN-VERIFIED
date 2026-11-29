from pathlib import Path
import json,subprocess,datetime
w=Path('work');r=w/'turn1064_recovery'
def adapt(s):
 for a,b in [('socialculture','socialsymbol'),('SocialCulture','SocialSymbol'),('SOCIALCULTURE','SOCIALSYMBOL'),('SFT-SOCIAL-CULTURE-001','SFT-SOCIAL-SYMBOL-001'),('1754','1800')]:s=s.replace(a,b)
 return s
names=['prepare_socialculture1754_original.py','generate_socialculture1754.py','generate_socialculture1754_empirical.py','prepare_socialculture1754_empirical.py','build_socialculture1754_core.py','build_socialculture1754_rest.py','build_socialculture1754_native.py','build_socialculture_programme1754_native.py','check_socialculture_programme1754_native.py','run_socialculture1754_checks.py','run_socialculture1754_pipeline.py','register_socialculture1754.py']
for n in names:
 s=adapt((w/n).read_text())
 if n.startswith('register_'):
  s=s.split('# Exact author milestone:')[0].replace("==1249","==1250").replace('toward1250','toward1500').replace('pause at1250','pause at1500').replace("'next_milestone':1250","'next_milestone':1500")
 (w/adapt(n)).write_text(s)
for n in ['SocialCultureValidationProgram1754.lean','SocialCultureProgram1754.lean']:(r/adapt(n)).write_text(adapt((r/n).read_text()))
(w/'socialsymbol1800_native').mkdir(exist_ok=True)
s=adapt((w/'prepare_socialculture1754.py').read_text());(w/'prepare_socialsymbol1800_source.py').write_text(s)
p=r/'CONTINUATION_STATE.json';state=json.loads(p.read_text());state['goal_state']='active';state['phase']='scientific_dependency_order_to_1500';state['authorized_action']='Author explicitly resumed toward1500. Complete Social Symbol from pinned V3 with existing structural/source proofs, exact native entry and applicable checks; register before dependants. Update mathematical manuscript, timeline, counts and GitHub; prepare full review package and pause at1500.';state['scientific_cursor']['action']=state['authorized_action'];state['scientific_cursor']['next_milestone']=1500;p.write_text(json.dumps(state,indent=2)+'\n')
with(r/'TIMELINE.txt').open('a')as f:f.write('\nTURN1800 resumption '+datetime.datetime.now(datetime.timezone.utc).isoformat()+' — Author resumed toward1500. Read canonical guidance, goal attachment and deterministic continuation state; ran current_step identity scanner without inferring proof failure from its historical snapshot. No live scientific processes observed. Original Symbol obligation and family_witness/build inspected: same three_member_partition family as Culture, with its exact symbol carrier, relation, retained record and empirical boundary. Reused existing verified StructuralModel and Source and adapted existing source-bound entry tools, preserving24-job/8GiB-per-process/40GiB aggregate/25percent-free-memory guards. Scientific registration remains at1250 until checks pass.\n')
subprocess.run(['python3',str(w/'prepare_socialsymbol1800_source.py')],check=True)
for n in ['build_socialsymbol1800_core.py','build_socialsymbol1800_rest.py','run_socialsymbol1800_pipeline.py']:
 with(w/(n+'.log')).open('w')as f:subprocess.run(['python3',str(w/n)],stdout=f,stderr=subprocess.STDOUT,check=True)
print('Symbol native checks finished; ready for registration',flush=True)
