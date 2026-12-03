from pathlib import Path
import ast,json
w=Path('work');r=w/'turn1064_recovery';q=lambda x:json.dumps(x,ensure_ascii=False)
tree=ast.parse((w/'pinned1312/sft/physics/vacuum_inertia_drive_family_empirical_v1.py').read_text());v={}
for n in tree.body:
 if isinstance(n,ast.Assign) and isinstance(n.targets[0],ast.Name):
  try:v[n.targets[0].id]=ast.literal_eval(n.value)
  except (ValueError,TypeError):pass
s='''import SFT.Physics.VacuumFamilyObservationWitnesses
import SFT.Chemistry.HtmlUnescapeLinear
import SFT.Chemistry.NuclideCarrierAnalysis
namespace SFT.Physics.VacuumFamilyObservationDirect
open SFT.Host SFT.Host.Canonical
open SFT.Chemistry.NuclideCarrierAnalysis (Snapshot field array text)
-- Exact Unicode lower-case mappings present in the complete pinned source texts.
def sourceLower (s : String) : String := String.ofList ((Text.chars s).map fun c=>
 if c.toNat==196 then Char.ofNat 228 else if c.toNat==211 then Char.ofNat 243 else if c.toNat==7840 then Char.ofNat 7841 else if 65≤c.toNat && c.toNat≤90 then Char.ofNat (c.toNat+32) else c)
def pdfText (pages : List String) : String := sourceLower (Text.intercalate " " (pages.map SFT.Chemistry.HtmlUnescapeLinear.normalizeSpace))
def htmlText (raw : String) : String := sourceLower (SFT.Chemistry.HtmlUnescapeLinear.normalizeSpace (SFT.Chemistry.HtmlUnescapeLinear.unescape raw))
def ocrText (payload : Value) : Except String String := do
 let pages ← field payload "pages" >>= array
 let lines ← pages.mapM fun page=>do
  let rows ← field page "lines" >>= array
  rows.mapM fun line=>field line "text" >>= text
 pure (sourceLower (Text.intercalate " " lines.flatten))
structure SourceTexts where
 paxPages : List String
 prosecution : Value
 zeroPoint : String
 casimir : String
 microscope : String
'''
for name,key in [('sourcePath','SOURCE_PATH'),('sourceHash','SOURCE_HASH'),('preregistrationPath','PREREGISTRATION_PATH'),('preregistrationHash','PREREGISTRATION_HASH')]:s+='def '+name+' : String := '+q(v[key])+'\n'
s+='def sourceFiles : List (String×String) := ['+','.join('('+q(a)+','+q(b)+')'for a,b in v['SOURCE_FILES'])+']\n'
s+='''def verifySources (files : List Snapshot) : Except String Unit := do
 let record ← SFT.Materials.MaterialSource.readSnapshot files sourcePath
 if !Text.equal (SFT.Materials.MaterialSource.bytesHash record) sourceHash then throw "vacuum/inertia source record differs from its bound identity"
 let prereg ← SFT.Materials.MaterialSource.readSnapshot files preregistrationPath
 if !Text.equal (SFT.Materials.MaterialSource.bytesHash prereg) preregistrationHash then throw "vacuum/inertia preregistration differs from its frozen identity"
 let _ ← sourceFiles.mapM fun (path,expected)=>do
  let bytes ← SFT.Materials.MaterialSource.readSnapshot files path
  if !Text.equal (SFT.Materials.MaterialSource.bytesHash bytes) expected then throw (Text.append "vacuum/inertia source differs: " path)
  pure ()
 pure ()
def classes : List String := ["mechanism-described-with-explicit-no-prototype-boundary","official-concept-and-prosecution-record-with-proposed-experiment-boundary","measured-nonempty-ground-response-with-work-and-pump-boundaries","measured-boundary-dependent-vacuum-interaction","measured-inertial-gravitational-unity-with-engineering-scope-control"]
def classesEqual (held : List String) : Bool := held.all (fun x=>classes.any (Text.equal x)) && classes.all (fun x=>held.any (Text.equal x))
def hasAll (body : String) (tokens : List String) : Bool := tokens.all (Text.contains body)
def hasValue (xs : List Value) (s : String) : Bool := xs.any fun x=>SFT.Chemistry.NuclideCarrierAnalysis.equal x (.text s)
def checks (record : Value) (raw : SourceTexts) : Except String (List (String×Bool)) := do
 let sources ← field record "sources" >>= array
 let labels ← sources.mapM fun source=>field source "classification" >>= text
 let vector ← field record "complete_comparison_vector" >>= array
 let power ← field record "source_power"
 let establishes ← field power "establishes" >>= array
 let excludes ← field power "does_not_establish" >>= array
 let pax:=pdfText raw.paxPages
 let prosecution ← ocrText raw.prosecution
 let zeroPoint:=htmlText raw.zeroPoint
 let casimir:=htmlText raw.casimir
 let microscope:=htmlText raw.microscope
 pure [
 ("five_source_identities_retained",sources.length==5),
 ("all_classifications_retained",classesEqual labels),
 ("navy_mechanism_description_retained",hasAll pax ["high energy, electromagnetic fields interact strongly with the vacuum","mechanism of transfer of vibrational energy between the fields","coupling of hyper-frequency axial spin with hyper-frequency vibrations"]),
 ("navy_no_prototype_status_retained",hasAll pax ["this is a theoretical concept","no prototype in existence, as yet","funding for experimental investigation"]),
 ("prosecution_mechanism_retained",hasAll prosecution ["local vacuum polarization","accelerated high frequency vibration","accelerated high frequency axial rotation","inertial mass reduction can be achieved via manipulation"]),
 ("prosecution_proposed_experiment_status_retained",hasAll prosecution ["only a theoretical concept","a simple laboratory experiment is proposed"]),
 ("nist_ground_and_pump_boundary_retained",hasAll zeroPoint ["exactly one quantum of zero-point fluctuations","cannot do any real work","coherent pumping of microwave radiation","you can never transfer real energy out of the 'vacuum fluctuations'"]),
 ("nist_casimir_boundary_response_retained",hasAll casimir ["casimir force","accurately measured and calculated for simple flat conductors","control the casimir force"]),
 ("cnes_unity_and_scope_record_retained",hasAll microscope ["equality of gravitational and inertial mass","precision on the order of 10","two concentric cylindrical test masses made of different materials"]),
 ("complete_power_and_scope_boundary_retained",vector.length==8 && establishes.length==5 && excludes.length==6 && hasValue excludes "source-free energy creation" && hasValue excludes "a completed public measurement of controllable inertial-mass reduction")]
def certificate (record : Value) (raw : SourceTexts) : Except String Value := do
 let tests ← checks record raw
 let sources ← field record "sources" >>= array
 let ids ← sources.mapM fun source=>field source "source_id"
 let excludes ← field record "source_power" >>= fun x=>field x "does_not_establish" >>= array
 pure (.object [("checks",.object (tests.map fun (k,b)=>(k,.boolean b))),
  ("all_passed",.boolean (tests.all Prod.snd)),("source_ids",.array ids),
  ("source_hashes",.array (sourceFiles.map fun (p,h)=>.array [.text p,.text h])),
  ("source_count",.integer (.ofNat sources.length)),
  ("apparatus_measurement_not_invented",.boolean (hasValue excludes "a completed public measurement of controllable inertial-mass reduction")),
  ("formal_channel_not_falsified_by_absent_apparatus_row",.boolean (hasValue excludes "that absence of a public prototype measurement falsifies the sealed exact structural channel"))])
def directSourceCertificate (files : List Snapshot) (record : Value) (raw : SourceTexts) : Except String Value := do
 verifySources files
 certificate record raw
theorem completeArtifactCount : sourceFiles.length=6 := rfl
theorem originalClassesAccepted : classesEqual classes=true := rfl
theorem missingClassRejected : classesEqual classes.tail=false := rfl
theorem sourceFailureRetained (files : List Snapshot) (record : Value) (raw : SourceTexts) (message : String)
 (h : verifySources files=.error message) : directSourceCertificate files record raw=.error message := by
 unfold directSourceCertificate
 rw [h];rfl
end SFT.Physics.VacuumFamilyObservationDirect
'''
(r/'SFT/Physics/VacuumFamilyObservationDirect.lean').write_text(s)
s=(w/'build_vacuum2100_witnesses.py').read_text().replace("['VacuumFamilyObservationWitnesses']","['VacuumFamilyObservationDirect']");(w/'build_vacuum2100_direct.py').write_text(s)
