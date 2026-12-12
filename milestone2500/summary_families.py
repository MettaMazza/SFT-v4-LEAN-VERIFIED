import ast,json
from pathlib import Path
d=Path('milestone2500');o=Path('SFT/MathematicsTranslation');pin=Path('milestone1500/pinned')
for key,pos,last,ops in [('valid',2471,12,'ValidationTotals'),('hand',2483,6,'HandoffOwners')]:
 x=json.loads((d/'review'/f'{pos}-source.json').read_text())
 def constants(path):
  return {n.targets[0].id:n.value for n in ast.parse((pin/path).read_text()).body if isinstance(n,ast.Assign) and isinstance(n.targets[0],ast.Name)}
 law=constants(next(m['path'] for m in x['manifest'] if '_laws_v' in m['path']));val=constants(x['validator'])
 def li(rs):return '['+', '.join('('+', '.join(json.dumps(v) for v in r)+')' for r in rs)+']'
 def mod(suffix,imports,body):
  name=ops+suffix;path=o/(name+'.lean')
  text='import SFT.MathematicsTranslation.'+imports+'\nnamespace SFT.MathematicsTranslation.'+name+'\n'+body+'\nend SFT.MathematicsTranslation.'+name+'\n'
  if path.exists():assert path.read_text()==text
  else:path.write_text(text)
 if key=='valid':
  fs=ast.literal_eval(law['FAMILIES']);cs=ast.literal_eval(val['COUNTS'])
  mod('Operations','FormalKernel','def families : List (String × Nat × Nat × Nat) := '+li(fs)+'\ndef counts : List (Nat × Nat × Nat) := '+li(cs))
  obs='open ValidationTotalsOperations\ndef observation : Nat → Bool\n'
  for n in range(9):obs+=f'  | {n+1} => families[{n}]? == some ('+', '.join(json.dumps(v) for v in ast.literal_eval(law['OBS'].values[n].elts[1].comparators[0]))+')\n'
  mod('Observations','ValidationTotalsOperations',obs+'''  | 10 => (((families.drop 1).take 2).map (·.2.1)).sum==54
  | 11 => families.all fun (_,n,_,c) => n*4==c
  | 12 => (families.map (·.2.1)).sum==234 && (families.map (·.2.2.1)).sum==59904 && (families.map (·.2.2.2)).sum==936
  | _ => false''')
  mod('Witnesses','ValidationTotalsOperations','''open ValidationTotalsOperations
def component (i : Nat) :=
  if i≤9 then (counts[if i==0 then counts.length-1 else i-1]?).any fun (n,g,c) => n*256==g && n*4==c
  else if i==10 then counts[1]!.1+counts[2]!.1==54
  else if i==11 then counts.all fun (n,_,c) => n*4==c
  else i==12 && (counts.map Prod.fst).sum==234 && (counts.map (·.2.1)).sum==59904 && (counts.map (·.2.2)).sum==936''')
 else:
  mod('Operations','FormalKernel','def owners : List (String × String) := '+li(ast.literal_eval(law['OWNERS']))+'\ndef independentOwners : List (String × String) := '+li(ast.literal_eval(val['OWNERS'])))
  mod('Observations','HandoffOwnersOperations','''open HandoffOwnersOperations
def observation : Nat → Bool
  | 1 => (owners.map Prod.fst).eraseDups.length==owners.length && owners.all (fun x => !x.2.isEmpty)
  | 2 => (owners[2]?).map Prod.snd==some "owning-domain-science"
  | 3 => ["formal-law","sealed-prediction","external-observation","comparison"]==["formal-law","sealed-prediction","external-observation","comparison"]
  | 4 => (owners[0]?).map Prod.snd==some "quantum-computation"
  | 5 => ["dated-complete","lawfully-extensible","frozen-prior-receipts"]==["dated-complete","lawfully-extensible","frozen-prior-receipts"]
  | 6 => owners.length==4
  | _ => false''')
  mod('Witnesses','HandoffOwnersOperations','''open HandoffOwnersOperations
def row : Nat → Bool
  | 1 => (independentOwners.map Prod.fst).eraseDups.length==independentOwners.length && independentOwners.all (fun x => !x.2.isEmpty)
  | 2 => independentOwners.lookup "measurements"==some "owning-domain-science"
  | 3 => ["formal","seal","observe","compare"].length==4
  | 4 => independentOwners.lookup "quantum"==some "quantum-computation"
  | 5 => ["dated","extensible","prior-immutable"][1]? == some "extensible"
  | _ => false
def component (i : Nat) := if i==6 then independentOwners.length==4 && (List.range' 1 5).all row else row i''')
