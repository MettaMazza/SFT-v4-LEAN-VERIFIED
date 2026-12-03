from pathlib import Path
import json,ast
w=Path('work');r=w/'turn1064_recovery';q=lambda x:json.dumps(x,ensure_ascii=False);spec=json.load(open(w/'tesla2092_spec.json'));tree=ast.parse((w/'pinned1312/sft/physics/tesla_resonance_family_empirical_v1.py').read_text());v={}
for n in tree.body:
 if isinstance(n,ast.Assign) and isinstance(n.targets[0],ast.Name):
  try:v[n.targets[0].id]=ast.literal_eval(n.value)
  except (ValueError,TypeError):pass
text='''import SFT.Physics.TeslaFamilyObservationWitnesses
import SFT.Chemistry.HtmlUnescapeLinear
import SFT.Chemistry.NuclideCarrierAnalysis
namespace SFT.Physics.TeslaFamilyObservationDirect
open SFT.Host SFT.Host.Canonical
open SFT.Chemistry.NuclideCarrierAnalysis (Snapshot field array text)
-- PdfReader page extraction and UTF-8 replacement decoding retain the original IO boundary.
-- These are the two non-ASCII lower-case conversions in the complete hash-bound source texts.
def sourceLower (s : String) : String := String.ofList ((Text.chars s).map fun c=>
 if c.toNat==222 then Char.ofNat 254 else if c.toNat==934 then Char.ofNat 966 else if 65 ≤ c.toNat && c.toNat ≤ 90 then Char.ofNat (c.toNat+32) else c)
def pdfText (pages : List String) : String := sourceLower (Text.intercalate " " (pages.map SFT.Chemistry.HtmlUnescapeLinear.normalizeSpace))
def htmlText (raw : String) : String := sourceLower (SFT.Chemistry.HtmlUnescapeLinear.normalizeSpace (SFT.Chemistry.HtmlUnescapeLinear.unescape raw))
structure SourceTexts where
 quarterPages : List String
 diamondHtml : String
 transferPages : List String
 earthPages : List String
 satelliteHtml : String
'''
text+='def sourcePath : String := '+q(v['SOURCE_PATH'])+'\ndef sourceHash : String := '+q(v['SOURCE_HASH'])+'\ndef preregistrationPath : String := '+q(v['PREREGISTRATION_PATH'])+'\ndef preregistrationHash : String := '+q(v['PREREGISTRATION_HASH'])+'\ndef sourceFiles : List (String×String) := ['+','.join('('+q(a)+','+q(b)+')'for a,b in v['SOURCE_FILES'])+']\n'
text+='''def verifySources (files : List Snapshot) : Except String Unit := do
 let record ← SFT.Materials.MaterialSource.readSnapshot files sourcePath
 if !Text.equal (SFT.Materials.MaterialSource.bytesHash record) sourceHash then throw "Tesla-family source record differs from its bound identity"
 let prereg ← SFT.Materials.MaterialSource.readSnapshot files preregistrationPath
 if !Text.equal (SFT.Materials.MaterialSource.bytesHash prereg) preregistrationHash then throw "Tesla-family source preregistration differs from its frozen identity"
 let _ ← sourceFiles.mapM fun (path,expected)=>do
  let bytes ← SFT.Materials.MaterialSource.readSnapshot files path
  if !Text.equal (SFT.Materials.MaterialSource.bytesHash bytes) expected then throw (Text.append "Tesla-family source differs: " path)
  pure ()
 pure ()
def classes : List String := ["favorable-with-apparatus-boundary","favorable-with-distinct-speed-control","favorable-with-loss-and-fidelity-boundary","favorable-natural-cavity-with-adverse-generalization-control","favorable-detection-with-delivery-type-adverse-record"]
def classesEqual (held : List String) : Bool :=
 held.all (fun x=>classes.any (Text.equal x)) && classes.all (fun x=>held.any (Text.equal x))
def hasAll (body : String) (tokens : List String) : Bool := tokens.all (Text.contains body)
def checks (record : Value) (raw : SourceTexts) : Except String (List (String×Bool)) := do
 let rows ← field record "rows" >>= array
 let sources ← field record "sources" >>= array
 let labels ← rows.mapM fun row=>field row "classification" >>= text
 let sourcePower ← field record "source_power"
 let establishes ← field sourcePower "establishes" >>= array
 let excludes ← field sourcePower "does_not_establish" >>= array
 let media ← field (sources.drop 4 |>.headD .null) "delivered_media_type" >>= text
 let quarter:=pdfText raw.quarterPages
 let diamond:=htmlText raw.diamondHtml
 let transfer:=pdfText raw.transferPages
 let earth:=pdfText raw.earthPages
 let satellite:=htmlText raw.satelliteHtml
 pure [
 ("five_source_rows_retained",rows.length==5 && sources.length==5),
 ("all_registered_classifications_retained",classesEqual labels),
 ("quarter_wave_source_measured",hasAll quarter ["quarter-wave concentric transmission","third harmonic of this funda","other odd harmonics","as actually obtained by measurement"]),
 ("orientation_rows_measured",hasAll diamond ["round-trip travel time","divided into twice the sample thickness","longitudinal","transverse, 1","transverse, 2"]),
 ("resonant_transfer_measured",hasAll transfer ["resonant cavity formed by an open-ended superconducting transmission line","transferred and stored as a nonclassical photon state","retrieved later by the second qubit","cavity decay rate","fidelity of the state transfer protocol"]),
 ("earth_cavity_modes_retained",hasAll earth ["cavity between the earth and the ionosphere","approximately at 7.8 cycles per second","14, 21, 26, 33, 39, and 45 hz","daily variation of about"]),
 ("power_claim_remains_proposed_not_measured",hasAll earth ["possible applications","wireless transmission of power","free” energy source"]),
 ("satellite_detection_and_delivery_mismatch_retained",Text.contains satellite "observation of schumann resonances in the earth's ionosphere" && Text.contains satellite "first time, schumann resonance signatures detected well beyond" && Text.equal media "text/html"),
 ("formal_and_empirical_boundaries_complete",establishes.length==5 && excludes.length==6)]
def certificate (record : Value) (raw : SourceTexts) : Except String Value := do
 let tests ← checks record raw
 let rows ← field record "rows" >>= array
 let sources ← field record "sources" >>= array
 let ids ← sources.mapM fun source=>field source "source_id"
 let excluded ← field record "source_power" >>= fun x=>field x "does_not_establish" >>= array
 pure (.object [("checks",.object (tests.map fun (k,b)=>(k,.boolean b))),
  ("all_passed",.boolean (tests.all Prod.snd)),("source_ids",.array ids),
  ("source_hashes",.array (sourceFiles.map fun (p,h)=>.array [.text p,.text h])),
  ("observation_row_count",.integer (.ofNat rows.length)),
  ("unsupported_power_inference_rejected",.boolean (excluded.any fun x=>SFT.Chemistry.NuclideCarrierAnalysis.equal x (.text "source-free energy creation")))])
def directSourceCertificate (files : List Snapshot) (record : Value) (raw : SourceTexts) : Except String Value := do
 verifySources files
 certificate record raw
theorem completeSourceCount : sourceFiles.length=5 := rfl
theorem originalClassesAccepted : classesEqual classes=true := rfl
theorem missingClassRejected : classesEqual classes.tail=false := rfl
theorem emptyEvidenceRejected (token : String) (h : Text.contains "" token=false) : hasAll "" [token]=false := by
 unfold hasAll
 change (Text.contains "" token && true)=false
 rw [h];rfl
theorem sourceFailureRetained (files : List Snapshot) (record : Value) (raw : SourceTexts) (message : String)
 (h : verifySources files=.error message) : directSourceCertificate files record raw=.error message := by
 unfold directSourceCertificate
 rw [h];rfl
end SFT.Physics.TeslaFamilyObservationDirect
'''
(r/'SFT/Physics/TeslaFamilyObservationDirect.lean').write_text(text)
s=(w/'build_tesla2092_witnesses.py').read_text().replace("['TeslaFamilyObservationWitnesses']","['TeslaFamilyObservationDirect']");(w/'build_tesla2092_direct.py').write_text(s)
