from pathlib import Path
import ast,json
w=Path('work');r=w/'turn1064_recovery';d=r/'SFT/EngineeringTranslation'
s=(w/'prepare_teslaprotocol2142_program.py').read_text();s=s[s.index('s=Path('):];s=s.replace("exec(compile(s,__file__,'exec'))", "s=s.replace('TESLA as spec','SECTOR as spec').replace('tesla_protocol','sector_protocol').replace('teslaprotocol2142','sectorprotocol2145');exec(compile(s,__file__,'exec'))");exec(s)
t=ast.parse((w/'pinned1312/sft/engineering/novel_translation_laws_v1.py').read_text());fn=next(n for n in t.body if isinstance(n,ast.FunctionDef)and n.name=='sector_protocol');args=next(n.value.args for n in fn.body if isinstance(n,ast.Assign)and any(isinstance(x,ast.Name)and x.id=='record'for x in n.targets));name,up,domain,controls,stops=map(ast.literal_eval,args);L=lambda xs:'['+', '.join(json.dumps(x)for x in xs)+']'
s='''import SFT.EngineeringTranslation.NovelProtocolRecord
import SFT.Physics.NewSectorPhenotype
namespace SFT.EngineeringTranslation.SectorDetectionProtocol
open SFT.Host SFT.Host.Canonical NovelProtocolRecord
open SFT.Physics.NewSectorPhenotype
'''
for key,value in [('upstream',up),('domainFields',domain),('controls',controls),('stops',stops)]:s+=f'def {key} : List String := {L(value)}\n'
s+=f'def protocol : Record := protocolRecord {json.dumps(name)} upstream domainFields controls stops\n'
s+='''structure Signature where
 sector : Nat
 chargeLabels : Nat
 mediators : Nat
 coupling : Rat
def signature (p : NewSector) : Signature :=
 ⟨number p,number p,number p*number p-1,fraction (number p-1) p⟩
def signatureValue (s : Signature) : Value := .object [
 ("sector",.integer (.ofNat s.sector)),("charge_labels",.integer (.ofNat s.chargeLabels)),
 ("mediators",.integer (.ofNat s.mediators)),("coupling",.object [
 ("numerator",.integer s.coupling.num),("denominator",.integer (.ofNat s.coupling.den))])]
def signatures : List Signature := [NewSector.penta,.hepta].map signature
def record : Value := match asValue protocol with
 | .object fs => .object (fs ++ [("sealed_signatures",.array (signatures.map signatureValue))])
 | .text _ | .integer _ | .boolean _ | .array _ | .null => .null
def fiveCheck : Bool := Text.equal (render (signatureValue (signature .penta)))
 (render (signatureValue ⟨5,5,24,⟨4,5,by decide,by decide⟩⟩))
def sevenCheck : Bool := Text.equal (render (signatureValue (signature .hepta)))
 (render (signatureValue ⟨7,7,48,⟨6,7,by decide,by decide⟩⟩))
def blindCheck : Bool := protocol.stopConditions.any (Text.equal "unblinded-before-freeze")
theorem pentaSignature : signature .penta = ⟨5,5,24,⟨4,5,by decide,by decide⟩⟩ := rfl
theorem heptaSignature : signature .hepta = ⟨7,7,48,⟨6,7,by decide,by decide⟩⟩ := rfl
theorem priorPhenotype (p : NewSector) : (phenotype p).map (fun row =>
 (row.sector,row.colours,row.mediators,row.coupling)) = .ok
 ((signature p).sector,(signature p).chargeLabels,(signature p).mediators,(signature p).coupling) := by
 cases p <;> rfl
theorem fivePassed : fiveCheck = true := rfl
theorem sevenPassed : sevenCheck = true := rfl
theorem blindStopPassed : blindCheck = true := rfl
theorem signatureCount : signatures.length = 2 := rfl
theorem requiredFieldsCount : protocol.requiredFields.length = 18 := rfl
theorem controlsCount : protocol.controls.length = 6 := rfl
theorem stopsCount : protocol.stopConditions.length = 5 := rfl
theorem upstreamCount : protocol.upstreamReceiptSlots.length = 4 := rfl
theorem noOutcomeSelection : protocol.lawSelectionByOutcome = false := rfl
end SFT.EngineeringTranslation.SectorDetectionProtocol
''';(d/'SectorDetectionProtocol.lean').write_text(s)
for src,dst in [('build_vacuumprotocol2143.py','build_sectorprotocol2145.py'),('prepare_vacuumprotocol2143_entry.py','prepare_sectorprotocol2145_entry.py'),('build_vacuumprotocol2143_native.py','build_sectorprotocol2145_native.py'),('run_vacuumprotocol2143_program.py','run_sectorprotocol2145_program.py'),('check_vacuumprotocol2143_program.py','check_sectorprotocol2145_program.py'),('run_vacuumprotocol2143_checks.py','run_sectorprotocol2145_checks.py')]:
 s=(w/src).read_text().replace('2143','2145').replace('vacuumprotocol','sectorprotocol').replace('VacuumInertiaProtocol','SectorDetectionProtocol').replace('VacuumProtocolEntry','SectorProtocolEntry').replace('SFT-ENG-VACUUM-INERTIA-RESPONSE-PROTOCOL-002','SFT-ENG-SECTOR-FIVE-SEVEN-DETECTION-PROTOCOL-002').replace('eight-field vacuum/inertial-response protocol','nine-field sector detection protocol')
 if src=='prepare_vacuumprotocol2143_entry.py':s=s.replace("['fieldsCheck','controlsCheck','statusCheck']","['fiveCheck','sevenCheck','blindCheck']")
 if src.startswith('build_')and src.endswith('_native.py'):s=s.replace('objects=[]',"extra=json.loads((w/'beatprotocol2144_entry_program_native_build.json').read_text());assert extra['status']=='PASS'\nfor row in extra['modules']:shared_modules[row['module']]=row\nobjects=[]")
 (w/dst).write_text(s)
(w/'sectorprotocol_witness2145.txt').write_text((w/'vacuumprotocol_witness2143.txt').read_text().replace('VacuumInertiaProtocol','SectorDetectionProtocol'))
(r/'SectorProtocolEntryProgram2145.lean').write_text((r/'VacuumProtocolEntryProgram2143.lean').read_text().replace('VacuumInertiaProtocol','SectorDetectionProtocol'))
print('Prepared source sector signatures from existing penta/hepta structure')
