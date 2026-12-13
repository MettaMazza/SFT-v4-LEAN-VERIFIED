from pathlib import Path
import subprocess,json,hashlib
w=Path('work');r=w/'turn1064_recovery';out=r/'SFT/EngineeringTranslation';out.mkdir(exist_ok=True);pin='76f1b34e9e9682989adcbb088797b4ae4ce4fcf1';rows=[]
for name in ['structural_model.py','obligations.py','generated_law.py','empirical_program.py']:
 rel='sft/engineering_translation/'+name;b=subprocess.check_output(['git','-C','/Volumes/One Touch/ernos-labs-sft-platform','show',pin+':'+rel]);assert b==(w/'v3-runtime500'/rel).read_bytes();rows.append({'path':rel,'sha256':hashlib.sha256(b).hexdigest()})
(w/'engineering1830_source_pin.json').write_text(json.dumps({'commit':pin,'files':rows},indent=2)+'\n')
s='''import SFT.Physics.LeptonIntervals
namespace SFT.EngineeringTranslation.StructuralModel
open SFT.Physics.LeptonIntervals
def one : Rat := normalize 1 1 (by decide)
def two : Rat := normalize 2 1 (by decide)
def fold (x : Rat) : Rat :=
 let y := multiply x two
 if !(one.blt y) then y else subtract y one
def alternatives : List Rat := [normalize 1 7 (by decide),normalize 2 7 (by decide),normalize 4 7 (by decide)]
def resources : List Rat := [normalize 1 8 (by decide),normalize 2 8 (by decide),normalize 1 8 (by decide),normalize 4 8 (by decide)]
def platforms : List String := ["macOS","Windows","Linux"]
def evidenceClasses : List String := ["requirement","design","test","simulation","demonstration","observation","anomaly"]
def structuralWitnesses : List (String × Bool) :=
 [("component_identity_retained",!(("part-a","v1") == (("part-a","v2") : String × String))),
  ("directed_interface_retained",!(("source","sink") == (("sink","source") : String × String))),
  ("resource_account_closes",resources.foldl add zero == one),
  ("three_alternatives_complete",alternatives.foldl add zero == one),
  ("feedback_recurrence",fold (normalize 1 3 (by decide)) == normalize 2 3 (by decide) && fold (normalize 2 3 (by decide)) == normalize 1 3 (by decide)),
  ("merged_output_loses_unheld_predecessor",fold (normalize 1 4 (by decide)) == fold (normalize 3 4 (by decide))),
  ("ordered_lifecycle",(List.range 6).all (fun k => (normalize (Int.ofNat (k+1)) 8 (by decide)).blt (normalize (Int.ofNat (k+2)) 8 (by decide)))),
  ("cross_platform_count_positive_finite",platforms.length == 3),
  ("evidence_classes_distinct",evidenceClasses.eraseDups.length == 7)]
theorem originalNineWitnesses : structuralWitnesses.map Prod.snd = List.replicate 9 true := by rfl
end SFT.EngineeringTranslation.StructuralModel
'''
assert not(out/'StructuralModel.lean').exists();(out/'StructuralModel.lean').write_text(s)
s=(r/'SFT/SocialCollectiveSystems/Source.lean').read_text().replace('SocialCollectiveSystems','EngineeringTranslation').replace('social_collective_systems','engineering_translation').replace('social_collective_foundation_complete','engineering_translation_foundation_complete').replace('Social','Engineering').replace('SFT-SOCIAL-','SFT-ENG-')
s=s.replace('"credential_or_prestige_used_as_evidence","consensus_vote_used_as_proof","normative_judgment_relabelled_observation"','"application_or_performance_selected_law","successful_performance_relabelled_scientific_proof","failed_implementation_relabelled_scientific_falsification","simulation_or_demonstration_relabelled_observation"').replace('Engineering evidence or status selected the structural survivor','Engineering application or performance selected the structural survivor')
s=s.replace('throw "invalid Engineering dimension"\n\ndef candidateForms','throw "Engineering dimension lacks one preserving choice"\n\ndef candidateForms')
s=s.replace('  if !(isFalse value) then throw "Engineering pre-source order changed"','''  let opened := match value with
   | .boolean b => b
   | .null => false
   | .integer (.ofNat n) => n != 0
   | .integer (.negSucc _) => true
   | .text t => !t.isEmpty
   | .array xs => !xs.isEmpty
   | .object xs => !xs.isEmpty
  if opened then throw "Engineering pre-source order changed"''')
(out/'Source.lean').write_text(s)
s=(w/'build_social_shared1705.py').read_text().replace('SocialCollectiveSystems','EngineeringTranslation').replace('Social','Engineering').replace('social','engineering').replace('1705','1830');(w/'build_engineering_shared1830.py').write_text(s)
print('Pinned original Engineering shared source translated; nine original witnesses and five source-specific prohibited flags. No Engineering census entry registered.')
