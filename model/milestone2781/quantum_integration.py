"""Compile the final quantum review entry point once its own imports are available."""
from compile_new import root, stage, sha, check
import re
src=root/'milestone2781/review/QuantumRun.lean'
imports=re.findall(r'(?m)^import (SFT\.\S+)',src.read_text())
assert len(set(m for m in imports if m.endswith(('Native','NativeBound'))))==254
refs={m:sha(stage/(m.replace('.','/')+'.olean')) for m in imports}
check('FinalQuantumReview',src,refs,[src])
