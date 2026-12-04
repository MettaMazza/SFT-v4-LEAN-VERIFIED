from pathlib import Path
import ast,json
w=Path('work');r=w/'turn1064_recovery';d=r/'SFT/EngineeringTranslation'
s=(w/'prepare_cycle2140_program.py').read_text().replace('cycle2140','crossprotocol2148').replace('import sft.social;sft.social.__path__','import sft.engineering;sft.engineering.__path__').replace("stage/'sft/social'","stage/'sft/engineering'").replace('list(sft.social.__path__)','list(sft.engineering.__path__)').replace('from sft.social.exact_return_laws_v1 import CYCLE as spec,Program,social_cycle','from sft.engineering.novel_translation_addendum_laws_v1 import PROTOCOL as spec,EngineeringProtocolProgram as Program,consciousness_placebo_protocol').replace('sft/social/exact_return_laws_v1.py','sft/engineering/novel_translation_addendum_laws_v1.py').replace('sft/social/exact_return_execution_v1.py','sft/engineering/novel_translation_addendum_execution_v1.py').replace("'sft/physics/structural_constants.py'","'sft/engineering/novel_translation_laws_v1.py','sft/physics/structural_constants.py'").replace('generated/social/exact_return_validator_v1.py','generated/engineering/novel_translation_addendum_validator_v1.py').replace('social_cycle()','consciousness_placebo_protocol()');(w/'prepare_crossprotocol2148_program.py').write_text(s);exec(compile(s,__file__,'exec'))
t=ast.parse((w/'pinned1312/sft/engineering/novel_translation_addendum_laws_v1.py').read_text());args=next(n for n in t.body if isinstance(n,ast.FunctionDef)and n.name=='consciousness_placebo_protocol').body[0].value.args
name,up,domain,controls,stops=map(ast.literal_eval,args);L=lambda xs:'['+', '.join(json.dumps(x)for x in xs)+']'
s='''import SFT.EngineeringTranslation.NovelProtocolRecord
namespace SFT.EngineeringTranslation.ConsciousnessPlaceboProtocol
open SFT.Host SFT.Host.Canonical NovelProtocolRecord
'''
for key,value in [('upstream',up),('domainFields',domain),('controls',controls),('stops',stops)]:s+=f'def {key} : List String := {L(value)}\n'
s+=f'def protocol : Record := protocolRecord {json.dumps(name)} upstream domainFields controls stops\n'
s+='''def record : Value := asValue protocol
def fieldsCheck : Bool := commonFields.all (fun x => protocol.requiredFields.any (Text.equal x)) &&
 protocol.requiredFields.any (Text.equal "participant-consent-withdrawal-privacy-and-adverse-event-record")
def separationCheck : Bool := protocol.stopConditions.any (Text.equal "objective-and-report-channels-collapsed")
def statusCheck : Bool := Text.isPrefix "unperformed".toUTF8.data.toList protocol.outcomeStatus.toUTF8.data.toList
theorem commonAndParticipantFieldsRetained : fieldsCheck = true := rfl
theorem channelCollapseHalts : separationCheck = true := rfl
theorem outcomeUnperformed : statusCheck = true := rfl
theorem requiredFieldsCount : protocol.requiredFields.length = 18 := rfl
theorem controlsCount : protocol.controls.length = 7 := rfl
theorem stopsCount : protocol.stopConditions.length = 6 := rfl
theorem upstreamCount : protocol.upstreamReceiptSlots.length = 6 := rfl
theorem classesPreserved : protocol.resultClasses = ["favourable","adverse","absent","unresolved"] := rfl
theorem noOutcomeSelection : protocol.lawSelectionByOutcome = false := rfl
end SFT.EngineeringTranslation.ConsciousnessPlaceboProtocol
''';(d/'ConsciousnessPlaceboProtocol.lean').write_text(s)
for src,dst in [('build_vacuumprotocol2143.py','build_crossprotocol2148.py'),('prepare_vacuumprotocol2143_entry.py','prepare_crossprotocol2148_entry.py'),('build_protocolfamily2147_native.py','build_crossprotocol2148_native.py'),('run_vacuumprotocol2143_program.py','run_crossprotocol2148_program.py'),('check_vacuumprotocol2143_program.py','check_crossprotocol2148_program.py'),('run_vacuumprotocol2143_checks.py','run_crossprotocol2148_checks.py')]:
 s=(w/src).read_text().replace('2143','2148').replace('vacuumprotocol','crossprotocol').replace('VacuumInertiaProtocol','ConsciousnessPlaceboProtocol').replace('VacuumProtocolEntry','CrossProtocolEntry').replace('SFT-ENG-VACUUM-INERTIA-RESPONSE-PROTOCOL-002','SFT-ENG-CONSCIOUSNESS-PLACEBO-CROSS-BINDING-PROTOCOL-002').replace('vacuum/inertial-response protocol','consciousness/placebo cross-binding protocol').replace('generated/engineering/novel_translation_validator_v1.py','generated/engineering/novel_translation_addendum_validator_v1.py')
 if src=='prepare_vacuumprotocol2143_entry.py':s=s.replace("['fieldsCheck','controlsCheck','statusCheck']","['fieldsCheck','separationCheck','statusCheck']")
 if src=='build_protocolfamily2147_native.py':
  s=(w/src).read_text().replace('2147','2148').replace('protocolfamily','crossprotocol').replace('CompleteProtocolFamily','ConsciousnessPlaceboProtocol').replace('ProtocolFamilyEntry','CrossProtocolEntry')
  s=s.replace('objects=[]',"extra=json.loads((w/'protocolfamily2147_entry_program_native_build.json').read_text());assert extra['status']=='PASS'\nfor row in extra['modules']:shared_modules[row['module']]=row\nobjects=[]")
 (w/dst).write_text(s)
(w/'crossprotocol_witness2148.txt').write_text((w/'vacuumprotocol_witness2143.txt').read_text().replace('VacuumInertiaProtocol','ConsciousnessPlaceboProtocol'))
(r/'CrossProtocolEntryProgram2148.lean').write_text((r/'VacuumProtocolEntryProgram2143.lean').read_text().replace('VacuumInertiaProtocol','ConsciousnessPlaceboProtocol'))
print('Prepared exact addendum cross-binding protocol, source guards and all human-participant records')
