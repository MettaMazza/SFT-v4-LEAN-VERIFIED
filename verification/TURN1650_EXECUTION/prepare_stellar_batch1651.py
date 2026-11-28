from pathlib import Path
import json,subprocess,concurrent.futures
w=Path('work');r=w/'turn1064_recovery'
rows=[('STAR-FORMATION','StellarFormation','starformation',1651),('STELLAR-STRUCTURE','StellarStructure','stellarstructure',1652),('STELLAR-ENERGY','StellarEnergy','stellarenergy',1653),('STELLAR-EVOLUTION','StellarEvolution','stellarevolution',1654),('STELLAR-POPULATION','StellarPopulation','stellarpopulation',1655),('STELLAR-ENDPOINT','StellarEndpoint','stellarendpoint',1656)]
for key,module,tag,n in rows:
 def adapt(s):
  for a,b in [('astroperiod',tag),('PeriodicityTransient',module),('ASTROPERIOD',tag.upper()),('SFT-ASTRO-PERIOD-TRANSIENT-001','SFT-ASTRO-'+key+'-001'),('1650',str(n))]:s=s.replace(a,b)
  return s
 names=['prepare_astroperiod1650_original.py','generate_astroperiod1650.py','generate_astroperiod1650_empirical.py','prepare_astroperiod1650_empirical.py','build_astroperiod1650_core.py','build_astroperiod1650_rest.py','build_astroperiod1650_native.py','build_astroperiod_programme1650_native.py','check_astroperiod_programme1650_native.py','run_astroperiod1650_checks.py','run_astroperiod1650_pipeline.py']
 for name in names:
  s=adapt((w/name).read_text()).replace('period_two_recurs','positive_ordered_history')
  (w/adapt(name)).write_text(s)
 for name in ['PeriodicityTransientValidationProgram1650.lean','PeriodicityTransientProgram1650.lean']:(r/adapt(name)).write_text(adapt((r/name).read_text()))
 (w/(tag+str(n)+'_native')).mkdir(exist_ok=True)
 # Stage from actual source; registration remains strictly dependency ordered.
 s=adapt((w/'prepare_astroperiod1650.py').read_text());start=s.index("# Reuse prior preparation");end=s.index("s=json.loads((r/'CONTINUATION_STATE.json')",start)
 prep="from pathlib import Path\nimport json,subprocess\nw=Path('work');r=w/'turn1064_recovery'\nc=json.loads((r/'COVERAGE.json').read_text());by={x['claim_id']:x for x in c['claims']};cid='SFT-ASTRO-"+key+"-001'\n"+s[start:end]
 # This extracted assembly must adapt original variability preparation to this entry.
 prep=prep.replace("s=adapt((w/'prepare_astrovariability1594.py').read_text())", "s="+repr(adapt((w/'prepare_astroperiod1650.py').read_text()[0:0])) ) if False else prep
 # Keep template adapter explicit, without executing parent setup recursively.
 replacements=[('astrovariability',tag),('AstronomicalVariability',module),('ASTROVARIABILITY',tag.upper()),('SFT-ASTRO-VARIABILITY-001','SFT-ASTRO-'+key+'-001'),('1594',str(n))]
 prep=prep.replace('# Reuse prior preparation', 'def adapt(s):\n for a,b in '+repr(replacements)+':s=s.replace(a,b)\n return s\n# Reuse prior preparation')
 (w/('prepare_'+tag+str(n)+'.py')).write_text(prep)
print('Prepared six source-specific staging scripts',flush=True)
def run(row):
 key,module,tag,n=row
 with(w/(tag+str(n)+'_prepare.log')).open('w')as f:
  subprocess.run(['python3',str(w/('prepare_'+tag+str(n)+'.py'))],stdout=f,stderr=subprocess.STDOUT,check=True)
 print('SOURCE READY',key,flush=True)
with concurrent.futures.ThreadPoolExecutor(max_workers=2)as pool:
 for f in [pool.submit(run,row)for row in rows]:f.result()
