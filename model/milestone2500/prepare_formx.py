from pathlib import Path
p=Path('milestone2250')
d=Path('milestone2500')
s=(p/'formx_specs.py').read_text().replace('milestone2250','milestone2500')
a=s.index("put('FormalComputationCommon'")
b=s.index(' pos=2237+i',a)
s=s[:a]+"""prev=defs['014'][0]
for i,(n,(cid,title,rel,statement)) in enumerate(sorted(defs.items())[14:],14):
"""+s[b:]
s=s.replace('namespace SFT.MathematicsTranslation.FormalComputation.Entry{n}', 'import SFT.MathematicsTranslation.FormalMachineOperations\nnamespace SFT.MathematicsTranslation.FormalComputation.Entry{n}',1).replace(':= observation {i+1}',':= FormalMachineOperations.observe {i+1}')
a=s.index(" template=(out/'Arithmetic001Execution")
b=s.index(' cs=[',a)
s=s[:a]+""" template=(out/'FormalComputation014Execution.lean').read_text().replace('014',n).replace('2250',str(pos)).replace('witness 14 =',f'witness {i+1} =').replace('FormalComputationIndependent.witness','FormalMachineWitnesses.witness').replace('import SFT.MathematicsTranslation.FormalComputationExecution','import SFT.MathematicsTranslation.FormalMachineExecution')
"""+s[b:]
(d/'formx_specs.py').write_text(s)
s=(p/'formx_record.py').read_text().replace('milestone2250','milestone2500').replace('range(2237,2251)','range(2251,2259)').replace('next_milestone=2250','next_milestone=2500').replace('  FormalComputationExecution.beginExecution','  FormalMachineExecution.beginExecution').replace("'SourceAssembly','FormalComputationExecution'","'SourceAssembly','FiniteProductCensus','FormalLambdaSubstitution','FormalMachineOperations','FormalMachineWitnesses','FormalMachineIndependent','FormalMachineExecution'")
(d/'formx_record.py').write_text(s)
s=(p/'manuscript.py').read_text().replace('milestone2250','milestone2500').replace("number-7 if family=='linear' else number-1","number-15 if family=='formx' else number-1")
(d/'manuscript.py').write_text(s)
