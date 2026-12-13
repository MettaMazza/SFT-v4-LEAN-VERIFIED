from pathlib import Path
import subprocess,json,hashlib,sys,re
w=Path('work');r=w/'turn1064_recovery/SFT/Chemistry';stage=w/'pinned_analytical2029';cid='SFT-CHEM-ELECTROPHORETIC-MOBILITY-SEPARATION-019';commit='76f1b34e9e9682989adcbb088797b4ae4ce4fcf1';repo='/Volumes/One Touch/ernos-labs-sft-platform'
pin=json.loads((w/'analytical2029_source_pin.json').read_text())
for name in ['execution.py','certificate.json','independent_validator.py']:
 rel=f'claims/{cid}/{name}';b=subprocess.check_output(['git','-C',repo,'show',commit+':'+rel]);p=stage/rel;p.parent.mkdir(parents=True,exist_ok=True);p.write_bytes(b);pin['files'].append(dict(path=rel,sha256=hashlib.sha256(b).hexdigest(),bytes=len(b)))
(w/'electrophoretic2041_source_pin.json').write_text(json.dumps(pin,indent=2)+'\n')
print((stage/f'claims/{cid}/execution.py').read_text())
def replace(s):return s.replace('ElectronNeutronDiffraction','ElectrophoreticMobilitySeparation').replace('electronneutron2037','electrophoretic2041').replace('electronneutron','chromatography').replace('2037','2041').replace('"017"','"019"').replace("'017'","'019'").replace('SFT-CHEM-ELECTRON-NEUTRON-DIFFRACTION-017',cid)
for name in ['grammar','original','empirical']:
 s=replace((w/f'prepare_electronneutron2037_{name}.py').read_text());(w/f'prepare_electrophoretic2041_{name}.py').write_text(s)
exec((w/'prepare_electrophoretic2041_grammar.py').read_text(),{})
p=r/'ElectrophoreticMobilitySeparationEvidence.lean';s=p.read_text().replace('import SFT.Chemistry.ElectrophoreticMobilitySeparationGrammar','import SFT.Chemistry.ElectrophoreticMobilitySeparationGrammar\nimport SFT.Chemistry.AnalyticalTerminalCoordinate')
a=s.index('def witnesses');s=s[:a]+'''def witnessPassed (n : Nat) : Bool := match SFT.Chemistry.AnalyticalTerminalCoordinate.witnesses "019" with
 | .error _=>false
 | .ok xs=>(xs.drop n).headD false
'''+s[a:]
i=0
lines=s.splitlines()
for j,l in enumerate(lines):
 if l.startswith('def witnesses'):
  def f(m):
   global i
   x=f'(.boolean (witnessPassed {i}))';i+=1;return x
  lines[j]=re.sub(r'\.boolean true',f,l)
s='\n'.join(lines)+'\n';s=s.replace('end SFT.Chemistry.ElectrophoreticMobilitySeparationEvidence','theorem originalEightWitnesses : SFT.Chemistry.AnalyticalTerminalCoordinate.witnesses "019" = .ok [true,true,true,true,true,true,true,true] := rfl\nend SFT.Chemistry.ElectrophoreticMobilitySeparationEvidence');p.write_text(s.replace('with carrier :=','with species :='));assert i==8
exec((w/'prepare_electrophoretic2041_empirical.py').read_text(),{})
p=r/'ElectrophoreticMobilitySeparationExperiment.lean';s=p.read_text().replace('import SFT.Chemistry.ElectrophoreticMobilitySeparationEvidence','import SFT.Chemistry.ElectrophoreticMobilitySeparationEvidence')
s=re.sub(r'if !\(\[true(?:,true){7}\]\.all id\)', 'if !(match SFT.Chemistry.AnalyticalTerminalCoordinate.witnesses "019" with | .error _=>false | .ok xs=>xs.all id)',s);p.write_text(s)
# Reuse the original family's already verified full custody assembly.
s=replace((r/'ElectronNeutronDiffractionValidation.lean').read_text()).replace('(nodes : List ElectrophoreticMobilitySeparationAnalysis.HtmlNode) (inputs : List NuclideCarrierAnalysis.SurfaceInput)','(nodes : List ElectronNeutronDiffractionAnalysis.HtmlNode)').replace(' nodes inputs',' nodes');(r/'ElectrophoreticMobilitySeparationValidation.lean').write_text(s)
s=replace((r/'ElectronNeutronDiffractionAnalysis.lean').read_text()).replace('import SFT.Chemistry.MassIsotopeFragmentAnalysis','import SFT.Chemistry.MassIsotopeFragmentAnalysis')
sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.chemistry;sft.chemistry.__path__.insert(0,str((stage/'sft/chemistry').resolve()));from sft.chemistry.analytical_terminal_batch_v1 import SPECS_BY_NUMBER
spec=SPECS_BY_NUMBER['019'];s='\n'.join('def claimId : String := '+json.dumps(cid) if l.startswith('def claimId') else 'def targetIds : List String := '+json.dumps([t.target_id for t in spec.target_rows]) if l.startswith('def targetIds') else l for l in s.splitlines())+'\n'
a=s.index('-- Parsed host-library');b=s.index('def resolvedAnalysis',a)
s=s[:a]+"""def independentSurface (inputs : List SurfaceInput) : Except String (Nat × Bool) := do
 let first ← XrayDiffractionAnalysis.pdfPages inputs "nist-srm-1980-electrophoretic-mobility.pdf"
 let second ← XrayDiffractionAnalysis.pdfPages inputs "nist-sp260-209-zeta-mobility.pdf"
 let pages := first+second
 pure (pages,pages==67)
"""+s[b:]
s=s.replace('(nodes : List HtmlNode) ','').replace('let (tables,rows,independent) ← independentSurface nodes inputs','let (pages,independent) ← independentSurface inputs').replace(' nodes inputs',' inputs')
s=s.replace('("independent_neutron_table_count",.integer (.ofNat tables)),\n ("independent_neutron_row_count",.integer (.ofNat rows)),','("independent_pdf_pages",.integer (.ofNat pages)),')
(r/'ElectrophoreticMobilitySeparationAnalysis.lean').write_text(s)
p=r/'ElectrophoreticMobilitySeparationValidation.lean';s=p.read_text().replace('(nodes : List ElectronNeutronDiffractionAnalysis.HtmlNode)','(inputs : List NuclideCarrierAnalysis.SurfaceInput)').replace(' nodes',' inputs');p.write_text(s)
for kind in ['grammar','analysis','rest']:
 s=replace((w/f'build_electronneutron2037_{kind}.py').read_text());(w/f'build_electrophoretic2041_{kind}.py').write_text(s)
print('Prepared original019 grammar/witnesses and exact two-PDF total67 check')
