"""Extract syntax metadata only. Never import or execute the input."""
import ast,sys,pathlib
tree=ast.parse(pathlib.Path(sys.argv[1]).read_text())
def name(n):
 return n.id if isinstance(n,ast.Name) else n.attr if isinstance(n,ast.Attribute) else ''
for n in ast.walk(tree):
 if isinstance(n,ast.Constant) and not isinstance(n.value,bool) and n.value==0: print('zero')
 if isinstance(n,ast.BinOp) and isinstance(n.op,ast.Sub):print('subtract')
 if isinstance(n,ast.UnaryOp) and isinstance(n.op,ast.USub):print('negate')
 if isinstance(n,ast.Call):print('call',name(n.func))
 if isinstance(n,ast.Import):
  for a in n.names:print('module',a.name.split('.')[0])
 if isinstance(n,ast.ImportFrom) and n.module:print('module',n.module.split('.')[0])
 if isinstance(n,ast.Attribute):print('attribute',n.attr)
 if isinstance(n,(ast.Assign,ast.AnnAssign)):
  for t in n.targets if isinstance(n,ast.Assign) else [n.target]:print('assign',name(t))
