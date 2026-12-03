from pathlib import Path
import json
w=Path('work');r=w/'turn1064_recovery/SFT/Chemistry';authorities=json.loads((w/'retrosynthetic2011_source_pin.json').read_text())['authorities'];q=lambda x:json.dumps(x,ensure_ascii=False)
s=(r/'ProtectingGroupAnalysis.lean').read_text().replace('ProtectingGroup','Retrosynthesis').replace('ORG-015','ORG-016').replace('protection','mechanism').replace('demechanism','pathRecord')
a=s.index('def authorities');b=s.index('\ndef authority',a);s=s[:a]+'def authorities : List (String × String) := ['+','.join('('+q(p)+','+q(h)+')' for p,h in authorities)+']'+s[b:]
a=s.index(' let protect ←');b=s.index(' let checks := if omitLast',a)
s=s[:a]+''' let mechanism ← RearrangementAnalysis.definition input.mechanism
 let pathRecord ← RearrangementAnalysis.definition input.pathRecord
 let checks := [
 ("SFT-CHEM-ORG-016-MECH-COMPLETE",Text.contains mechanism "detailed description of the process leading from the reactants to the products"),
 ("SFT-CHEM-ORG-016-MECH-INTERMEDIATES",["reaction intermediates","products","transition states"].all (Text.contains mechanism)),
 ("SFT-CHEM-ORG-016-MECH-ALTERNATIVES",Text.contains mechanism "alternative mechanisms not excluded by the evidence"),
 ("SFT-CHEM-ORG-016-MECH-INCOMPLETE",Text.contains mechanism "based on incomplete experimental data"),
 ("SFT-CHEM-ORG-016-PATH-MECHANISM",Text.contains pathRecord "synonym for mechanism"),
 ("SFT-CHEM-ORG-016-PATH-TRAJECTORY",Text.contains pathRecord "trajectory on the potential-energy surface"),
 ("SFT-CHEM-ORG-016-PATH-STEPS",Text.contains pathRecord "sequence of synthetic steps")]
'''+s[b:]
a=s.index(' let mechanismRows');s=s[:a]+''' let mkCarrier (n : Nat) := (List.range n).mapM fun i =>
  SFT.Physics.CapabilityValues.heldLabel "synthesis-carrier-occurrence"
   (Text.join ["v",Canonical.render (.integer (.ofNat n)),"-",Canonical.render (.integer (.ofNat (i+1)))])
 let four ← Retrosynthesis.exhaustiveReconstruction (← mkCarrier 4)
 let five ← Retrosynthesis.exhaustiveReconstruction (← mkCarrier 5)
 if four.length != 5 || five.length != 14 ||
  (four++five).any (fun t => !ProtectingGroup.sameCarrier (Retrosynthesis.forwardReconstruction t) (Retrosynthesis.carrier t)) then
  throw "ORG-016 exhaustive tree census changed"
 return (.object [
 ("complete_iupac_record_count",.integer 2),("source_target_count",.integer 7),
 ("four_leaf_complete_tree_count",.integer 5),("five_leaf_successor_tree_count",.integer 14),
 ("all_19_trees_forward_reconstruct_exactly",.boolean true),
 ("alternative_and_incomplete_evidence_rows_preserved",.boolean true)],checks)
end SFT.Chemistry.RetrosynthesisAnalysis
''';(r/'RetrosynthesisAnalysis.lean').write_text(s)
s=(r/'ProtectingGroupValidation.lean').read_text().replace('ProtectingGroup','Retrosynthesis').replace('ORG-015','ORG-016').replace('exact-org-015/1','exact-org-016/1')
a=s.index(' return ["complete protecting');b=s.index('structure Validation',a)
s=s[:a]+''' return ["both complete IUPAC records retained",
 "five four-leaf trees and fourteen five-leaf successor trees generated exactly",
 "all nineteen bounded trees forward-reconstruct their exact target",
 "alternative mechanisms and incomplete-evidence disclosures retained"]
'''+s[b:]
old=json.loads((w/'protecting2010_source_pin.json').read_text())['authorities']
s=s.replace(old[5][1],authorities[5][1]).replace(old[6][1],authorities[6][1]);s=s.replace('.text '+q(authorities[6][1])+']))','.text '+q(authorities[6][1])+',.integer 5,.integer 14]))');(r/'RetrosynthesisValidation.lean').write_text(s)
