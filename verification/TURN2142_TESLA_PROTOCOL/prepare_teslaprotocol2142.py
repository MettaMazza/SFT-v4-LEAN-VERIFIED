from pathlib import Path
import ast,json
w=Path('work');r=w/'turn1064_recovery';d=r/'SFT/EngineeringTranslation';d.mkdir(exist_ok=True)
tree=ast.parse((w/'pinned1312/sft/engineering/novel_translation_laws_v1.py').read_text())
common=next(ast.literal_eval(n.value)for n in tree.body if isinstance(n,ast.Assign)and any(isinstance(t,ast.Name)and t.id=='COMMON_FIELDS' for t in n.targets))
args=next(n for n in tree.body if isinstance(n,ast.FunctionDef)and n.name=='tesla_protocol').body[0].value.args
name,up,domain,controls,stops=map(ast.literal_eval,args)
L=lambda xs:'['+', '.join(json.dumps(x)for x in xs)+']'
s='''import SFT.Chemistry.SourceExtraction
namespace SFT.EngineeringTranslation.NovelProtocolRecord
open SFT.Host SFT.Host.Canonical
'''
s+=f'def commonFields : List String := {L(common)}\n'
s+='''def resultClasses : List String := ["favourable", "adverse", "absent", "unresolved"]
def outcomeStatus : String := "unperformed-until-a-source-custodied-apparatus-run-is-attached"
structure Record where
 protocol : String
 upstreamReceiptSlots : List String
 requiredFields : List String
 controls : List String
 stopConditions : List String
 resultClasses : List String
 outcomeStatus : String
 lawSelectionByOutcome : Bool

def protocolRecord (name : String) (upstream domain controls stops : List String) : Record :=
 ⟨name,upstream,commonFields ++ domain,controls,stops,resultClasses,outcomeStatus,false⟩
def asValue (r : Record) : Value := .object [
 ("protocol",.text r.protocol),
 ("upstream_receipt_slots",.array (r.upstreamReceiptSlots.map Value.text)),
 ("required_fields",.array (r.requiredFields.map Value.text)),
 ("controls",.array (r.controls.map Value.text)),
 ("stop_conditions",.array (r.stopConditions.map Value.text)),
 ("result_classes",.array (r.resultClasses.map Value.text)),
 ("outcome_status",.text r.outcomeStatus),
 ("law_selection_by_outcome",.boolean r.lawSelectionByOutcome)]
theorem commonFieldCount : commonFields.length = 12 := rfl
theorem commonFieldsDistinct : SFT.Chemistry.SourceExtraction.unique commonFields = true := rfl
'''
for field,rhs in [('protocol','name'),('upstreamReceiptSlots','upstream'),('requiredFields','commonFields ++ domain'),('controls','controls'),('stopConditions','stops'),('resultClasses','resultClasses'),('outcomeStatus','outcomeStatus'),('lawSelectionByOutcome','false')]:
 s+=f'theorem {field}Preserved (name : String) (upstream domain controls stops : List String) :\n (protocolRecord name upstream domain controls stops).{field} = {rhs} := rfl\n'
s+='end SFT.EngineeringTranslation.NovelProtocolRecord\n';(d/'NovelProtocolRecord.lean').write_text(s)
s='''import SFT.EngineeringTranslation.NovelProtocolRecord
namespace SFT.EngineeringTranslation.TeslaResonantProtocol
open SFT.Host SFT.Host.Canonical NovelProtocolRecord
'''
for key,value in [('upstream',up),('domainFields',domain),('controls',controls),('stops',stops)]:s+=f'def {key} : List String := {L(value)}\n'
s+=f'def protocol : Record := protocolRecord {json.dumps(name)} upstream domainFields controls stops\n'
s+='''def record : Value := asValue protocol
def fieldsCheck : Bool := SFT.Chemistry.SourceExtraction.unique protocol.requiredFields
def controlsCheck : Bool := protocol.controls.length == 6
def statusCheck : Bool := Text.isPrefix (Text.chars "unperformed" |>.map Char.toUInt8) (Text.chars protocol.outcomeStatus |>.map Char.toUInt8)
theorem requiredFieldsCount : protocol.requiredFields.length = 16 := rfl
theorem requiredFieldsDistinct : fieldsCheck = true := rfl
theorem controlsCount : protocol.controls.length = 6 := rfl
theorem stopsCount : protocol.stopConditions.length = 5 := rfl
theorem upstreamCount : protocol.upstreamReceiptSlots.length = 2 := rfl
theorem classesPreserved : protocol.resultClasses = ["favourable","adverse","absent","unresolved"] := rfl
theorem outcomeUnperformed : statusCheck = true := rfl
theorem noOutcomeSelection : protocol.lawSelectionByOutcome = false := rfl
theorem originalControls : controlsCheck = true := rfl
end SFT.EngineeringTranslation.TeslaResonantProtocol
'''
s=s.replace('(Text.chars "unperformed" |>.map Char.toUInt8) (Text.chars protocol.outcomeStatus |>.map Char.toUInt8)','"unperformed".toUTF8.data.toList protocol.outcomeStatus.toUTF8.data.toList')
(d/'TeslaResonantProtocol.lean').write_text(s)
s=(w/'build_socialfamily2141_source.py').read_text().replace('2141','2142').replace('socialfamily','teslaprotocol').replace('SocialCollectiveSystems','EngineeringTranslation').replace("['ExactSocialFamilySource']","['NovelProtocolRecord','TeslaResonantProtocol']")
(w/'build_teslaprotocol2142.py').write_text(s)
s=(w/'prepare_cycle2140_entry.py').read_text().replace('2140','2142').replace('cycle','teslaprotocol').replace('DissipativeCycle','TeslaResonantProtocol').replace('SocialCollectiveSystems','EngineeringTranslation').replace('social_collective','engineering_translation').replace("['cycleCheck','balanceCheck']","['fieldsCheck','controlsCheck','statusCheck']").replace("['teslaprotocolCheck','balanceCheck']","['fieldsCheck','controlsCheck','statusCheck']").replace("['carrier','relation','context','records','enumeration','target','outcomes','extension']","['authority','relation','record','controls','outcomes','safety','measurement','extension']").replace("['TeslaResonantProtocol']","['NovelProtocolRecord','TeslaResonantProtocol']")
(w/'prepare_teslaprotocol2142_entry.py').write_text(s)
(w/'teslaprotocol_witness2142.txt').write_text('''import SFT.EngineeringTranslation.TeslaResonantProtocol
namespace SFT.EngineeringTranslation.TeslaResonantProtocolEntryWitnesses
open TeslaResonantProtocol
structure Witness where
 name : String
 statement : String
 passed : Bool
def witnesses : List Witness := [WITNESS_ROWS]
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.EngineeringTranslation.TeslaResonantProtocolEntryWitnesses
''')
print('Prepared exact eight-field protocol constructor, Tesla assembly and source-bound witness operations')
