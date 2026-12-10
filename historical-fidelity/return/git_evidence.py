"""Authenticate archived source paths against the pinned Git commit."""
import hashlib


def object_id(kind, data):
    header = f'{kind} {len(data)}\0'.encode()
    return hashlib.sha1(header + data).hexdigest()


def entries(tree):
    offset = 0
    result = {}
    while offset < len(tree):
        end = tree.index(b'\0', offset)
        mode, name = tree[offset:end].split(b' ', 1)
        oid = tree[end + 1:end + 21]
        if len(oid) != 20 or name in result:
            raise ValueError('Invalid Git tree entry')
        result[name] = (mode, oid.hex())
        offset = end + 21
    return result


def verify_paths(commit, paths, archive, fetch=None):
    """During export, retain only the commit and trees needed for these paths."""
    def verified_object(kind, oid):
        key = 'git/' + oid
        data = fetch(oid, kind) if fetch else archive.read(key)
        if object_id(kind, data) != oid:
            raise ValueError(f'Invalid {kind} object {oid}')
        if fetch:
            archive.writestr(key, data)
        return data

    first = verified_object('commit', commit).split(b'\n', 1)[0]
    if not first.startswith(b'tree '):
        raise ValueError('Missing commit tree')
    root = first[5:].decode('ascii')
    trees = {}
    for path in sorted(paths):
        oid = root
        parts = path.encode().split(b'/')
        for index, name in enumerate(parts):
            if oid not in trees:
                trees[oid] = entries(verified_object('tree', oid))
            mode, oid = trees[oid][name]
            if index < len(parts) - 1 and mode != b'40000':
                raise ValueError(f'Invalid directory in {path}')
        if mode not in (b'100644', b'100755') or object_id('blob', archive.read(path)) != oid:
            raise ValueError(f'Source differs from pinned Git object: {path}')
    return len(trees)
