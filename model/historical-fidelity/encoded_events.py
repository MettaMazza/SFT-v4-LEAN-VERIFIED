"""Serialize the generated syntax for independent Lean evaluation."""
import ast,pathlib,sys
def expr(e):
 if isinstance(e,ast.Constant) and type(e.value) is int and e.value>0: print('number',e.value)
 elif isinstance(e,ast.Name):print('load',e.id)
 elif isinstance(e,ast.BinOp) and isinstance(e.op,(ast.Add,ast.Mult)):
  expr(e.left);expr(e.right);print('add' if isinstance(e.op,ast.Add) else 'mul')
 elif isinstance(e,ast.Call) and isinstance(e.func,ast.Name) and not e.keywords:
  for arg in e.args:expr(arg)
  print('call',e.func.id,len(e.args))
 else:raise ValueError(ast.dump(e))
for fn in ast.parse(pathlib.Path(sys.argv[1]).read_text()).body:
 if not isinstance(fn,ast.FunctionDef) or fn.decorator_list or fn.args.args:raise ValueError('unexpected function')
 print('begin')
 for stmt in fn.body:
  if isinstance(stmt,ast.ImportFrom):continue
  if isinstance(stmt,ast.Assign) and len(stmt.targets)==1 and isinstance(stmt.targets[0],ast.Name):
   expr(stmt.value);print('save',stmt.targets[0].id)
  elif isinstance(stmt,ast.Expr):expr(stmt.value)
  elif isinstance(stmt,ast.Return):expr(stmt.value);print('return')
  else:raise ValueError(ast.dump(stmt))
