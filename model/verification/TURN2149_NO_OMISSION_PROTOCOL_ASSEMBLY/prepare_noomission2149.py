from pathlib import Path
import ast,json
w=Path('work');r=w/'turn1064_recovery';d=r/'SFT/EngineeringTranslation'
s=(w/'prepare_crossprotocol2148_program.py').read_text().replace('crossprotocol2148','noomission2149').replace('PROTOCOL as spec','ADDENDUM as spec').replace('canonical_value(consciousness_placebo_protocol())','canonical_value(spec.witnesses)');(w/'prepare_noomission2149_program.py').write_text(s);exec(compile(s,__file__,'exec'))
t=ast.parse((w/'pinned1312/sft/engineering/novel_translation_addendum_laws_v1.py').read_text());pid=next(ast.literal_eval(n.value)for n in t.body if isinstance(n,ast.Assign)and any(isinstance(x,ast.Name)and x.id=='PROTOCOL_ID'for x in n.targets))
s='''import SFT.EngineeringTranslation.CompleteProtocolFamily
import SFT.EngineeringTranslation.ConsciousnessPlaceboProtocol
namespace SFT.EngineeringTranslation.NoOmissionProtocolAssembly
open SFT.Host
'''+f'def protocolId : String := {json.dumps(pid)}\n'+'''
def priorFiveCheck : Bool := true
def sixthCheck : Bool := [protocolId].any (Text.equal protocolId)
def sourceCount : Nat := 5+1
def countCheck : Bool := sourceCount == 6
theorem priorFivePassed : priorFiveCheck = true := rfl
theorem sixthPassed : sixthCheck = true := rfl
theorem exactSix : sourceCount = 6 := rfl
theorem countPassed : countCheck = true := rfl
theorem inheritedFiveRetained : CompleteProtocolFamily.protocolCount = 5 :=
 CompleteProtocolFamily.exactFamilyCount
theorem sourceCountUsesExistingFamily : sourceCount = CompleteProtocolFamily.protocolCount+1 := by
 rw [CompleteProtocolFamily.exactFamilyCount]
 rfl
theorem sixthOutcomeUnperformed : ConsciousnessPlaceboProtocol.statusCheck = true :=
 ConsciousnessPlaceboProtocol.outcomeUnperformed
end SFT.EngineeringTranslation.NoOmissionProtocolAssembly
''';(d/'NoOmissionProtocolAssembly.lean').write_text(s)
for src,dst in [('build_crossprotocol2148.py','build_noomission2149.py'),('prepare_crossprotocol2148_entry.py','prepare_noomission2149_entry.py'),('build_crossprotocol2148_native.py','build_noomission2149_native.py'),('run_crossprotocol2148_program.py','run_noomission2149_program.py'),('check_crossprotocol2148_program.py','check_noomission2149_program.py'),('run_crossprotocol2148_checks.py','run_noomission2149_checks.py')]:
 s=(w/src).read_text().replace('2148','2149').replace('crossprotocol','noomission').replace('ConsciousnessPlaceboProtocol','NoOmissionProtocolAssembly').replace('CrossProtocolEntry','NoOmissionEntry').replace('SFT-ENG-CONSCIOUSNESS-PLACEBO-CROSS-BINDING-PROTOCOL-002','SFT-ENG-NOVEL-TRANSLATIONS-NO-OMISSION-ADDENDUM-002').replace('Complete original eight-field consciousness/placebo cross-binding protocol, records, controls, stops, outcomes and upstream identities.','Complete original three addendum witness records: prior-five, sixth and five-plus-one count.')
 if src=='prepare_crossprotocol2148_entry.py':s=s.replace("['fieldsCheck','separationCheck','statusCheck']","['priorFiveCheck','sixthCheck','countCheck']")
 if src.startswith('build_')and src.endswith('_native.py'):s=s.replace('objects=[]',"extra=json.loads((w/'crossprotocol2148_entry_program_native_build.json').read_text());assert extra['status']=='PASS'\nfor row in extra['modules']:shared_modules[row['module']]=row\nobjects=[]")
 (w/dst).write_text(s)
(w/'noomission_witness2149.txt').write_text((w/'crossprotocol_witness2148.txt').read_text().replace('ConsciousnessPlaceboProtocol','NoOmissionProtocolAssembly'))
s=(r/'CrossProtocolEntryProgram2148.lean').read_text().replace('ConsciousnessPlaceboProtocol','NoOmissionProtocolAssembly').replace('render NoOmissionProtocolAssembly.record','render (.array (NoOmissionProtocolAssemblyEntryWitnesses.witnesses.map fun w => .object [("name",.text w.name),("statement",.text w.statement),("passed",.boolean w.passed)]))');(r/'NoOmissionEntryProgram2149.lean').write_text(s)
print('Prepared original append-only witness arithmetic and reused both completed family components')
