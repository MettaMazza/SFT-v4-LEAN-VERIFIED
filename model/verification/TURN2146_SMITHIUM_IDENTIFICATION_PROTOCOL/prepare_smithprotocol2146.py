from pathlib import Path
import ast,json,hashlib
w=Path('work');r=w/'turn1064_recovery';d=r/'SFT/EngineeringTranslation';m=json.load(open(w/'smithprotocol2146_program_manifest.json'))
for a in m['artifacts']:assert 'sha256:'+hashlib.sha256((w/'pinned1312'/a['path']).read_bytes()).hexdigest()==a['content_hash']
t=ast.parse((w/'pinned1312/sft/engineering/novel_translation_laws_v1.py').read_text());args=next(n for n in t.body if isinstance(n,ast.FunctionDef)and n.name=='smithium_protocol').body[0].value.args
name,up,domain,controls,stops=map(ast.literal_eval,args);L=lambda xs:'['+', '.join(json.dumps(x)for x in xs)+']'
s='''import SFT.EngineeringTranslation.NovelProtocolRecord
import SFT.Chemistry.SmithiumSynthesisConservation
import SFT.Chemistry.SmithiumJointDetection
namespace SFT.EngineeringTranslation.SmithiumIdentificationProtocol
open SFT.Host SFT.Host.Canonical NovelProtocolRecord
'''
for key,value in [('upstream',up),('domainFields',domain),('controls',controls),('stops',stops)]:s+=f'def {key} : List String := {L(value)}\n'
s+=f'def protocol : Record := protocolRecord {json.dumps(name)} upstream domainFields controls stops\n'
s+='''def record : Value := asValue protocol
def coordinateCheck : Bool := protocol.requiredFields.any (Text.equal "sealed-126-184-310-coordinate")
def identityCheck : Bool := ["mass-and-nuclear-coordinate", "genetically-linked-decay-chain", "ion-oxidation-and-spectroscopic-record"].all (fun x => protocol.requiredFields.any (Text.equal x))
def statusCheck : Bool := Text.isPrefix "unperformed".toUTF8.data.toList protocol.outcomeStatus.toUTF8.data.toList
theorem coordinateRetained : coordinateCheck = true := rfl
theorem jointChannelsRetained : identityCheck = true := rfl
theorem outcomeUnperformed : statusCheck = true := rfl
theorem requiredFieldsCount : protocol.requiredFields.length = 19 := rfl
theorem controlsCount : protocol.controls.length = 6 := rfl
theorem stopsCount : protocol.stopConditions.length = 5 := rfl
theorem upstreamCount : protocol.upstreamReceiptSlots.length = 3 := rfl
theorem classesPreserved : protocol.resultClasses = ["favourable","adverse","absent","unresolved"] := rfl
theorem noOutcomeSelection : protocol.lawSelectionByOutcome = false := rfl
theorem priorJointEvidenceComplete : SFT.Chemistry.SmithiumJointDetection.Complete
 SFT.Chemistry.SmithiumJointDetection.requiredClasses :=
 SFT.Chemistry.SmithiumJointDetection.originalRecordComplete
theorem priorCoordinate : SFT.Chemistry.Smithium.smithiumRecord =
 .ok ⟨126,184,310,[(8,1,2),(5,5,6)],8,[2,3,4,5,6,7,8]⟩ :=
 SFT.Chemistry.SmithiumSynthesisConservation.predecessorCoordinate
end SFT.EngineeringTranslation.SmithiumIdentificationProtocol
''';(d/'SmithiumIdentificationProtocol.lean').write_text(s)
for src,dst in [('build_vacuumprotocol2143.py','build_smithprotocol2146.py'),('prepare_vacuumprotocol2143_entry.py','prepare_smithprotocol2146_entry.py'),('build_vacuumprotocol2143_native.py','build_smithprotocol2146_native.py'),('run_vacuumprotocol2143_program.py','run_smithprotocol2146_program.py'),('check_vacuumprotocol2143_program.py','check_smithprotocol2146_program.py'),('run_vacuumprotocol2143_checks.py','run_smithprotocol2146_checks.py')]:
 s=(w/src).read_text().replace('2143','2146').replace('vacuumprotocol','smithprotocol').replace('VacuumInertiaProtocol','SmithiumIdentificationProtocol').replace('VacuumProtocolEntry','SmithProtocolEntry').replace('SFT-ENG-VACUUM-INERTIA-RESPONSE-PROTOCOL-002','SFT-ENG-SMITHIUM-SYNTHESIS-IDENTIFICATION-PROTOCOL-002').replace('vacuum/inertial-response protocol','Smithium synthesis/identification protocol')
 if src=='prepare_vacuumprotocol2143_entry.py':s=s.replace("['fieldsCheck','controlsCheck','statusCheck']","['coordinateCheck','identityCheck','statusCheck']")
 if src.startswith('build_')and src.endswith('_native.py'):s=s.replace('objects=[]',"extra=json.loads((w/'sectorprotocol2145_entry_program_native_build.json').read_text());assert extra['status']=='PASS'\nfor row in extra['modules']:shared_modules[row['module']]=row\nobjects=[]")
 (w/dst).write_text(s)
(w/'smithprotocol_witness2146.txt').write_text((w/'vacuumprotocol_witness2143.txt').read_text().replace('VacuumInertiaProtocol','SmithiumIdentificationProtocol'))
(r/'SmithProtocolEntryProgram2146.lean').write_text((r/'VacuumProtocolEntryProgram2143.lean').read_text().replace('VacuumInertiaProtocol','SmithiumIdentificationProtocol'))
print('Prepared original Smithium protocol and direct reuse of its established derivation')
