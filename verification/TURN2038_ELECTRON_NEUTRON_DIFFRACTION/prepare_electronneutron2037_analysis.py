from pathlib import Path
import sys,json
w=Path('work');r=w/'turn1064_recovery/SFT/Chemistry';sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.chemistry;sft.chemistry.__path__.insert(0,str((w/'pinned_analytical2029/sft/chemistry').resolve()))
from sft.chemistry.analytical_terminal_batch_v1 import SPECS_BY_NUMBER
spec=SPECS_BY_NUMBER['017'];s=(r/'UVVisibleLineIntensityAnalysis.lean').read_text().replace('UVVisibleLineIntensity','ElectronNeutronDiffraction').replace('"013"','"017"')
s='\n'.join('def claimId : String := '+json.dumps(spec.claim_id)if l.startswith('def claimId')else 'def targetIds : List String := '+json.dumps([t.target_id for t in spec.target_rows])if l.startswith('def targetIds')else l for l in s.splitlines())+'\n'
a=s.index('abbrev jcampComplete');b=s.index('def resolvedAnalysis',a)
s=s[:a]+'''-- Parsed host-library tree, retaining every tag and parent incidence.
-- Node identities are their one-based positions; parent zero is the document root.
structure HtmlNode where
 tag : String
 parent : Nat

def nearestTable (nodes : List HtmlNode) : Nat → Nat → Option Nat
 | 0,_=>none
 | fuel+1,nodeId=>
  if nodeId==0 then none else
  match (nodes.drop (nodeId-1)).head? with
  | none=>none
  | some node=>if Text.equal node.tag "table" then some nodeId else nearestTable nodes fuel node.parent

def directHtmlRows (nodes : List HtmlNode) : Nat × Nat :=
 ((nodes.filter (fun node=>Text.equal node.tag "table")).length,
  (nodes.filter (fun node=>Text.equal node.tag "tr" && (nearestTable nodes nodes.length node.parent).isSome)).length)

def independentSurface (nodes : List HtmlNode) (inputs : List SurfaceInput) : Except String (Nat × Nat × Bool) := do
 let (tables,rows) := directHtmlRows nodes
 let first ← XrayDiffractionAnalysis.pdfPages inputs "nist-electron-diffraction-database-report.pdf"
 if first != 6 then return (tables,rows,false)
 let second ← XrayDiffractionAnalysis.pdfPages inputs "nist-srm-676a-diffraction-standard.pdf"
 pure (tables,rows,second==7 && tables==5 && rows==385)
'''+s[b:]
s=s.replace('(analysis : Value) (files : List Snapshot)','(analysis : Value) (nodes : List HtmlNode) (inputs : List SurfaceInput)').replace('let (count,independent) ← independentSurface files','let (tables,rows,independent) ← independentSurface nodes inputs')
s=s.replace('("independent_record_count",.integer (.ofNat count)),','("independent_neutron_table_count",.integer (.ofNat tables)),\n ("independent_neutron_row_count",.integer (.ofNat rows)),')
s=s.replace('(document : XrayDiffractionJSON.Document) (files : List Snapshot)','(document : XrayDiffractionJSON.Document) (files : List Snapshot) (nodes : List HtmlNode) (inputs : List SurfaceInput)').replace('resolvedAnalysis heldPrefix (XrayDiffractionJSON.view document) files omitLast','resolvedAnalysis heldPrefix (XrayDiffractionJSON.view document) nodes inputs omitLast')
(r/'ElectronNeutronDiffractionAnalysis.lean').write_text(s)
s=(w/'build_uvvisible2033_analysis.py').read_text().replace('UVVisibleLineIntensity','ElectronNeutronDiffraction').replace('2033','2037');(w/'build_electronneutron2037_analysis.py').write_text(s)
