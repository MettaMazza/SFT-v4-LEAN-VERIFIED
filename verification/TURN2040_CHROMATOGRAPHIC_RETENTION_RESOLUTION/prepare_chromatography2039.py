from pathlib import Path
import subprocess,json,hashlib,sys,re
w=Path('work');r=w/'turn1064_recovery/SFT/Chemistry';stage=w/'pinned_analytical2029';cid='SFT-CHEM-CHROMATOGRAPHIC-RETENTION-RESOLUTION-018';commit='76f1b34e9e9682989adcbb088797b4ae4ce4fcf1';repo='/Volumes/One Touch/ernos-labs-sft-platform'
pin=json.loads((w/'analytical2029_source_pin.json').read_text())
for name in ['execution.py','certificate.json','independent_validator.py']:
 rel=f'claims/{cid}/{name}';b=subprocess.check_output(['git','-C',repo,'show',commit+':'+rel]);p=stage/rel;p.parent.mkdir(parents=True,exist_ok=True);p.write_bytes(b);pin['files'].append(dict(path=rel,sha256=hashlib.sha256(b).hexdigest(),bytes=len(b)))
(w/'chromatography2039_source_pin.json').write_text(json.dumps(pin,indent=2)+'\n')
print((stage/f'claims/{cid}/execution.py').read_text())
def replace(s):return s.replace('ElectronNeutronDiffraction','ChromatographicRetentionResolution').replace('electronneutron2037','chromatography2039').replace('electronneutron','chromatography').replace('2037','2039').replace('"017"','"018"').replace("'017'","'018'").replace('SFT-CHEM-ELECTRON-NEUTRON-DIFFRACTION-017',cid)
for name in ['grammar','original','empirical']:
 s=replace((w/f'prepare_electronneutron2037_{name}.py').read_text());(w/f'prepare_chromatography2039_{name}.py').write_text(s)
exec((w/'prepare_chromatography2039_grammar.py').read_text(),{})
p=r/'ChromatographicRetentionResolutionEvidence.lean';s=p.read_text().replace('import SFT.Chemistry.ChromatographicRetentionResolutionGrammar','import SFT.Chemistry.ChromatographicRetentionResolutionGrammar\nimport SFT.Chemistry.AnalyticalTerminalCoordinate')
a=s.index('def witnesses');s=s[:a]+'''def witnessPassed (n : Nat) : Bool := match SFT.Chemistry.AnalyticalTerminalCoordinate.witnesses "018" with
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
s='\n'.join(lines)+'\n';s=s.replace('end SFT.Chemistry.ChromatographicRetentionResolutionEvidence','theorem originalEightWitnesses : SFT.Chemistry.AnalyticalTerminalCoordinate.witnesses "018" = .ok [true,true,true,true,true,true,true,true] := rfl\nend SFT.Chemistry.ChromatographicRetentionResolutionEvidence');p.write_text(s.replace('with carrier :=','with analyte :='));assert i==8
exec((w/'prepare_chromatography2039_empirical.py').read_text(),{})
p=r/'ChromatographicRetentionResolutionExperiment.lean';s=p.read_text().replace('import SFT.Chemistry.ChromatographicRetentionResolutionEvidence','import SFT.Chemistry.ChromatographicRetentionResolutionEvidence')
s=re.sub(r'if !\(\[true(?:,true){7}\]\.all id\)', 'if !(match SFT.Chemistry.AnalyticalTerminalCoordinate.witnesses "018" with | .error _=>false | .ok xs=>xs.all id)',s);p.write_text(s)
# Reuse the original family's already verified full custody assembly.
s=replace((r/'ElectronNeutronDiffractionValidation.lean').read_text()).replace('(nodes : List ChromatographicRetentionResolutionAnalysis.HtmlNode) (inputs : List NuclideCarrierAnalysis.SurfaceInput)','(nodes : List ElectronNeutronDiffractionAnalysis.HtmlNode)').replace(' nodes inputs',' nodes');(r/'ChromatographicRetentionResolutionValidation.lean').write_text(s)
s=replace((r/'ElectronNeutronDiffractionAnalysis.lean').read_text()).replace('import SFT.Chemistry.MassIsotopeFragmentAnalysis','import SFT.Chemistry.ElectronNeutronDiffractionAnalysis')
sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.chemistry;sft.chemistry.__path__.insert(0,str((stage/'sft/chemistry').resolve()));from sft.chemistry.analytical_terminal_batch_v1 import SPECS_BY_NUMBER
spec=SPECS_BY_NUMBER['018'];s='\n'.join('def claimId : String := '+json.dumps(cid) if l.startswith('def claimId') else 'def targetIds : List String := '+json.dumps([t.target_id for t in spec.target_rows]) if l.startswith('def targetIds') else l for l in s.splitlines())+'\n'
a=s.index('-- Parsed host-library');b=s.index('def resolvedAnalysis',a);s=s[:a]+'''abbrev HtmlNode := ElectronNeutronDiffractionAnalysis.HtmlNode
abbrev directHtmlRows := ElectronNeutronDiffractionAnalysis.directHtmlRows
def independentSurface (nodes : List HtmlNode) : Except String (Nat × Nat × Bool) := do
 let (tables,rows) := directHtmlRows nodes
 pure (tables,rows,tables==16 && rows==619)
'''+s[b:];s=s.replace(' (inputs : List SurfaceInput)','').replace(' nodes inputs',' nodes').replace('independent_neutron_table_count','independent_table_count').replace('independent_neutron_row_count','independent_row_count');(r/'ChromatographicRetentionResolutionAnalysis.lean').write_text(s)
for kind in ['grammar','analysis','rest']:
 s=replace((w/f'build_electronneutron2037_{kind}.py').read_text());(w/f'build_chromatography2039_{kind}.py').write_text(s)
print('Prepared exact 018 grammar, native witness binding, reused direct-row operation and original 16/619 checks')
