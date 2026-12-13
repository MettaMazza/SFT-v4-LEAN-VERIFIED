from pathlib import Path
import sys,json
w=Path('work');r=w/'turn1064_recovery/SFT/Chemistry';sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.chemistry;sft.chemistry.__path__.insert(0,str((w/'pinned_analytical2029/sft/chemistry').resolve()))
from sft.chemistry.analytical_terminal_batch_v1 import SPECS_BY_NUMBER
spec=SPECS_BY_NUMBER['015'];s=(r/'UVVisibleLineIntensityAnalysis.lean').read_text().replace('UVVisibleLineIntensity','RotationalSpectrumLine').replace('"013"','"015"');s='import SFT.Chemistry.NMRSourceLoops\n'+s
s='\n'.join('def claimId : String := '+json.dumps(spec.claim_id)if l.startswith('def claimId')else 'def targetIds : List String := '+json.dumps([t.target_id for t in spec.target_rows])if l.startswith('def targetIds')else l for l in s.splitlines())+'\n'
a=s.index('abbrev jcampComplete');b=s.index('def resolvedAnalysis',a)
s=s[:a]+'''def padded (line : String) : String :=
 let chars := Text.chars line
 String.ofList (chars ++ List.replicate (80-chars.length) ' ')
def slice (line : String) (start stop : Nat) : String :=
 String.ofList ((Text.chars line).drop start |>.take (stop-start))
def retainedTags (rows : List String) : List String :=
 let tags := rows.map (fun line=>NMRSourceLoops.stripped (slice line 44 51))
 SFT.Engine.sortIdentifiers (tags.foldl (fun xs tag=>if xs.any (Text.equal tag) then xs else xs++[tag]) [])
def independentSurface (files : List Snapshot) : Except String (Nat × List String × Bool) := do
 let bytes ← SFT.Materials.MaterialSource.readSnapshot files "experiments/external_sources/chemistry/snapshots/anal-012-022-whole-subfield-v1/nasa-jpl-co-028001-harvard-cfa-transport-mirror.cat"
 let decoded := String.ofList (Text.decode bytes.size bytes.data.toList)
 if (decoded.toUTF8.data.toList.map UInt8.toNat) != (bytes.data.toList.map UInt8.toNat) then throw "catalog source is not valid UTF-8"
 let rows := ((NMRSourceLoops.splitLines decoded).filter (fun line=> !(NMRSourceLoops.stripped line).isEmpty)).map padded
 let tags := retainedTags rows
 let sameCarrier := !tags.isEmpty && tags.all (fun tag=>Text.equal (String.ofList ((Text.chars tag).dropWhile (fun c=>c.toNat==45))) "28001")
 let bothSides := tags.any (fun tag=>(Text.chars "-").isPrefixOf (Text.chars tag)) && tags.any (fun tag=> !(Text.chars "-").isPrefixOf (Text.chars tag))
 let completeFields := rows.all (fun line=>[(0,13),(13,21),(55,67),(67,79)].all (fun (a,b)=> !(NMRSourceLoops.stripped (slice line a b)).isEmpty))
 pure (rows.length,tags,rows.length==91 && sameCarrier && bothSides && completeFields)
'''+s[b:]
s=s.replace('let (count,independent) ← independentSurface files','let (count,tags,independent) ← independentSurface files').replace('("independent_raw_vector_reconstruction_passed",.boolean independent),','("catalog_tags",.array (tags.map Value.text)),\n ("independent_raw_vector_reconstruction_passed",.boolean independent),')
(r/'RotationalSpectrumLineAnalysis.lean').write_text(s)
s=(w/'build_uvvisible2033_analysis.py').read_text().replace('UVVisibleLineIntensity','RotationalSpectrumLine').replace('2033','2035');(w/'build_rotationalline2035_analysis.py').write_text(s)
s=(w/'prepare_uvvisible2033_original.py').read_text().replace('uvvisible2033','rotationalline2035').replace('UVVISIBLE-LINE-INTENSITY-013','ROTATIONAL-SPECTRUM-LINE-015').replace("SPECS_BY_NUMBER['013']","SPECS_BY_NUMBER['015']");(w/'prepare_rotationalline2035_original.py').write_text(s)
