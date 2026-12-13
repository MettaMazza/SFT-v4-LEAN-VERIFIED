from pathlib import Path
import json,hashlib,time,subprocess,sys
w=Path('work');src=w/'turn1064_recovery/SFT/Chemistry/PolymerMaterialsHandoffAnalysis.lean';receipt=w/'PolymerMaterialsHandoffAnalysis2087_audit.json'
while not receipt.exists():time.sleep(5)
a=json.load(open(receipt));assert a['status']=='PASS'and a['axiom_dependencies']==[]and a['sha256']==hashlib.sha256(src.read_bytes()).hexdigest()
subprocess.run([sys.executable,'work/build_polymer2087_analysis_native.py'],check=True)
