from pathlib import Path
import json
w=Path('work');r=w/'turn1064_recovery/SFT/Chemistry';spec=json.load(open(w/'isomorphism2062_spec.json'));q=lambda x:json.dumps(x,ensure_ascii=False)
original=(r/'MolecularGraphAnalysis.lean').read_text();body=original[original.index('def resolvedAnalysis'):].replace('field x "001"','field x "002"').replace('end SFT.Chemistry.MolecularGraphAnalysis','end SFT.Chemistry.MolecularGraphIsomorphismAnalysis')
header='''import SFT.Chemistry.MolecularGraphAnalysis
namespace SFT.Chemistry.MolecularGraphIsomorphismAnalysis
open SFT.Host SFT.Host.Canonical
open NuclideCarrierAnalysis hiding targetIds claimId authorities
open MolecularGraphAnalysis hiding targetIds claimId resolvedAnalysis exactAnalysis
abbrev RecordInput := MolecularGraphAnalysis.RecordInput
abbrev TextInput := MolecularGraphAnalysis.TextInput
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
'''
header+='def claimId : String := '+q(spec['claim_id'])+'\n'
header+='def targetIds : List String := '+q([t['target_id']for t in spec['target_rows']])+'\n'
(r/'MolecularGraphIsomorphismAnalysis.lean').write_text(header+body)
