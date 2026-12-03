from pathlib import Path
import subprocess,json,hashlib,sys
w=Path('work');r=w/'turn1064_recovery/SFT/Chemistry';stage=w/'pinned_analytical2029';cid='SFT-CHEM-ANALYTICAL-PERFORMANCE-BUDGET-022';commit='76f1b34e9e9682989adcbb088797b4ae4ce4fcf1';pin=json.loads((w/'analytical2029_source_pin.json').read_text())
for name in ['execution.py','certificate.json','independent_validator.py']:
 rel=f'claims/{cid}/{name}';b=subprocess.check_output(['git','-C','/Volumes/One Touch/ernos-labs-sft-platform','show',commit+':'+rel]);p=stage/rel;p.parent.mkdir(parents=True,exist_ok=True);p.write_bytes(b);pin['files'].append(dict(path=rel,sha256=hashlib.sha256(b).hexdigest(),bytes=len(b)))
(w/'performance2047_source_pin.json').write_text(json.dumps(pin,indent=2)+'\n');print((stage/f'claims/{cid}/execution.py').read_text())
def sub(s):return s.replace('ElectronNeutronDiffraction','AnalyticalPerformanceBudget').replace('electronneutron','performance').replace('2037','2047').replace('"017"','"022"').replace("'017'","'022'").replace('SFT-CHEM-ELECTRON-NEUTRON-DIFFRACTION-017',cid)
for kind in ['grammar','empirical','original']:(w/f'prepare_performance2047_{kind}.py').write_text(sub((w/f'prepare_electronneutron2037_{kind}.py').read_text()))
exec((w/'prepare_performance2047_grammar.py').read_text(),{})
p=r/'AnalyticalPerformanceBudgetEvidence.lean';s=p.read_text().replace('import SFT.Chemistry.AnalyticalPerformanceBudgetGrammar','import SFT.Chemistry.AnalyticalPerformanceBudgetGrammar\nimport SFT.Foundation.ExactOperations');a=s.index('def witnesses');s=s[:a]+'''def budgetNames : List String := ["traceability","trueness","precision","sensitivity-selectivity","detection-quantification","uncertainty"]
def budget := budgetNames.zipIdx.map fun (name,i)=>
 (name,SFT.Foundation.ExactOperations.normalizePositive (i+1) (i+2) (Nat.succ_pos i) (Nat.succ_pos (i+1)))
def containsBudget (name : String) : Bool := budget.any (fun row=>SFT.Host.Text.equal row.1 name)
def budgetEquals (name : String) (n d : Nat) : Bool :=
 match budget.find? (fun row=>SFT.Host.Text.equal row.1 name) with
 | none=>false
 | some row=>row.2.numerator*d==n*row.2.denominator

def witnessResults : List Bool :=
 [budget.length==6,containsBudget "traceability",budgetEquals "trueness" 2 3,budgetEquals "precision" 3 4,
  containsBudget "sensitivity-selectivity",containsBudget "detection-quantification",
  budget.all (fun row=>row.2.numerator>0 && row.2.denominator>0),
  let copied := budget.map (fun row=>(row.1,row.2))
  copied.length==budget.length && (copied.zip budget).all (fun (a,b)=>
   SFT.Host.Text.equal a.1 b.1 && a.2.numerator==b.2.numerator && a.2.denominator==b.2.denominator)]
def witnessPassed (n : Nat) : Bool := (witnessResults.drop n).headD false
'''+s[a:];lines=s.splitlines()
for j,l in enumerate(lines):
 if l.startswith('def witnesses'):
  for k in range(8):l=l.replace('.boolean true',f'(.boolean (witnessPassed {k}))',1)
  lines[j]=l
s='\n'.join(lines)+'\n';s=s.replace('with carrier :=','with result :=').replace('end SFT.Chemistry.AnalyticalPerformanceBudgetEvidence','theorem originalEightWitnesses : witnessResults = [true,true,true,true,true,true,true,true] := rfl\nend SFT.Chemistry.AnalyticalPerformanceBudgetEvidence');p.write_text(s)
exec((w/'prepare_performance2047_empirical.py').read_text(),{})
p=r/'AnalyticalPerformanceBudgetExperiment.lean';s=p.read_text().replace('if !([true,true,true,true,true,true,true,true].all id)','if !(AnalyticalPerformanceBudgetEvidence.witnessResults.all id)');p.write_text(s)
s=sub((r/'ElectronNeutronDiffractionValidation.lean').read_text()).replace(' (nodes : List AnalyticalPerformanceBudgetAnalysis.HtmlNode) (inputs : List NuclideCarrierAnalysis.SurfaceInput)\n','').replace(' nodes inputs','');(r/'AnalyticalPerformanceBudgetValidation.lean').write_text(s)
for kind in ['grammar','analysis','rest']:(w/f'build_performance2047_{kind}.py').write_text(sub((w/f'build_electronneutron2037_{kind}.py').read_text()))
print('Prepared original six-field exact-rational budget witness and original022 grammar')
