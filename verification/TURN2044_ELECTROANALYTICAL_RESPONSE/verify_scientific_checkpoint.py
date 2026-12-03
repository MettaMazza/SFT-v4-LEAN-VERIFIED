"""Verify all frozen checkpoint paths against the actual public commit tree."""
from pathlib import Path
import json
import sys
import urllib.request

w = Path(__file__).resolve().parent
commit_sha = sys.argv[1]
manifest_name = sys.argv[2]
receipt_name = sys.argv[3]
api = 'https://api.github.com/repos/MettaMazza/SFT-v4-LEAN-VERIFIED'
def get(path):
    with urllib.request.urlopen(api + path, timeout=60) as response:
        return json.load(response)
commit = get('/git/commits/' + commit_sha)
assert commit['sha'] == commit_sha
tree = get('/git/trees/' + commit['tree']['sha'] + '?recursive=1')
manifest = json.loads((w / manifest_name).read_text())
actual = {x['path']: x['sha'] for x in tree['tree'] if x['type'] == 'blob'}
if tree['truncated']:
    # GitHub limits recursive listings; exact nonrecursive subtrees remain complete.
    cache = {}
    def subtree(sha):
        if sha not in cache:
            value = get('/git/trees/' + sha)
            assert not value.get('truncated', False), sha
            cache[sha] = value
        return {row['path']: row for row in cache[sha]['tree']}
    for entry in manifest:
        parts = entry['path'].split('/')
        sha = commit['tree']['sha']
        for component in parts[:-1]:
            row = subtree(sha)[component]
            assert row['type'] == 'tree', entry['path']
            sha = row['sha']
        row = subtree(sha)[parts[-1]]
        assert row['type'] == 'blob', entry['path']
        actual[entry['path']] = row['sha']
    tree = dict(verification_mode='exact nonrecursive subtrees', root=commit['tree']['sha'], subtrees=cache)
for entry in manifest:
    assert actual.get(entry['path']) == entry['sha'], entry['path']
assert get('/git/ref/heads/main')['object']['sha'] == commit_sha
receipt = dict(status='PASS', commit=commit_sha, tree=commit['tree']['sha'],
               paths=len(manifest), completed_entries=json.loads(Path(next(x['file'] for x in manifest if x['path']=='COVERAGE.json')).read_text())['summary']['fully_reconstructed_claims'] if any(x['path']=='COVERAGE.json' for x in manifest) else None,
               method='Every frozen file Git blob SHA matches the public commit tree (complete listing or exact subtrees); main head confirmed')
(w / receipt_name).write_text(json.dumps(receipt, indent=2) + '\n')
(w / (receipt_name + '.tree.json')).write_text(json.dumps(tree) + '\n')
print(json.dumps(receipt))
