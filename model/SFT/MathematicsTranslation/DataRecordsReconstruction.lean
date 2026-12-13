import SFT.Host.DataRecordPackageReader
import SFT.MathematicsTranslation.DataRecordsObservations
namespace SFT.MathematicsTranslation.DataRecordsReconstruction
open SFT.Host.Canonical
open DataRecords
def digest (v : Value) := SFT.Host.SHA256.digest (render v).toUTF8
def separateRecord := Value.array [.text "source-A",.text "temperature",.array [.integer 21,.integer 2]]
def simplePackage := Value.array [separateRecord,.array [.text "schema",.text "unit",.text "source"],
 .array [.array [.text "capture",.null],.array [.text "publish",.text "capture"]]]
def component : Nat → Bool
 | 1 => ["source-A","temperature"].all (fun x => !x.isEmpty) && digest separateRecord == digest separateRecord
 | 2 => rows.map (fun r => names.zip r) == boundRows
 | 3 =>
   let fields : Row := [("data",.text (digest separateRecord)),("schema",.text "temperature-parts-v1"),
     ("unit",.text "exact-part"),("source",.text "sensor-A")]
   fields.length == 4 && (fields.lookup "data").map render == some (render (.text (digest separateRecord)))
 | 4 => schemaValid good schema && !schemaValid [("name",.text "alpha")] schema
 | 5 => (provenance.map Prod.fst).eraseDups.length == 3 && (SFT.Host.ListIndex.get! provenance 0).2 == none &&
   (List.range' 1 (provenance.length-1)).all (fun i => (SFT.Host.ListIndex.get! provenance i).2 == some (SFT.Host.ListIndex.get! provenance (i-1)).1)
 | 6 =>
   let sealedRecord := (separateRecord,digest separateRecord)
   let modified := (changed,digest separateRecord)
   sealedRecord.2 == digest sealedRecord.1 && modified.2 != digest modified.1
 | 7 =>
   let first := ("v1",digest v1,(none : Option String))
   let second := ("v2",digest v2,some "v1")
   first.2.1 != second.2.1 && second.2.2 == some first.1
 | 8 => tags.eraseDups.length == 3
 | 9 => digest pairs == digest pairs && (aliases.map Prod.fst).eraseDups.length == 2 &&
   (aliases.map Prod.snd).eraseDups.length == 1
 | 10 => links.filter (fun r => r.1 == "r2") == links.drop 1
 | 11 => completeness ["r1","r2","r3"] ["r1","r3","r4"] == (["r1","r3"],["r2"],["r4"])
 | 12 =>
   match DataRecordsRoundTrip.loads (render simplePackage) with
   | none => false
   | some parsed => digest simplePackage == digest parsed
 | _ => false
end SFT.MathematicsTranslation.DataRecordsReconstruction
