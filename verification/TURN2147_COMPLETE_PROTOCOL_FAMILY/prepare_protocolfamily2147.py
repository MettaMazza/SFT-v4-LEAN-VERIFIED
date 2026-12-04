from pathlib import Path
import ast,json
w=Path('work');r=w/'turn1064_recovery';d=r/'SFT/EngineeringTranslation'
s=(w/'prepare_teslaprotocol2142_program.py').read_text();s=s[s.index('s=Path('):];s=s.replace("exec(compile(s,__file__,'exec'))", "s=s.replace('TESLA as spec','COMPLETE as spec').replace('tesla_protocol','family_completeness').replace('teslaprotocol2142','protocolfamily2147');exec(compile(s,__file__,'exec'))");exec(s)
s='''import SFT.EngineeringTranslation.TeslaResonantProtocol
import SFT.EngineeringTranslation.VacuumInertiaProtocol
import SFT.EngineeringTranslation.VacuumBeatProtocol
import SFT.EngineeringTranslation.SectorDetectionProtocol
import SFT.EngineeringTranslation.SmithiumIdentificationProtocol
namespace SFT.EngineeringTranslation.CompleteProtocolFamily
open SFT.Host SFT.Host.Canonical NovelProtocolRecord
def records : List Record := [TeslaResonantProtocol.protocol,VacuumInertiaProtocol.protocol,
 VacuumBeatProtocol.protocol,SectorDetectionProtocol.protocol,SmithiumIdentificationProtocol.protocol]
def protocolCount : Nat := records.length
def protocols : List String := records.map Record.protocol
def distinctProtocols : List String := protocols.foldl
 (fun seen name => if seen.any (Text.equal name) then seen else seen ++ [name]) []
def allCommonFields : Bool := records.all (fun r => commonFields.all (fun f => r.requiredFields.any (Text.equal f)))
def allResultClasses : Bool := records.all (fun r => Text.equal
 (render (.array (r.resultClasses.map Value.text))) (render (.array (resultClasses.map Value.text))))
def allUnperformed : Bool := records.all (fun r => Text.isPrefix "unperformed".toUTF8.data.toList r.outcomeStatus.toUTF8.data.toList)
def allForbidOutcomeSelection : Bool := records.all (fun r => !r.lawSelectionByOutcome)
def record : Value := .object [
 ("protocol_count",.integer (.ofNat protocolCount)),("protocols",.array (protocols.map Value.text)),
 ("all_common_fields",.boolean allCommonFields),("all_result_classes",.boolean allResultClasses),
 ("all_unperformed",.boolean allUnperformed),("all_forbid_outcome_selection",.boolean allForbidOutcomeSelection)]
def countCheck : Bool := protocolCount == 5 && distinctProtocols.length == 5
def commonCheck : Bool := allCommonFields
def outcomesCheck : Bool := allResultClasses
def boundaryCheck : Bool := allUnperformed && allForbidOutcomeSelection
theorem exactFamilyCount : protocolCount = 5 := rfl
theorem exactDistinctCount : distinctProtocols.length = 5 := rfl
theorem originalCountWitness : countCheck = true := rfl
theorem everyCommonFieldRetained : allCommonFields = true := rfl
theorem everyOutcomeClassRetained : allResultClasses = true := rfl
theorem everyStatusUnperformed : allUnperformed = true := rfl
theorem noOutcomeSelectsLaw : allForbidOutcomeSelection = true := rfl
theorem originalBoundaryWitness : boundaryCheck = true := rfl
end SFT.EngineeringTranslation.CompleteProtocolFamily
''';(d/'CompleteProtocolFamily.lean').write_text(s)
for src,dst in [('build_vacuumprotocol2143.py','build_protocolfamily2147.py'),('prepare_vacuumprotocol2143_entry.py','prepare_protocolfamily2147_entry.py'),('build_vacuumprotocol2143_native.py','build_protocolfamily2147_native.py'),('run_vacuumprotocol2143_program.py','run_protocolfamily2147_program.py'),('check_vacuumprotocol2143_program.py','check_protocolfamily2147_program.py'),('run_vacuumprotocol2143_checks.py','run_protocolfamily2147_checks.py')]:
 s=(w/src).read_text().replace('2143','2147').replace('vacuumprotocol','protocolfamily').replace('VacuumInertiaProtocol','CompleteProtocolFamily').replace('VacuumProtocolEntry','ProtocolFamilyEntry').replace('SFT-ENG-VACUUM-INERTIA-RESPONSE-PROTOCOL-002','SFT-ENG-NOVEL-TRANSLATIONS-COMPLETE-FAMILY-002').replace('eight-field vacuum/inertial-response protocol','six-field complete five-protocol family')
 if src=='prepare_vacuumprotocol2143_entry.py':s=s.replace("['fieldsCheck','controlsCheck','statusCheck']","['countCheck','commonCheck','outcomesCheck','boundaryCheck']")
 if src.startswith('build_')and src.endswith('_native.py'):s=s.replace('objects=[]',"for receipt_name in ['vacuumprotocol2143_entry_program_native_build.json','beatprotocol2144_entry_program_native_build.json','sectorprotocol2145_entry_program_native_build.json','smithprotocol2146_entry_program_native_build.json']:\n extra=json.loads((w/receipt_name).read_text());assert extra['status']=='PASS'\n for row in extra['modules']:shared_modules[row['module']]=row\nobjects=[]")
 (w/dst).write_text(s)
(w/'protocolfamily_witness2147.txt').write_text((w/'vacuumprotocol_witness2143.txt').read_text().replace('VacuumInertiaProtocol','CompleteProtocolFamily'))
(r/'ProtocolFamilyEntryProgram2147.lean').write_text((r/'VacuumProtocolEntryProgram2143.lean').read_text().replace('VacuumInertiaProtocol','CompleteProtocolFamily'))
print('Prepared complete source family, directly reusing all five records')
