"""Typeset the complete registered predicate directly from its source expression."""
import ast

def word(s):
 return r'\text{'+s.replace('\\',r'\textbackslash{}').replace('_',r'\_').replace('{',r'\{').replace('}',r'\}')+'}'

def render(x):
 e=render
 if isinstance(x,ast.Name):return x.id if len(x.id)==1 else word(x.id)
 if isinstance(x,ast.Constant):return str(x.value) if type(x.value) is int else word(str(x.value))
 if isinstance(x,(ast.Tuple,ast.List,ast.Set)):
  a,b=(r'\{',r'\}') if isinstance(x,ast.Set) else ('[',']') if isinstance(x,ast.List) else ('(',')')
  return a+',\,'.join(e(y) for y in x.elts)+(',' if isinstance(x,ast.Tuple) and len(x.elts)==1 else '')+b
 if isinstance(x,ast.Dict):return r'\{'+',\,'.join(e(k)+r'\mapsto '+e(v) for k,v in zip(x.keys,x.values))+r'\}'
 if isinstance(x,ast.Subscript):return e(x.value)+'_{'+e(x.slice)+'}'
 if isinstance(x,ast.Slice):return ':'.join(e(y) if y else '' for y in ([x.lower,x.upper,x.step] if x.step else [x.lower,x.upper]))
 if isinstance(x,ast.Starred):return r'\mathop{*}'+e(x.value)
 if isinstance(x,ast.Attribute):return e(x.value)+'.'+word(x.attr)
 if isinstance(x,ast.Call):
  f=ast.unparse(x.func);args=[e(y) for y in x.args]+[word(k.arg)+'='+e(k.value) for k in x.keywords]
  if f=='Fraction':return r'\frac{'+args[0]+'}{'+args[1]+'}'
  if f=='len':return r'\left|'+args[0]+r'\right|'
  return e(x.func)+r'\left('+',\,'.join(args)+r'\right)'
 if isinstance(x,ast.IfExp):return r'\begin{cases}'+e(x.body)+' & '+e(x.test)+r'\\ '+e(x.orelse)+r' & \text{otherwise}\end{cases}'
 if isinstance(x,ast.UnaryOp):return {ast.Not:r'\neg ',ast.USub:'-'}[type(x.op)]+'('+e(x.operand)+')'
 if isinstance(x,ast.BinOp):return '('+e(x.left)+{ast.Mod:r'\bmod ',ast.Add:'+',ast.Sub:'-',ast.Mult:r'\cdot ',ast.Div:'/',ast.FloorDiv:r'\mathbin{//}',ast.Pow:'^'}[type(x.op)]+'{'+e(x.right)+'})'
 if isinstance(x,ast.BoolOp):return '('+({ast.And:r'\land ',ast.Or:r'\lor '}[type(x.op)]).join(e(y) for y in x.values)+')'
 if isinstance(x,ast.Compare):return e(x.left)+''.join({ast.Eq:'=',ast.NotEq:r'\ne ',ast.Gt:'>',ast.Lt:'<',ast.LtE:r'\le ',ast.GtE:r'\ge ',ast.In:r'\in ',ast.NotIn:r'\notin ',ast.Is:r'\mathrel{\mathrm{is}}',ast.IsNot:r'\mathrel{\mathrm{is\ not}}'}[type(op)]+e(y) for op,y in zip(x.ops,x.comparators))
 if isinstance(x,(ast.GeneratorExp,ast.ListComp,ast.SetComp,ast.DictComp)):
  term=e(x.key)+r'\mapsto '+e(x.value) if isinstance(x,ast.DictComp) else e(x.elt)
  gen=',\,'.join(e(g.target)+r'\in '+e(g.iter)+''.join(',\,'+e(cond) for cond in g.ifs) for g in x.generators)
  return (r'\{'+term+r'\mid '+gen+r'\}') if isinstance(x,(ast.SetComp,ast.DictComp)) else r'\left('+term+r'\right)_{'+gen+'}'
 if isinstance(x,ast.Lambda):return '('+','.join(word(a.arg) for a in x.args.args)+r'\mapsto '+e(x.body)+')'
 if isinstance(x,ast.JoinedStr):return r'\mathop{\mathrm{concat}}('+','.join(e(y) for y in x.values)+')'
 if isinstance(x,ast.FormattedValue):return r'\mathrm{str}('+e(x.value)+')'
 raise TypeError(ast.dump(x))
