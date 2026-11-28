from pathlib import Path
import subprocess,concurrent.futures,time
w=Path('work');r=w/'turn1064_recovery';rows=[('starformation',1651,'StellarFormation'),('stellarstructure',1652,'StellarStructure'),('stellarenergy',1653,'StellarEnergy'),('stellarevolution',1654,'StellarEvolution'),('stellarpopulation',1655,'StellarPopulation'),('stellarendpoint',1656,'StellarEndpoint')]
def run_script(name):
 with(w/(name+'.log')).open('w')as f:subprocess.run(['python3',str(w/(name+'.py'))],stdout=f,stderr=subprocess.STDOUT,check=True)
def run(row):
 tag,n,module=row
 while not(r/'SFT/AstronomyCosmology'/f'{module}Validation.lean').exists():time.sleep(5)
 run_script(f'build_{tag}{n}_core');run_script(f'build_{tag}{n}_rest')
 while not(w/f'{tag}{n}_source_identity.json').exists():time.sleep(5)
 run_script(f'run_{tag}{n}_pipeline');print('VERIFIED',tag,flush=True)
with concurrent.futures.ThreadPoolExecutor(max_workers=6)as pool:
 for f in [pool.submit(run,row)for row in rows]:f.result()
