from compile_new import module
from pathlib import Path
import subprocess,sys
name,short=sys.argv[1:];stem='SFT.MathematicsTranslation.'
for suffix in ['Observations','Reconstruction','Common','External','Independent','Execution']:module(stem+name+suffix)
subprocess.run([sys.executable,str(Path('milestone2250')/(short+'_record.py'))],check=True)
