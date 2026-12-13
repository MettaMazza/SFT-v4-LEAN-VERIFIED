from pathlib import Path
import json,sys,re
w=Path('work');r=w/'turn1064_recovery/SFT/Chemistry';sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.chemistry;sft.chemistry.__path__.insert(0,str((w/'pinned_analytical2029/sft/chemistry').resolve()))
from sft.chemistry.analytical_terminal_batch_v1 import SPECS_BY_NUMBER,AUTHORITIES,SOURCE_ARTIFACTS
spec=SPECS_BY_NUMBER['012'];q=lambda x:json.dumps(x,ensure_ascii=False)
# Check actual existing constants against original family, not historical reports.
s=(r/'XrayDiffractionAnalysis.lean').read_text()
for name,rows in [('authorities',AUTHORITIES),('artifacts',SOURCE_ARTIFACTS)]:
 line=next(l for l in s.splitlines()if l.startswith('def '+name+' '));actual=json.loads('['+line.split(':= [',1)[1][:-1].replace('(', '[').replace(')',']')+']');assert actual==[list(x)for x in rows],name
s=(r/'MassIsotopeFragmentAnalysis.lean').read_text();s=s.replace('import SFT.Chemistry.XrayDiffractionAnalysis','import SFT.Chemistry.MassIsotopeFragmentAnalysis').replace('namespace SFT.Chemistry.MassIsotopeFragmentAnalysis','namespace SFT.Chemistry.InfraredLineIntensityAnalysis').replace('end SFT.Chemistry.MassIsotopeFragmentAnalysis','end SFT.Chemistry.InfraredLineIntensityAnalysis')
a=s.index('-- Exact Python');b=s.index('def massPath',a);s=s[:a]+'abbrev jcampComplete := MassIsotopeFragmentAnalysis.jcampComplete\n'+s[b:]
s=s.replace('def massPath','def infraredPath').replace('massPath row.path','infraredPath row.path').replace('(Text.chars "-mass-index-000-jdx.jdx").isSuffixOf chars','Text.contains (String.ofList (chars.drop heldPrefix.length)) "-ir-index-" && (Text.chars "-jdx.jdx").isSuffixOf chars').replace('paths.length != 3','paths.length != 63').replace('decoded "MASS SPECTRUM"','decoded "INFRARED"').replace('"014"','"012"')
s='\n'.join('def claimId : String := '+q(spec.claim_id)if l.startswith('def claimId')else 'def targetIds : List String := '+q([x.target_id for x in spec.target_rows])if l.startswith('def targetIds')else l for l in s.splitlines())+'\n'
s=s.replace('  throw (Text.append claimId " registered comparison changed")','''  let failed := (retained.filter (fun row=> !row.2)).map (fun row=>Text.intercalate "" ["'",row.1,"'"])
  let tuple := Text.intercalate "" ["(",Text.intercalate ", " failed,if failed.length==1 then ",)" else ")"]
  throw (Text.intercalate "" [claimId," registered comparison changed: ",tuple])''')
(r/'InfraredLineIntensityAnalysis.lean').write_text(s)
(w/'infraredline2030_reused_source_constants.json').write_text(json.dumps(dict(status='PASS',authorities=len(AUTHORITIES),artifacts=len(SOURCE_ARTIFACTS),original='analytical_terminal_batch_v1.py',native='SFT/Chemistry/XrayDiffractionAnalysis.lean'),indent=2)+'\n')
s=(w/'build_analytical2029_core.py').read_text().replace("['AnalyticalTerminalCoordinate']","['InfraredLineIntensityAnalysis']").replace('2029','2030');(w/'build_infraredline2030_analysis.py').write_text(s)
