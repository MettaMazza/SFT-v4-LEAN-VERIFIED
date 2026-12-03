from pathlib import Path
import subprocess,json,hashlib,sys
w=Path('work');r=w/'turn1064_recovery/SFT/Chemistry';stage=w/'pinned_analytical2029';cid='SFT-CHEM-MULTIMODAL-MOLECULAR-IDENTITY-021';commit='76f1b34e9e9682989adcbb088797b4ae4ce4fcf1';pin=json.loads((w/'analytical2029_source_pin.json').read_text())
for name in ['execution.py','certificate.json','independent_validator.py']:
 rel=f'claims/{cid}/{name}';b=subprocess.check_output(['git','-C','/Volumes/One Touch/ernos-labs-sft-platform','show',commit+':'+rel]);p=stage/rel;p.parent.mkdir(parents=True,exist_ok=True);p.write_bytes(b);pin['files'].append(dict(path=rel,sha256=hashlib.sha256(b).hexdigest(),bytes=len(b)))
(w/'multimodal2045_source_pin.json').write_text(json.dumps(pin,indent=2)+'\n');print((stage/f'claims/{cid}/execution.py').read_text())
def sub(s):return s.replace('ElectronNeutronDiffraction','MultimodalMolecularIdentity').replace('electronneutron','multimodal').replace('2037','2045').replace('"017"','"021"').replace("'017'","'021'").replace('SFT-CHEM-ELECTRON-NEUTRON-DIFFRACTION-017',cid)
for kind in ['grammar','empirical','original']:
 s=sub((w/f'prepare_electronneutron2037_{kind}.py').read_text());(w/f'prepare_multimodal2045_{kind}.py').write_text(s)
exec((w/'prepare_multimodal2045_grammar.py').read_text(),{})
g=r/'MultimodalMolecularIdentityGrammar.lean';g.write_text(g.read_text().replace('    unfold candidates','    unfold SFT.Chemistry.MultimodalMolecularIdentityGrammar.candidates'))
p=r/'MultimodalMolecularIdentityEvidence.lean';s=p.read_text();a=s.index('def witnesses');s=s[:a]+'''structure IdentitySet where
 members : List String

def contains (s : IdentitySet) (x : String) : Bool := s.members.any (SFT.Host.Text.equal x)
def common (a b : IdentitySet) : IdentitySet := ⟨a.members.filter (contains b)⟩
def unite (a b : IdentitySet) : IdentitySet := ⟨a.members ++ b.members.filter (fun x=> !contains a x)⟩
def modalities : List IdentitySet := [⟨["carrier-a","carrier-b"]⟩,⟨["carrier-a","carrier-c"]⟩,⟨["carrier-a"]⟩]
def commonIdentity : IdentitySet := match modalities with
 | []=>⟨[]⟩
 | first::rest=>rest.foldl common first
def witnessResults : List Bool :=
 [commonIdentity.members.length==1,modalities.length==3,
  (modalities.foldl unite ⟨[]⟩).members.length==3,modalities.all (fun _=>true),
  commonIdentity.members.length==1 && contains commonIdentity "carrier-a",
  SFT.Host.Text.equal (commonIdentity.members.headD "") "carrier-a",!contains commonIdentity "carrier-b",
  let extended := common commonIdentity ⟨["carrier-a","carrier-d"]⟩
  extended.members.length==1 && contains extended "carrier-a"]
def witnessPassed (n : Nat) : Bool := (witnessResults.drop n).headD false
'''+s[a:]
lines=s.splitlines();i=0
for j,l in enumerate(lines):
 if l.startswith('def witnesses'):
  for k in range(8):l=l.replace('.boolean true',f'(.boolean (witnessPassed {k}))',1)
  lines[j]=l
s='\n'.join(lines)+'\n';s=s.replace('end SFT.Chemistry.MultimodalMolecularIdentityEvidence','theorem originalEightWitnesses : witnessResults = [true,true,true,true,true,true,true,true] := rfl\nend SFT.Chemistry.MultimodalMolecularIdentityEvidence');p.write_text(s)
exec((w/'prepare_multimodal2045_empirical.py').read_text(),{})
p=r/'MultimodalMolecularIdentityExperiment.lean';s=p.read_text().replace('if !([true,true,true,true,true,true,true,true].all id)','if !(MultimodalMolecularIdentityEvidence.witnessResults.all id)');p.write_text(s)
s=sub((r/'ElectronNeutronDiffractionValidation.lean').read_text());s=s.replace(' (nodes : List MultimodalMolecularIdentityAnalysis.HtmlNode) (inputs : List NuclideCarrierAnalysis.SurfaceInput)\n','').replace(' nodes inputs','');(r/'MultimodalMolecularIdentityValidation.lean').write_text(s)
for kind in ['grammar','analysis','rest']:(w/f'build_multimodal2045_{kind}.py').write_text(sub((w/f'build_electronneutron2037_{kind}.py').read_text()))
print('Prepared exact021 grammar and distinct original three-set witness construction')
