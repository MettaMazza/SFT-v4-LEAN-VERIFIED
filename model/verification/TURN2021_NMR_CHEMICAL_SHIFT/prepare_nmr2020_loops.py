from pathlib import Path
import ast,json,functools
w=Path('work');stage=w/'pinned_nmr2019';source=stage/'sft/chemistry/nmr_family_validation_v1.py';tree=ast.parse(source.read_text());node=next(n for n in tree.body if isinstance(n,ast.FunctionDef)and n.name=='independently_read_loop');scope={'Path':Path,'lru_cache':functools.lru_cache};exec(compile(ast.Module(body=[node],type_ignores=[]),str(source),'exec'),scope);reader=scope['independently_read_loop']
snap=stage/'experiments/external_sources/chemistry/snapshots/anal-006-008-nmr-v1';cases=[];expected=[]
def add(path,prefix):
 text=path.read_text();cases.append(dict(filename=path.name,prefix=prefix,text=text))
 try:expected.append({'ok':reader(path,prefix)})
 except ValueError as e:expected.append({'error':str(e)})
for name,prefix in [('bmr68_3.str','_Atom_chem_shift.'),('bmr16582_3.str','_Coupling_constant.'),('bmr52365_3.str','_T1.'),('bmr52365_3.str','_T1rho.'),('bmr27257_3.str','_H_exch_rate.')]:add(snap/name,prefix)
inputs=['','save_a\nloop_\n_x.a\n_x.b\n1 2 3 4\nstop_\nsave_','loop_\n_x.a\n_x.b\n1\nstop_','loop_\n_other.a\n1 2 3\nstop_','loop_\nstop_','loop_\n_x.a\n_x.a\none two\nstop_','loop_\n_x.a\none\n# comment\n\ntwo','save_α\nloop_\n_x.a\n_x.b\nα β\nstop_','loop_\n_x.a\nstop_','save_a\nloop_\n_x.a\none\nstop_\nsave_\nloop_\n_x.a\ntwo\nstop_']
d=w/'nmr2020_synthetic';d.mkdir(exist_ok=True)
for index,text in enumerate(inputs):
 for j,separator in enumerate(['\n','\r\n','\r','\x85','\u2028','\x1c']):
  p=d/f'case_{index}_{j}.str';p.write_text(text.replace('\n',separator));add(p,'_x.')
(w/'nmr2020_loop_inputs.json').write_text(json.dumps(cases,ensure_ascii=False));(w/'nmr2020_loop_expected.json').write_text(json.dumps(expected,ensure_ascii=False,indent=2)+'\n');print('Source parser cases',len(cases),'original vector row counts',[len(x['ok'])for x in expected[:5]])
