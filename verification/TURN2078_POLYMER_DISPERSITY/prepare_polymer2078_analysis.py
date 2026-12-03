from pathlib import Path
import json,sys
w=Path('work');r=w/'turn1064_recovery/SFT/Chemistry';sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.chemistry;sft.chemistry.__path__.insert(0,str((w/'pinned1312/sft/chemistry').resolve()))
from sft.chemistry.polymer_chemistry_batch_v1 import SPEC_BY_NUMBER
spec=SPEC_BY_NUMBER['004'];q=lambda x:json.dumps(x,ensure_ascii=False)
s='''import SFT.Chemistry.DegreeOfPolymerizationAnalysis
namespace SFT.Chemistry.PolymerDispersityAnalysis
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
 let exact ← field analysis "exact_postseal_reconstructions"
 let uncorrected ← field exact "srm_2886_uncorrected_dispersity" >>= fun x=>field x "exact_inscription"
 let corrected ← field exact "srm_2886_column_broadening_corrected_dispersity" >>= fun x=>field x "exact_inscription"
 let rows ← field vectors "pams_table4_complete_rows" >>= array
 let defects ← field vectors "pams_source_internal_arithmetic_defects" >>= array
 let conversion ← match defects with
  | [row] => field row "conversion_percent"
  | [] | _::_::_ => pure .null
 pure (equal uncorrected (.text "121/100") && equal corrected (.text "28/25") &&
  rows.length==20 && defects.length==1 && equal conversion (.text "2.9"))
'''
tail=(r/'DegreeOfPolymerizationAnalysis.lean').read_text().split('def resolvedAnalysis',1)[1];s+='def resolvedAnalysis'+tail.replace('DegreeOfPolymerizationAnalysis','PolymerDispersityAnalysis').replace('("classical_Mn_g_mol",.text "6960 ± 400"),("end_group_mass_u",.text "58"),("deuterated_compositions",.integer 4)','("SRM_2886_dispersity",.text "1.21 uncorrected; 1.12 corrected"),("PAMS_rows",.integer 20),("source_internal_defects_preserved",.integer 1)');(r/'PolymerDispersityAnalysis.lean').write_text(s)
s=(w/'build_polymer2078.py').read_text().replace("['PolymerDispersity']","['PolymerDispersityAnalysis']");(w/'build_polymer2078_analysis.py').write_text(s)
# Preserve exact shared source document/manifest; no source recapture or new domain.
(w/'polymer2078_analysis_input.json').write_bytes((w/'polymer2075_analysis_input.json').read_bytes())
for kind in ['Entry','Analysis','Custody']:
 s=(w/'turn1064_recovery'/f'Polymer{kind}Program2075.lean').read_text().replace('2075','2078').replace('DegreeOfPolymerization','PolymerDispersity');(w/'turn1064_recovery'/f'Polymer{kind}Program2078.lean').write_text(s)
 s=(w/f'build_polymer2075_{kind.lower()}_native.py').read_text().replace('2075','2078').replace('DegreeOfPolymerization','PolymerDispersity')
 # The current sourcePrefix import reuses the previous entry's actual native object.
 a=s.index('records=[];objects=[]');s=s[:a]+'''for receipt_name in ['polymer2075_analysis_native_build.json','polymer2075_custody_native_build.json','polymer2075_entry_program_native_build.json']:
 extra=json.loads((w/receipt_name).read_text());assert extra['status']=='PASS'
 for row in extra['modules']:shared_modules[row['module']]=row
\n'''+s[a:];(w/f'build_polymer2078_{kind.lower()}_native.py').write_text(s)
