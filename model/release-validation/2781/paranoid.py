"""Replay fresh model exports with Lake's full --paranoid checker suite on macOS."""
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import signal
import subprocess
import tempfile
import time

run = Path(__file__).resolve().parent
cache = Path.home() / 'Library/Caches/sft-final-validation-2781'
lean = Path(subprocess.check_output(['elan', 'which', 'lean'], text=True).strip())
env = dict(os.environ, LEAN_PATH=str(cache/'lib'), LEAN_NUM_THREADS='1', RAYON_NUM_THREADS='1')
proof_limit = 32 * 2**30

def digest(path):
    h = hashlib.sha256()
    with path.open('rb') as f:
        for block in iter(lambda: f.read(2**20), b''):
            h.update(block)
    return h.hexdigest()

def guarded(command, output, error):
    def pressure():
        reading = subprocess.check_output(['/usr/bin/memory_pressure', '-Q'], text=True)
        return int(re.search(r'System-wide memory free percentage:\s*(\d+)%', reading)[1])
    while pressure() < 25:
        time.sleep(5)
    with output.open('wb') as stdout, error.open('wb') as stderr:
        proc = subprocess.Popen(command, env=env, stdout=stdout, stderr=stderr, start_new_session=True)
        try:
            while proc.poll() is None:
                rows = subprocess.check_output(['ps','-axo','pgid=,rss=,comm='],text=True)
                own = []
                all_compilers = 0
                for row in rows.splitlines():
                    group, rss, cmd = row.split(None,2)
                    size = int(rss) * 1024
                    if int(group) == proc.pid:
                        own.append(size)
                    elif Path(cmd).name in {'lean','leanchecker','leanexport','leanchecker-paranoid','lake','lean4lean','nanoda_bin','con-leche','con-ron'}:
                        all_compilers += size
                if (max(own, default=0)>proof_limit or sum(own)+all_compilers>192*2**30
                    or pressure()<25 or shutil.disk_usage(cache).free<15*2**30):
                    raise RuntimeError('Guard stopped this release job')
                time.sleep(.5)
            return proc.returncode
        finally:
            if proc.poll() is None:
                os.killpg(proc.pid,signal.SIGTERM)
                proc.wait()

def check():
    receipt = json.loads((run/'normal-summary.json').read_bytes())
    inventory = json.loads((run/'module-inventory.json').read_bytes())
    assert receipt['passed'] == len(inventory) == receipt['total']
    # Entrypoint programs commonly define their own main. Export each root independently.
    imported = {dep for item in inventory.values() for dep in item['imports']}
    roots = sorted(set(inventory)-imported)
    closure = set()
    todo = list(roots)
    while todo:
        mod = todo.pop()
        if mod not in closure:
            closure.add(mod)
            todo.extend(inventory[mod]['imports'])
    assert closure == set(inventory)
    dest = run/'paranoid-exports'
    dest.mkdir(exist_ok=True)
    for mod in roots:
        target = dest/(mod+'.json')
        if target.exists() and json.loads(target.read_bytes())['exit']==0:
            continue
        with tempfile.TemporaryDirectory(dir=cache) as tmp:
            tmp = Path(tmp).resolve()
            env['TMPDIR'] = str(tmp)
            export = tmp/'model.ndjson'
            profile = '(version 1)(allow default)(deny network*)(deny file-write*)(allow file-write* (subpath '+json.dumps(str(tmp))+') (literal "/dev/null"))'
            sandbox = ['/usr/bin/sandbox-exec','-p',profile]
            code = guarded(sandbox+[lean.parent/'leanexport',mod],export,dest/(mod+'.export.log'))
            if code:
                raise RuntimeError('export failed for '+mod)
            assert export.stat().st_size>512, mod
            args = ['check','--paranoid','--inadvisably-no-sandbox','--from-export',str(export)]
            code = guarded(sandbox+[lean.parent/'lake',*args],dest/(mod+'.out'),dest/(mod+'.err'))
            target.write_text(json.dumps(dict(module=mod,export_sha256=digest(export),exit=code,
                toolchain=lean.parent.parent.name,flags=args[:-1],macos_sandbox=profile),indent=2)+'\n')
            if code:
                raise RuntimeError('checker rejected or could not process '+mod)
    (run/'paranoid-summary.json').write_text(json.dumps(dict(roots=len(roots),covered=len(closure),exit=0))+'\n')
if __name__=='__main__':
    check()
