"""Read-only SFTOE v1.0 release check. Exit 0 only for a complete, matched replay."""
import os, sys, json, hashlib, gzip
from pathlib import Path
if not __debug__:
    raise SystemExit("Run without Python optimisation")
root = Path(__file__).resolve().parents[2]
normal = root / 'release-validation/2781'
build = Path('/Volumes/SFTReleaseBuild/native-fresh-20261213')
run = build / 'logs/normal.31IYfCZ1'
strict = Path('/private/tmp/sft-external-1349/strict')
os.environ['B'] = str(Path.home()/'.elan/toolchains/leanprover--lean4---v4.35.0/bin')
os.environ['LEAN_NUM_THREADS'] = '1'
os.chdir(strict)
sys.path.insert(0, str(strict))
import repaired_status as audit
assert (normal/'normal-build.exit').read_text().strip() == '0'
with gzip.open(normal/'normal-build.log.gz','rt') as f:
    assert f.read().splitlines()[-1] == 'Build completed successfully (20282 jobs).'
ledger = (normal/'normal-modules.tsv').read_text().splitlines()[1:]
counts = {}
for row in ledger:
    name,count,axioms = row.split('\t')
    assert name not in counts and axioms == '[]', name
    counts[name] = int(count)
assert len(counts) == 20281 and sum(counts.values()) == 827399
inputs = {}
matched = {}
for row in (run/'targeted.tZboNUn7/clean20281.matched').read_text().splitlines():
    name,filename,count = row.split()
    assert name not in matched and int(count) == counts[name], name
    if filename not in inputs:
        inputs[filename] = {p:h for h,p in (line.split(None,1) for line in Path(filename).read_text().splitlines())}
    path = '.lake/build/lib/lean/' + name.replace('.', '/') + '.olean'
    matched[name] = (int(count), inputs[filename][path])
assert matched == audit.expected and matched.keys() == counts.keys()
print("Standard build, declaration counts and registered module hashes match.",flush=True)
records = audit.audit(False)
assert set(records) <= set(matched)
if len(records) < 20281:
    print(f"Publication on hold. {20281-len(records)} modules remain.")
    sys.exit(2)
for name,(count,digest) in matched.items():
    assert records[name][2:] == [count,digest], name
    p = build/'.lake/build/lib/lean'/(name.replace('.', '/')+'.olean')
    assert hashlib.sha256(p.read_bytes()).hexdigest() == digest, p
print("PASS. Full coverage and compiled module hashes confirmed.")
