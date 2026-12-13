"""Compile only changed final-milestone modules and their affected dependents."""
import hashlib
import re
from pathlib import Path
from build import root, out, env, slot, check, sha, read

stage=root/'milestone1500/translation-lib'
env['LEAN_PATH']=str(stage)
def module(name):
    src=root/(name.replace('.','/')+'.lean')
    obj=stage/(name.replace('.','/')+'.olean')
    tag=name.rsplit('.',1)[-1]
    receipt=out/(tag+'.json')
    imports={dep:sha(stage/(dep.replace('.','/')+'.olean'))
             for dep in re.findall(r'(?m)^import (SFT\.\S+)',src.read_text())}
    if receipt.exists():
        rec=read(receipt)
        if rec['exit']==0 and rec['spec']['source']==sha(src) and rec['spec']['imports']==imports:
            if not obj.exists():obj.symlink_to(Path(next(iter(rec['outputs']))))
            return
        if rec['exit']==0:
            archive=out/(tag+'.json.'+sha(receipt))
            if not archive.exists():archive.write_bytes(receipt.read_bytes())
    assert not obj.is_symlink(),obj
    check(tag,src,imports,['-o',obj,src],[obj])
