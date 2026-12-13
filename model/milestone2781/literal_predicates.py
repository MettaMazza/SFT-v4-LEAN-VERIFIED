"""Lower finite, literal Python expressions without evaluating or folding their operations."""
import ast,json
class Unsupported(Exception):pass
def term(x):
 def vec(xs):return '['+','.join('(← '+term(y)+')' for y in xs)+']'
 def ret(expr):return '(do return '+expr+')'
 if isinstance(x,ast.Constant):
  v=x.value
  if isinstance(v,bool):return ret('Value.flag '+str(v).lower())
  if isinstance(v,int):return ret('Value.integer ('+str(v)+')')
  if isinstance(v,str):return ret('Value.string '+json.dumps(v))
 if isinstance(x,ast.UnaryOp) and isinstance(x.op,ast.USub):
  return '(do match (← '+term(x.operand)+') with | Value.integer n => some (Value.integer (-n)) | _ => none)'
 if isinstance(x,(ast.Tuple,ast.List)):return ret('Value.tuple '+vec(x.elts))
 if isinstance(x,ast.Set):return ret('setOf '+vec(x.elts))
 if isinstance(x,ast.Dict):
  pairs=[ast.Tuple(elts=[k,v]) for k,v in zip(x.keys,x.values)]
  return ret('Value.mapping '+vec(pairs))
 if isinstance(x,ast.Subscript) and not isinstance(x.slice,ast.Slice):return '(do atKey (← '+term(x.value)+') (← '+term(x.slice)+'))'
 if isinstance(x,ast.Call) and isinstance(x.func,ast.Name) and len(x.args)==1 and not x.keywords:
  v=term(x.args[0]); n=x.func.id
  if n=='len':return '(do length (← '+v+'))'
  if n in ['set','tuple','dict']:
   return '(do let xs ← sequence (← '+v+'); return '+{'tuple':'Value.tuple','set':'setOf','dict':'Value.mapping'}[n]+' xs)'
 if isinstance(x,ast.Compare) and len(x.ops)==1:
  v=term(x.left);w=term(x.comparators[0]);op=x.ops[0]
  pre='(do let a ← '+v+'; let b ← '+w+'; '
  if isinstance(op,(ast.Eq,ast.Is)):return pre+'return Value.flag (same a b))'
  if isinstance(op,ast.NotEq):return pre+'return Value.flag (!(same a b)))'
  if isinstance(op,ast.In):return pre+'return Value.flag ((← sequence b).contains a))'
  if type(op) in (ast.Lt,ast.Gt,ast.LtE,ast.GtE):
   return pre+'match a,b with | Value.integer x, Value.integer y => some (Value.flag (decide (x '+{ast.Lt:'<',ast.Gt:'>',ast.LtE:'≤',ast.GtE:'≥'}[type(op)]+' y))) | _,_ => none)'
 if isinstance(x,ast.BoolOp):
  xs=[term(e) for e in x.values];s=xs.pop()
  for sub in reversed(xs):
   a,b=(s,'some v') if isinstance(x.op,ast.And) else ('some v',s)
   s='(do let v ← '+sub+'; if truth v then '+a+' else '+b+')'
  return s
 raise Unsupported(ast.unparse(x))
def boolean(x):
 return '(('+term(x)+' : Option Value).any truth)'
