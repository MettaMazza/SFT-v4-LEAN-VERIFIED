import SFT.Chemistry.MolecularBondAngleSource
import SFT.Chemistry.CanonicalExecutionChunks
namespace SFT.Chemistry.ValidationVectorV2Source
open SFT.Host SFT.Host.Canonical
abbrev field := MolecularBondAngleSource.field
abbrev get := MolecularBondAngleSource.get
abbrev text := MolecularBondAngleSource.text
abbrev sameValue := MolecularBondAngleSource.sameValue
abbrev array := SFT.Physics.RunningConvergenceMeasurement.array
def object : Value → Except String (List (String × Value))
 | .object xs => .ok xs
 | .null => .error "expected object"
 | .boolean _ => .error "expected object"
 | .integer _ => .error "expected object"
 | .text _ => .error "expected object"
 | .array _ => .error "expected object"
def truthy : Value → Bool
 | .null => false
 | .boolean b => b
 | .integer n => !(decide (n=0))
 | .text s => !s.isEmpty
 | .array xs => !xs.isEmpty
 | .object xs => !xs.isEmpty
def fileHash (bytes : ByteArray) : String := Text.append "sha256:" (SHA256Chunks.digest bytes)
def loadVector (bytes : ByteArray) (registry vector : Value) : Except String Value := do
 let expectedFile ← field registry "evidence_vector_file_hash"
 if !sameValue (.text (fileHash bytes)) expectedFile then throw "Chemistry VALID vector file changed"
 let xs ← object vector
 let identity ← field vector "complete_vector_identity"
 let body := .object (xs.filter fun p => !Text.equal p.1 "complete_vector_identity")
 let registered ← field registry "evidence_vector_identity"
 if !sameValue (.text (CanonicalExecutionChunks.identity body)) identity || !sameValue identity registered then
  throw "Chemistry VALID vector identity changed"
 pure vector
def strings (v : Value) : Except String (List String) := do (← array v).mapM text
def indexedRows (vector : Value) : Except String (List (String × Value)) := do
 let rows ← field vector "claims" >>= array
 rows.mapM fun row => do return (← field row "claim_id" >>= text,row)
def memberRow (rows : List (String × Value)) (cid : String) : Option Value :=
 (rows.reverse.find? fun p => Text.equal p.1 cid).map Prod.snd
set_option genInjectivity false in
structure File where
 path : String
 bytes : ByteArray

theorem File.mk.inj {x0 x1 y0 y1} (h : File.mk x0 x1 = File.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem File.mk.inj_iff {x0 x1 y0 y1} : File.mk x0 x1 = File.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact File.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl

def fileBytes (files : List File) (path : String) : Except String ByteArray :=
 match files.find? (fun f => Text.equal f.path path) with
 | some f => .ok f.bytes
 | none => .error (Text.append "FileNotFoundError: " path)
def scalarText (v : Value) : String := match v with
 | .text s => s
 | .integer n => render (.integer n)
 | .boolean true => "True"
 | .boolean false => "False"
 | .null => "None"
 | .array xs => render (.array xs)
 | .object xs => render (.object xs)
def retainSource (sources : List String) (source : String) : List String :=
 if sources.any (Text.equal source) then sources else sources++[source]
set_option genInjectivity false in
structure Checked where
 vector : Value
 summaries : List String
 sources : List String

theorem Checked.mk.inj {x0 x1 x2 y0 y1 y2} (h : Checked.mk x0 x1 x2 = Checked.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Checked.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Checked.mk x0 x1 x2 = Checked.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Checked.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

def check (number : String) (members : List String) (registry vector : Value)
 (vectorBytes : ByteArray) (files : List File) : Except String Checked := do
 let d ← loadVector vectorBytes registry vector
 let rows ← indexedRows d
 let membership ← field registry "vector_claim_ids"
 let expected ← field membership number >>= strings
 let counts ← field registry "vector_claim_counts"
 let count ← field counts number
 if !sameValue (.array (members.map Value.text)) (.array (expected.map Value.text)) ||
    !sameValue (.integer (.ofNat expected.length)) count then throw "VALID dependency membership changed"
 let pairs ← expected.mapM fun cid => do
  let row ← match memberRow rows cid with
   | none => throw (Text.append "VALID member omitted " cid)
   | some row => pure row
  let memberships ← field row "vector_memberships" >>= array
  if !(memberships.any (sameValue (.text number))) then throw (Text.append "VALID member omitted " cid)
  let _ ← (["registration","certificate","controls","receipt"] : List String).mapM fun key => do
   let path ← field row (Text.append key "_path") >>= text
   let proposed := get row (Text.append key "_sha256")
   let h := if truthy proposed then proposed else get row "receipt_file_sha256"
   let bytes ← fileBytes files path
   if !sameValue (.text (fileHash bytes)) h then throw (Text.intercalate "" ["VALID ",key," changed for ",cid])
   pure ()
  let admitted ← field row "model_admitted"
  let retained ← field row "all_rows_preserved"
  if !truthy admitted || !truthy retained then throw (Text.append "VALID row status changed " cid)
  let sources ← field row "source_ids" >>= strings
  let status ← field row "empirical_status"
  let scope ← field row "closure_scope"
  let sourceCount ← field row "source_identity_count"
  let evidenceCount ← field row "measurement_line_count"
  let explicitCount ← field row "explicit_status_line_count"
  let summary := Text.intercalate "" [cid,": ",scalarText status,"; closure=",scalarText scope,
   "; sources=",scalarText sourceCount,"; evidence-lines=",scalarText evidenceCount,
   "; explicit-status-lines=",scalarText explicitCount]
  pure (summary,sources)
 pure ⟨d,pairs.map Prod.fst,(pairs.flatMap Prod.snd).foldl retainSource []⟩
def checkedValue (c : Checked) : Value := .array [c.vector,.array (c.summaries.map Value.text),.array (c.sources.map Value.text)]
end SFT.Chemistry.ValidationVectorV2Source
