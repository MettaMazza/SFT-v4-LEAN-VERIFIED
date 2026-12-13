from pathlib import Path
import ast,json
w=Path('work');r=w/'turn1064_recovery';d=r/'SFT/EngineeringTranslation'
s=(w/'prepare_teslaprotocol2142_program.py').read_text();s=s[s.index("s=Path("):];s=s.replace("exec(compile(s,__file__,'exec'))", "s=s.replace('TESLA as spec','VACUUM_INERTIA as spec').replace('tesla_protocol','vacuum_inertia_protocol').replace('teslaprotocol2142','vacuumprotocol2143');exec(compile(s,__file__,'exec'))")
exec(s)
t=ast.parse((w/'pinned1312/sft/engineering/novel_translation_laws_v1.py').read_text());args=next(n for n in t.body if isinstance(n,ast.FunctionDef)and n.name=='vacuum_inertia_protocol').body[0].value.args
name,up,domain,controls,stops=map(ast.literal_eval,args);L=lambda xs:'['+', '.join(json.dumps(x)for x in xs)+']'
s='''import SFT.EngineeringTranslation.NovelProtocolRecord
namespace SFT.EngineeringTranslation.VacuumInertiaProtocol
open SFT.Host SFT.Host.Canonical NovelProtocolRecord
'''
for key,value in [('upstream',up),('domainFields',domain),('controls',controls),('stops',stops)]:s+=f'def {key} : List String := {L(value)}\n'
s+=f'def protocol : Record := protocolRecord {json.dumps(name)} upstream domainFields controls stops\n'
s+='''def record : Value := asValue protocol
def fieldsCheck : Bool := ["inertial-response-channel", "vacuum-proxy-channel", "restoration-history"].all (fun x => protocol.requiredFields.any (Text.equal x))
def controlsCheck : Bool := protocol.controls.length == 7
def statusCheck : Bool := Text.isPrefix "unperformed".toUTF8.data.toList protocol.outcomeStatus.toUTF8.data.toList
theorem requiredFieldsCount : protocol.requiredFields.length = 17 := rfl
theorem pairedChannelsPreserved : fieldsCheck = true := rfl
theorem controlsCount : protocol.controls.length = 7 := rfl
theorem stopsCount : protocol.stopConditions.length = 5 := rfl
theorem upstreamCount : protocol.upstreamReceiptSlots.length = 4 := rfl
theorem classesPreserved : protocol.resultClasses = ["favourable","adverse","absent","unresolved"] := rfl
theorem outcomeUnperformed : statusCheck = true := rfl
theorem noOutcomeSelection : protocol.lawSelectionByOutcome = false := rfl
theorem originalControls : controlsCheck = true := rfl
end SFT.EngineeringTranslation.VacuumInertiaProtocol
''';(d/'VacuumInertiaProtocol.lean').write_text(s)
for src,dst in [('build_teslaprotocol2142.py','build_vacuumprotocol2143.py'),('prepare_teslaprotocol2142_entry.py','prepare_vacuumprotocol2143_entry.py'),('build_teslaprotocol2142_native.py','build_vacuumprotocol2143_native.py'),('run_teslaprotocol2142_program.py','run_vacuumprotocol2143_program.py'),('check_teslaprotocol2142_program.py','check_vacuumprotocol2143_program.py'),('run_teslaprotocol2142_checks.py','run_vacuumprotocol2143_checks.py')]:
 s=(w/src).read_text().replace('2142','2143').replace('teslaprotocol','vacuumprotocol').replace('TeslaResonantProtocol','VacuumInertiaProtocol').replace('TeslaProtocolEntry','VacuumProtocolEntry').replace('SFT-ENG-TESLA-RESONANT-TRANSFER-PROTOCOL-002','SFT-ENG-VACUUM-INERTIA-RESPONSE-PROTOCOL-002').replace('eight-field Tesla protocol','eight-field vacuum/inertial-response protocol')
 if src=='build_teslaprotocol2142.py':s=s.replace("['NovelProtocolRecord','VacuumInertiaProtocol']","['VacuumInertiaProtocol']")
 if src=='prepare_teslaprotocol2142_entry.py':s=s.replace("['NovelProtocolRecord','VacuumInertiaProtocol']","['VacuumInertiaProtocol']")
 if src.startswith('build_')and src.endswith('_native.py'):s=s.replace('objects=[]',"extra=json.loads((w/'teslaprotocol2142_entry_program_native_build.json').read_text());assert extra['status']=='PASS'\nfor row in extra['modules']:shared_modules[row['module']]=row\nobjects=[]")
 (w/dst).write_text(s)
(w/'vacuumprotocol_witness2143.txt').write_text((w/'teslaprotocol_witness2142.txt').read_text().replace('TeslaResonantProtocol','VacuumInertiaProtocol'))
(r/'VacuumProtocolEntryProgram2143.lean').write_text((r/'TeslaProtocolEntryProgram2142.lean').read_text().replace('TeslaResonantProtocol','VacuumInertiaProtocol'))
print('Prepared original vacuum/inertial-response assembly, reuse exact protocol constructor')
