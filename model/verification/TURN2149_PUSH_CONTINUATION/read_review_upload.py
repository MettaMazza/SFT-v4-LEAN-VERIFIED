"""Bounded transport reads from the frozen checkpoint, never the live worktree."""
from pathlib import Path
import base64
import json
import sys

w = Path(__file__).resolve().parent
manifest = json.loads((w / sys.argv.pop(1)).read_text())
mode = sys.argv[1]
if mode == 'manifest':
    print(json.dumps(manifest))
elif mode == 'text':
    entries = []
    for index in map(int, sys.argv[2:]):
        item = manifest[index]
        entries.append(dict(path=item['path'], mode='100644', type='blob',
                            content=Path(item['file']).read_text()))
    print(json.dumps(entries, ensure_ascii=False))
elif mode == 'slice':
    item = manifest[int(sys.argv[2])]
    offset = int(sys.argv[3])
    print(json.dumps(Path(item['file']).read_text()[offset:offset + 120000], ensure_ascii=False))
elif mode == 'base64':
    item = manifest[int(sys.argv[2])]
    with open(item['file'], 'rb') as f:
        f.seek(int(sys.argv[3]))
        print(base64.b64encode(f.read(int(sys.argv[4]) if len(sys.argv) > 4 else 240000)).decode())
else:
    raise ValueError(mode)
