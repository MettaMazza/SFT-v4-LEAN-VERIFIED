from pathlib import Path
import ast,json
w=Path('work');r=w/'turn1064_recovery';d=r/'SFT/EngineeringTranslation'
s=(w/'prepare_teslaprotocol2142_program.py').read_text();s=s[s.index('s=Path('):];s=s.replace("exec(compile(s,__file__,'exec'))", "s=s.replace('TESLA as spec','VACUUM_BEAT as spec').replace('tesla_protocol','vacuum_beat_protocol').replace('teslaprotocol2142','beatprotocol2144');exec(compile(s,__file__,'exec'))");exec(s)
(d/'PositiveProtocolLedger.lean').write_text('''import SFT.Physics.VacuumCycle
namespace SFT.EngineeringTranslation.PositiveProtocolLedger
open SFT.Physics.LeptonIntervals
open SFT.Physics.FoldFirstReturn (Input)
def positive : Input → Bool
 | .nonFraction => false
 | .fraction q => zero.blt q
def fraction : Input → Rat
 | .nonFraction => zero
 | .fraction q => q
def sum (xs : List Input) : Rat := xs.foldl (fun a x => add a (fraction x)) zero
def same (a b : Rat) : Bool := !a.blt b && !b.blt a
def exactLedger (input : Input) (carriers : List Input) : Bool :=
 if !positive input then false
 else if carriers.isEmpty || !(carriers.all positive) then false
 else same (sum carriers) (fraction input)
theorem nonFractionInputRejected (carriers : List Input) : exactLedger .nonFraction carriers = false := rfl
theorem nonpositiveInputRejected (input : Input) (carriers : List Input) (h : positive input = false) :
 exactLedger input carriers = false := by unfold exactLedger; rw [h]; rfl
theorem emptyCarriersRejected (input : Input) : exactLedger input [] = false := by
 unfold exactLedger
 cases positive input <;> rfl
theorem invalidCarriersRejected (input : Input) (carriers : List Input) (h : carriers.all positive = false) :
 exactLedger input carriers = false := by
 unfold exactLedger
 rw [h]
 cases positive input <;> cases carriers <;> rfl
theorem acceptedDomain (input : Input) (carriers : List Input)
 (hi : positive input = true) (hne : carriers.isEmpty = false) (hc : carriers.all positive = true) :
 exactLedger input carriers = same (sum carriers) (fraction input) := by
 unfold exactLedger
 rw [hi,hne,hc]
 rfl
end SFT.EngineeringTranslation.PositiveProtocolLedger
''')
t=ast.parse((w/'pinned1312/sft/engineering/novel_translation_laws_v1.py').read_text());args=next(n for n in t.body if isinstance(n,ast.FunctionDef)and n.name=='vacuum_beat_protocol').body[0].value.args
name,up,domain,controls,stops=map(ast.literal_eval,args);L=lambda xs:'['+', '.join(json.dumps(x)for x in xs)+']'
s='''import SFT.EngineeringTranslation.NovelProtocolRecord
import SFT.EngineeringTranslation.PositiveProtocolLedger
namespace SFT.EngineeringTranslation.VacuumBeatProtocol
open SFT.Host SFT.Host.Canonical NovelProtocolRecord PositiveProtocolLedger
open SFT.Physics.LeptonIntervals
'''
for key,value in [('upstream',up),('domainFields',domain),('controls',controls),('stops',stops)]:s+=f'def {key} : List String := {L(value)}\n'
s+=f'def protocol : Record := protocolRecord {json.dumps(name)} upstream domainFields controls stops\n'
s+='''def record : Value := asValue protocol
def third : Rat := ⟨1,3,by decide,by decide⟩
def sixth : Rat := ⟨1,6,by decide,by decide⟩
def outwardCheck : Bool := exactLedger (.fraction half) [.fraction third,.fraction sixth]
def restorationCheck : Bool := exactLedger (.fraction half) [.fraction third,.fraction sixth]
def stopCheck : Bool := protocol.stopConditions.any (Text.equal "net-gain-claim-with-open-ledger")
theorem sourceRecomposition : add third sixth = half := SFT.Physics.VacuumBeat.sourceRecomposition
theorem returnedCycle : SFT.Physics.VacuumCycle.completeReturnedCycle = .ok
 ⟨⟨half,third,sixth⟩,sixth,half,[]⟩ := SFT.Physics.VacuumCycle.sourceAssembly
theorem outwardLedger : outwardCheck = true := rfl
theorem restorationLedger : restorationCheck = true := rfl
theorem openLedgerStop : stopCheck = true := rfl
theorem requiredFieldsCount : protocol.requiredFields.length = 18 := rfl
theorem controlsCount : protocol.controls.length = 5 := rfl
theorem stopsCount : protocol.stopConditions.length = 5 := rfl
theorem upstreamCount : protocol.upstreamReceiptSlots.length = 3 := rfl
theorem classesPreserved : protocol.resultClasses = ["favourable","adverse","absent","unresolved"] := rfl
theorem noOutcomeSelection : protocol.lawSelectionByOutcome = false := rfl
end SFT.EngineeringTranslation.VacuumBeatProtocol
''';(d/'VacuumBeatProtocol.lean').write_text(s)
for src,dst in [('build_vacuumprotocol2143.py','build_beatprotocol2144.py'),('prepare_vacuumprotocol2143_entry.py','prepare_beatprotocol2144_entry.py'),('build_vacuumprotocol2143_native.py','build_beatprotocol2144_native.py'),('run_vacuumprotocol2143_program.py','run_beatprotocol2144_program.py'),('check_vacuumprotocol2143_program.py','check_beatprotocol2144_program.py'),('run_vacuumprotocol2143_checks.py','run_beatprotocol2144_checks.py')]:
 s=(w/src).read_text().replace('2143','2144').replace('vacuumprotocol','beatprotocol').replace('VacuumInertiaProtocol','VacuumBeatProtocol').replace('VacuumProtocolEntry','BeatProtocolEntry').replace('SFT-ENG-VACUUM-INERTIA-RESPONSE-PROTOCOL-002','SFT-ENG-VACUUM-BEAT-RESTORATION-PROTOCOL-002').replace('vacuum/inertial-response protocol','vacuum-beat protocol')
 if src=='build_vacuumprotocol2143.py':s=s.replace("['VacuumBeatProtocol']","['PositiveProtocolLedger','VacuumBeatProtocol']")
 if src=='prepare_vacuumprotocol2143_entry.py':s=s.replace("['VacuumBeatProtocol']","['PositiveProtocolLedger','VacuumBeatProtocol']").replace("['fieldsCheck','controlsCheck','statusCheck']","['outwardCheck','restorationCheck','stopCheck']")
 if src.startswith('build_')and src.endswith('_native.py'):s=s.replace('objects=[]',"extra=json.loads((w/'vacuumprotocol2143_entry_program_native_build.json').read_text());assert extra['status']=='PASS'\nfor row in extra['modules']:shared_modules[row['module']]=row\nobjects=[]")
 (w/dst).write_text(s)
(w/'beatprotocol_witness2144.txt').write_text((w/'vacuumprotocol_witness2143.txt').read_text().replace('VacuumInertiaProtocol','VacuumBeatProtocol'))
(r/'BeatProtocolEntryProgram2144.lean').write_text((r/'VacuumProtocolEntryProgram2143.lean').read_text().replace('VacuumInertiaProtocol','VacuumBeatProtocol'))
print('Prepared exact positive ledger guards and reused source beat/restoration proofs')
