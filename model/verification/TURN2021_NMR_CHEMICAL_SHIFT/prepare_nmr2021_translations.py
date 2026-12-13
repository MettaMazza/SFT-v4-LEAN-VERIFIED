from pathlib import Path
from decimal import Decimal
from fractions import Fraction
import ast,json,copy
w=Path('work');stage=w/'pinned_nmr2019';p=stage/'sft/chemistry/nmr_family_validation_v1.py';tree=ast.parse(p.read_text());node=next(n for n in tree.body if isinstance(n,ast.FunctionDef)and n.name=='assert_exact_translations');scope={'Decimal':Decimal,'Fraction':Fraction,'MISSING':{'.','?'}};exec(compile(ast.Module(body=[node],type_ignores=[]),str(p),'exec'),scope)
analysis=json.loads((stage/'experiments/external_sources/chemistry/snapshots/anal-006-008-nmr-v1/complete-postseal-analysis-v1.json').read_text());cases=[];expected=[]
def add(rows,main,positive,negative,rate=False):
 cases.append(dict(rows=rows,main=main,positive=positive,negative=negative,rate=rate))
 try:scope['assert_exact_translations'](rows,main,positive,negative,rate_zero=rate);expected.append({'ok':True})
 except Exception as e:expected.append({'error':str(e)})
specs=[('anal_006','complete_shift_vector','_Atom_chem_shift.Val','higher-frequency','lower-frequency',False),('anal_007','complete_coupling_vector','_Coupling_constant.Val','preserving-hand','alternating-hand',False),('anal_008','complete_t1_vector','_T1.Val','positive-time','inadmissible-external-negative',False),('anal_008','complete_t1rho_vector','_T1rho.T1rho_val','positive-time-or-rate','inadmissible-external-negative',False),('anal_008','complete_hydrogen_exchange_vector','_H_exch_rate.Val','positive-rate','inadmissible-external-negative',True)]
for section,key,main,pos,neg,rate in specs:add(analysis[section][key],main,pos,neg,rate)
for token in ['.','?','0','-0.00','+0E3','1','-1','0.11','9.82','1.2300','-2.5e-3','+.8','1.','1_2.3_4','  +١٢.٣٤  ','NaN','sNaN2','Infinity','-inf','bad','1.2.3','1e','1e+2','1e-2','12345678901234567890123456785','12345678901234567890123456795','1234567890123456789012345678500']:
 for rate in [False,True]:
  trans={'native_magnitude':'EmptyOne','custody_status':'absent-or-unreported','native_side':'positive'}
  try:
   v=Decimal(token)
   if v.is_finite():
    if v:
     f=Fraction(abs(v));trans.update(native_magnitude=f'{f.numerator}/{f.denominator}',native_side='positive'if v>0 else'negative')
    elif rate:trans.update(custody_status='unresolved-external-zero-inscription',native_side='unresolved')
  except Exception:pass
  for variant in range(4):
   t=copy.deepcopy(trans)
   if variant==1:t['native_magnitude']='incorrect'
   if variant==2:t['custody_status']='incorrect'
   if variant==3:t['native_side']='incorrect'
   add([{'raw':{'value':token},'exact_translation':{'value':t}}],'value','positive','negative',rate)
(w/'nmr2021_translation_inputs.json').write_text(json.dumps(cases,ensure_ascii=False));(w/'nmr2021_translation_expected.json').write_text(json.dumps(expected,ensure_ascii=False,indent=2)+'\n');print('Cases',len(cases))
