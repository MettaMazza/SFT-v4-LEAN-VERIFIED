"""Compile new special-entry modules after their Lean imports, reusing receipts."""
from pathlib import Path
import re
import sys
from compile_new import module, stage, root

def run(names):
    attempted = {}
    def visit(name):
        if name in attempted:
            return attempted[name]
        src = root / (name.replace('.', '/') + '.lean')
        for dep in re.findall(r'(?m)^import (SFT\.[\w.]+)', src.read_text()):
            if not (stage / (dep.replace('.', '/') + '.olean')).exists() and not visit(dep):
                attempted[name] = False
                return False
        try:
            module(name)
            attempted[name] = True
        except RuntimeError as error:
            print(error, flush=True)
            attempted[name] = False
        return attempted[name]
    for n in names:
        visit('SFT.MathematicsTranslation.' + n)
    return all(attempted.values())

if __name__ == '__main__':
    sys.exit(0 if run(sys.argv[1:]) else 1)
