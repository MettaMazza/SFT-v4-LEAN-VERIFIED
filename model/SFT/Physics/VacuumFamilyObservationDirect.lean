import SFT.Physics.VacuumFamilyObservationWitnesses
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
set_option genInjectivity false in
structure SourceTexts where
 paxPages : List String
 prosecution : Value
 zeroPoint : String
 casimir : String
 microscope : String

theorem SourceTexts.mk.inj {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} (h : SourceTexts.mk x0 x1 x2 x3 x4 = SourceTexts.mk y0 y1 y2 y3 y4) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem SourceTexts.mk.inj_iff {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} : SourceTexts.mk x0 x1 x2 x3 x4 = SourceTexts.mk y0 y1 y2 y3 y4 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  constructor
  · exact SourceTexts.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl

def sourcePath : String := "experiments/external_sources/physics/snapshots/vacuum-inertia-drive-family-source-record-2026-07-28.json"
def sourceHash : String := "sha256:015d584d013c1bb3daaff227cc547515d0a3c1c8f51d7488fb1c33c567f4c59b"
def preregistrationPath : String := "experiments/physics/SFT-EXP-PHYS-VACUUM-INERTIA-DRIVE-FAMILY-087/source_identity_preregistration.json"
def preregistrationHash : String := "sha256:2f7518d7a2a5b23cb7cde4a632d975b2e52fcabf9305b7f71e58bb1578524256"
def sourceFiles : List (String×String) := [("experiments/external_sources/physics/snapshots/navair-pax205-inertial-mass-reduction-device.pdf","sha256:6ce3f01a0e0e7cde89c0e0584a3e6e8ecaf43fc4cfd1daaae8e347434c8e02d7"),("experiments/external_sources/physics/snapshots/navair-pax205-patent-documents.pdf","sha256:75c8ec19ce7d392d4eb50b8bce4a54b55cd933cac955d170d3ce05ca1da7ef56"),("experiments/external_sources/physics/snapshots/navair-pax205-patent-documents-vision-ocr.json","sha256:ad9b37fdaab166c6e9d0e45d2e48dc46ff6b67dd1cff457c4e427008faabb5b0"),("experiments/external_sources/physics/snapshots/nist-zero-point-fluctuations-2015.html","sha256:e829ac861cca9f84f43f752465b4ee8801fb07fac76e41f0df4de98ff5f54832"),("experiments/external_sources/physics/snapshots/nist-casimir-vacuum-forces-2013.html","sha256:906e3d92d1e664daa5070bcf8cdafa4bf20fc8bb003346946870fa9b64ee7b1f"),("experiments/external_sources/physics/snapshots/cnes-microscope-final.html","sha256:65a86753705aaa80f819e833d1ca4e13f0491e56b58a218c4cddb492c9887f12")]
def verifySources (files : List Snapshot) : Except String Unit := do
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
