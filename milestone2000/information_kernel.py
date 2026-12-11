from pathlib import Path
out=Path('SFT/MathematicsTranslation')
def load(n):return (out/(n+'.lean')).read_text()
law=load('GeneratedLaw');ev=load('GeneratedEvidence');asm=load('SourceAssembly')
def body(s,name):
 start=s.index('def '+name+' ');return s[start:s.index('\n\n',start)]+'\n\n'
s='''import SFT.MathematicsTranslation.ExtendedAssembly
namespace SFT.MathematicsTranslation.InformationKernel
open SFT.Host.Canonical SFT.Foundation SFT.Chemistry ValidationVectorV2Source HandoffSource
'''
s+=body(law,'LawSpec.validate').replace('LawSpec.validate','validate').replace('SFT-MATH-','SFT-INFO-').replace('mathematics','information-science')
s+=body(law,'candidateRecords').replace('s.validate','InformationKernel.validate s')
for k in ['registration','census','decideCandidate','closure','controls','runControls']:
 t=body(ev+'\n\n',k).split('\nend SFT.')[0]+'\n\n'
 s+=t.replace('s.validate','InformationKernel.validate s').replace('"mathematics"','"information_science"').replace('← candidateRecords','← InformationKernel.candidateRecords').replace('← controls','← InformationKernel.controls')
s+=body(asm,'generatedProgram').replace('preSealHalt','SourceAssembly.preSealHalt').replace('readControl','SourceAssembly.readControl').replace('(census spec)','(InformationKernel.census spec)').replace('(decideCandidate spec)','(InformationKernel.decideCandidate spec)').replace('(closure spec ds)','(InformationKernel.closure spec ds)').replace('(runControls spec executed)','(InformationKernel.runControls spec executed)')
(out/'InformationKernel.lean').write_text(s+'end SFT.MathematicsTranslation.InformationKernel\n')
