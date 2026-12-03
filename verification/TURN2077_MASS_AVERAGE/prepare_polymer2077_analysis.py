from pathlib import Path
import json,sys
w=Path('work');r=w/'turn1064_recovery/SFT/Chemistry';sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.chemistry;sft.chemistry.__path__.insert(0,str((w/'pinned1312/sft/chemistry').resolve()))
from sft.chemistry.polymer_chemistry_batch_v1 import SPEC_BY_NUMBER
spec=SPEC_BY_NUMBER['003'];q=lambda x:json.dumps(x,ensure_ascii=False)
s='''import SFT.Chemistry.DegreeOfPolymerizationAnalysis
namespace SFT.Chemistry.PolymerMassAverageAnalysis
open SFT.Host SFT.Host.Canonical
open NuclideCarrierAnalysis hiding targetIds claimId authorities
open DegreeOfPolymerizationAnalysis (sourceTruth insertCheck)
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
'''
s+='def claimId : String := '+q(spec.claim_id)+'\n'
s+='def targetIds : List String := '+q([t.target_id for t in spec.target_rows])+'\n'
s+='''def sourcePrefix := DegreeOfPolymerizationAnalysis.sourcePrefix
def familyMeasurement (analysis : Value) : Except String Bool := do
 let vectors ← field analysis "measurement_vectors"
 let first ← field vectors "srm_2888" >>= fun x=>field x "classical" >>= fun x=>field x "mw_g_mol"
 let second ← field vectors "srm_2886" >>= fun x=>field x "mw_g_mol"
 pure (equal first (.text "7190") && equal second (.text "87000"))
'''
tail=(r/'DegreeOfPolymerizationAnalysis.lean').read_text().split('def resolvedAnalysis',1)[1];s+='def resolvedAnalysis'+tail.replace('DegreeOfPolymerizationAnalysis','PolymerMassAverageAnalysis').replace('("classical_Mn_g_mol",.text "6960 ± 400"),("end_group_mass_u",.text "58"),("deuterated_compositions",.integer 4)','("SRM_2888_Mw_g_mol",.text "7190 ± 570"),("SRM_2886_Mw_g_mol",.text "87000 ± 6000")');(r/'PolymerMassAverageAnalysis.lean').write_text(s)
s=(w/'build_polymer2077.py').read_text().replace("['PolymerMassAverage']","['PolymerMassAverageAnalysis']");(w/'build_polymer2077_analysis.py').write_text(s)
# Preserve exact shared source document/manifest; no source recapture or new domain.
(w/'polymer2077_analysis_input.json').write_bytes((w/'polymer2075_analysis_input.json').read_bytes())
for kind in ['Entry','Analysis','Custody']:
 s=(w/'turn1064_recovery'/f'Polymer{kind}Program2075.lean').read_text().replace('2075','2077').replace('DegreeOfPolymerization','PolymerMassAverage');(w/'turn1064_recovery'/f'Polymer{kind}Program2077.lean').write_text(s)
 s=(w/f'build_polymer2075_{kind.lower()}_native.py').read_text().replace('2075','2077').replace('DegreeOfPolymerization','PolymerMassAverage')
 # The current sourcePrefix import reuses the previous entry's actual native object.
 a=s.index('records=[];objects=[]');s=s[:a]+'''for receipt_name in ['polymer2075_analysis_native_build.json','polymer2075_custody_native_build.json','polymer2075_entry_program_native_build.json']:
 extra=json.loads((w/receipt_name).read_text());assert extra['status']=='PASS'
 for row in extra['modules']:shared_modules[row['module']]=row
\n'''+s[a:];(w/f'build_polymer2077_{kind.lower()}_native.py').write_text(s)
