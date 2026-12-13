import SFT.Host.ListIndex
import SFT.Host.Canonical
import Lean.Data.Json

set_option backward.match.sparseCases false

namespace SFT.MathematicsTranslation.DataRecords
open SFT.Host.Canonical
abbrev Row := List (String × Value)
def dataItem (source field : String) (v : Value) : Except String Value :=
 if source.isEmpty || field.isEmpty then .error "data identity requires source and field"
 else .ok (.array [.text source,.text field,v])
def exactValue := Value.array [.integer 21,.integer 2]
def record := Value.array [.text "source-A",.text "temperature",exactValue]
def relation (schema : List String) (rows : List (List String)) : Except String (List (List (String × String))) :=
 if schema.isEmpty || schema.eraseDups.length != schema.length then .error "schema fields must be complete and unique"
 else if rows.any (fun r => r.length != schema.length) then .error "every row must instantiate the complete schema"
 else .ok (rows.map schema.zip)
def metadata (v : Value) (schema unit source : String) : Row :=
 [("record_identity",.text (identity v)),("schema",.text schema),("unit",.text unit),("source",.text source)]
inductive FieldType where | string | integer deriving BEq
def typed : Value → FieldType → Bool
 | .text _, .string | .integer _, .integer | .boolean _, .integer => true
 | _,_ => false
def schemaValid (r : Row) (s : List (String × FieldType)) :=
 (r.map Prod.fst).all (fun k => (s.lookup k).isSome) &&
 s.all fun (k,t) => (r.lookup k).any (typed · t)
abbrev Chain := List (String × Option String)
def provenance : Chain := [("capture",none),("normalize",some "capture"),("publish",some "normalize")]
def contiguous (xs : Chain) :=
 !xs.isEmpty && (xs.map Prod.fst).eraseDups.length == xs.length &&
 (xs.head?.map Prod.snd == some none) && (xs.zip xs.tail).all fun (a,b) => b.2 == some a.1
def integrityRecord (v : Value) := (v,identity v)
def integrityPasses (r : Value × String) := r.2 == identity r.1
def version (name : String) (v : Value) (parent : Option String) := (name,identity v,parent)
def completeness (expected observed : List String) :=
 (expected.filter observed.contains,expected.filter (fun x => !observed.contains x),observed.filter (fun x => !expected.contains x))
def schema := [("name",FieldType.string),("count",FieldType.integer)]
def good : Row := [("name",.text "alpha"),("count",.integer 3)]
def rows := [["a","A"],["b","B"]]
def names := ["symbol","label"]
def boundRows := [[("symbol","a"),("label","A")],[("symbol","b"),("label","B")]]
def changed := Value.array [.text "source-A",.text "temperature",exactValue,.text "changed"]
def v1 := Value.array [.text "a"]
def v2 := Value.array [.text "a",.text "b"]
def tags := [("absence","0"),("missing","expected-row"),("unknown","retained-row")]
def links := [("r1","s1","exact"),("r2","s2","possible"),("r2","s3","possible")]
def aliases := [("A","a"),("alpha","a")]
def pairs := Value.array [.text "a",.integer 1]
def recordMeta := metadata record "temperature-parts-v1" "exact-part" "sensor-A"
def chainValue := Value.array (provenance.map fun (k,p) => .object [("id",.text k),("parent",p.elim .null Value.text)])
def custody := Value.array [record,.object recordMeta,chainValue]
def observation : Nat → Bool
 | 1 => ((dataItem "source-A" "temperature" exactValue).toOption.map render == some (render record)) && identity record == identity record
 | 2 => (relation names rows).toOption == some boundRows
 | 3 => ((recordMeta.lookup "record_identity").map render == some (render (.text (identity record)))) && recordMeta.length == 4
 | 4 => schemaValid good schema && !schemaValid [("name",.text "alpha")] schema
 | 5 => contiguous provenance && !contiguous [(SFT.Host.ListIndex.get! provenance 0),(SFT.Host.ListIndex.get! provenance 2)]
 | 6 => integrityPasses (integrityRecord record) && !integrityPasses (changed,identity record)
 | 7 => (version "v2" v2 (some "v1")).2.2 == some "v1" && (version "v1" v1 none).2.1 != (version "v2" v2 (some "v1")).2.1
 | 8 => tags.eraseDups.length == 3
 | 9 => identity pairs == identity pairs && aliases.lookup "A" == aliases.lookup "alpha"
 | 10 => links.filter (fun t => t.1 == "r2") == [("r2","s2","possible"),("r2","s3","possible")]
 | 11 => completeness ["r1","r2","r3"] ["r1","r3","r4"] == (["r1","r3"],["r2"],["r4"])
 | 12 => identity custody == identity custody
 | _ => false
end SFT.MathematicsTranslation.DataRecords
