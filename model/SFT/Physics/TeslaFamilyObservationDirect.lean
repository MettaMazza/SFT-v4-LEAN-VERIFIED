import SFT.Physics.TeslaFamilyObservationWitnesses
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
set_option genInjectivity false in
structure SourceTexts where
 quarterPages : List String
 diamondHtml : String
 transferPages : List String
 earthPages : List String
 satelliteHtml : String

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

def sourcePath : String := "experiments/external_sources/physics/snapshots/tesla-resonance-family-source-record-2026-07-28.json"
def sourceHash : String := "sha256:31c3f9a9332c91994b73504e6061a5de3bc712a45b8ec6bd2f1d48504af2bdf5"
def preregistrationPath : String := "experiments/physics/SFT-EXP-PHYS-TESLA-RESONANCE-FAMILY-082/source_identity_preregistration.json"
def preregistrationHash : String := "sha256:145edc6e472211ca64cf67f0537f817c78d2f76af4d20d95b0a844b70b4fe2b6"
def sourceFiles : List (String×String) := [("experiments/external_sources/physics/snapshots/nist-jres-quarter-wave-1935.pdf","sha256:83488f03a4716728b2e85bafbb7002ae56f5d5923383785f5d955b105810211c"),("experiments/external_sources/physics/snapshots/nist-srdata-diamond-modes-z00435.html","sha256:1b558723d0bbc5bcf12c2710564b6bb0c6e44ea6dddd3fd5efdbcecf5f3d3cdb"),("experiments/external_sources/physics/snapshots/nist-coherent-resonant-transfer-2007.pdf","sha256:eff098b1861b28ad2b61af5f5474ab8a9e77a099aaf41dc54902e5446d132c64"),("experiments/external_sources/physics/snapshots/nasa-earth-ionosphere-resonance-2003.pdf","sha256:1a829cf7137cf62ab218017bd868f7921552e4314dc9cd465e4bcc32505a4a96"),("experiments/external_sources/physics/snapshots/nasa-schumann-observation-2011.pdf","sha256:dec386730050b71da8c3a156d40b6e57c617420128329e7e216e49727eb0e61f")]
def verifySources (files : List Snapshot) : Except String Unit := do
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
