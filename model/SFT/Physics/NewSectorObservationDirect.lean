import SFT.Physics.NewSectorObservationWitnesses
import SFT.Physics.SectorAnchorRecords
import SFT.Physics.SmithionObservationRecords
import SFT.Physics.SmithionObservationAnalysis
import SFT.Chemistry.HtmlUnescapeLinear
import SFT.Chemistry.NuclideCarrierAnalysis
namespace SFT.Physics.NewSectorObservationDirect
open SFT.Host SFT.Host.Canonical
open SFT.Chemistry.NuclideCarrierAnalysis (Snapshot field array text)
def sourceLower (s : String) : String := Text.lowerAscii s
def htmlText (s : String) : String := sourceLower (SFT.Chemistry.HtmlUnescapeLinear.normalizeSpace (SFT.Chemistry.HtmlUnescapeLinear.unescape s))
set_option genInjectivity false in
structure SourceTexts where
 summary : String
 searches : String
 atlas : String

theorem SourceTexts.mk.inj {x0 x1 x2 y0 y1 y2} (h : SourceTexts.mk x0 x1 x2 = SourceTexts.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem SourceTexts.mk.inj_iff {x0 x1 x2 y0 y1 y2} : SourceTexts.mk x0 x1 x2 = SourceTexts.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact SourceTexts.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

def sourcePath : String := "experiments/external_sources/physics/snapshots/new-sector-complete-family-source-record-2026-07-28.json"
def sourceHash : String := "sha256:6174396364e66e1367accedb5b46d67eaa1e8a1290084c35850df27f3def63e7"
def preregistrationPath : String := "experiments/physics/SFT-EXP-PHYS-NEW-SECTOR-COMPLETE-FAMILY-095/source_identity_preregistration.json"
def preregistrationHash : String := "sha256:c3162c7624c47f7bce5c4f4043fba4c919d8eb827b39b608fc0c2870b5c6c75b"
def sourceFiles : List (String×String) := [("experiments/external_sources/physics/snapshots/pdg-force-sector-anchor-record.json","sha256:bb37e82e9515ff526cbaad742167c16ac1960b7bfca32d8b39dd4384c73b7341"),("experiments/external_sources/physics/snapshots/pdg-2025-qcd.pdf","sha256:7cbb5c5ef1d217fd0a13544db36d031e600f4e4df7309af6c859a0b988ed6ada"),("experiments/external_sources/physics/snapshots/pdg-2025-electroweak-model.pdf","sha256:8642888a3408d8c57fc673b379325b07f02948135491f64a2e42320e8929320a"),("experiments/external_sources/physics/snapshots/pdg-2025-summary-tables.html","sha256:ae10b6a7c6fefb8a6d90d35dc341d3ae8284a1e3cf2c94c656ae2e8957df4d56"),("experiments/external_sources/physics/snapshots/pdg-searches-hypothetical-particles-2025.html","sha256:3192c4c07b4640739641897ef445f62a1b99b58a385e6b47c83effa75a51e95c"),("experiments/external_sources/physics/snapshots/atlas-dark-sector-jets-2025.html","sha256:8ac85050941384d0fa3e820178d8fea9f8b3955576d1e976c155fcb3bd1bbb9d"),("experiments/external_sources/physics/snapshots/dark-smithion-lfv-postseal-source-record.json","sha256:ed0dba82cdd49f67258eb152466a629d9086804197d2c56bcfdc49e2849345f3"),("experiments/external_sources/physics/snapshots/planck-2018-density-abstract-record.json","sha256:274e0189de5846ce0b8c2d7b83ae06c72587cf8325d4d2b2338e88dd0a74a88f"),("experiments/external_sources/physics/snapshots/arxiv-1606.09251-sparc.pdf","sha256:d089215877213661e40965543ee7e05736619082ad16d95e65ec059029588c63"),("experiments/external_sources/physics/snapshots/arxiv-2504.15711-megii-lfv.pdf","sha256:0efbf99543c92d340eb7b07f40e6fea580b7746caab26c9233d3e30e8b71a5b6"),("experiments/external_sources/physics/snapshots/arxiv-0908.2381-babar-tau-lfv.pdf","sha256:ba3e1352f4c14b1867e06f6436b4a6b1e1980cd55ce52d9a9454bd618ed70015")]
def verifySources (files : List Snapshot) : Except String Unit := do
 let record ← SFT.Materials.MaterialSource.readSnapshot files sourcePath
 if !Text.equal (SFT.Materials.MaterialSource.bytesHash record) sourceHash then throw "new-sector source record differs from its bound identity"
 let prereg ← SFT.Materials.MaterialSource.readSnapshot files preregistrationPath
 if !Text.equal (SFT.Materials.MaterialSource.bytesHash prereg) preregistrationHash then throw "new-sector preregistration differs from its frozen identity"
 let _ ← sourceFiles.mapM fun (path,expected)=>do
  let bytes ← SFT.Materials.MaterialSource.readSnapshot files path
  if !Text.equal (SFT.Materials.MaterialSource.bytesHash bytes) expected then throw (Text.append "new-sector source differs: " path)
  pure ()
 pure ()
def hasAll (body : String) (tokens : List String) : Bool := tokens.all (Text.contains body)
def hasValue (xs : List Value) (s : String) : Bool := xs.any fun x=>SFT.Chemistry.NuclideCarrierAnalysis.equal x (.text s)
def flag (record : Value) (key : String) : Except String Bool := do
 let v ← field record key
 pure (SFT.Physics.SymmetricRecords.truthy v)
def checks (record force dark darkChecks : Value) (raw : SourceTexts) : Except String (List (String×Bool)) := do
 let sources ← field record "sources" >>= array
 let labels ← sources.mapM fun source=>field source "classification" >>= text
 let vector ← field record "complete_comparison_vector" >>= array
 let power ← field record "source_power"
 let establishes ← field power "establishes" >>= array
 let excludes ← field power "does_not_establish" >>= array
 let smithionPolicy ← field dark "comparison_policy" >>= fun p=>field p "smithion" >>= text
 let summary:=htmlText raw.summary
 let searches:=htmlText raw.searches
 let atlas:=htmlText raw.atlas
 pure [
 ("five_source_identities_retained",sources.length==5),
 ("all_classifications_retained",labels.eraseDups.length==5),
 ("known_sector_anchors_and_predictions_retained",(← flag force "anchors_pass") && (← flag force "standing_predictions_retained")),
 ("known_particle_categories_retained",hasAll summary ["gauge & higgs bosons","leptons (e, mu, tau, ... neutrinos ...)","quarks (u, d, s, c, b, t"]),
 ("outside_list_search_categories_retained",hasAll searches ["supersymmetry: experiment","axions and other similar particles","heavy neutral leptons, searches for","supersymmetric particle searches"]),
 ("atlas_confining_dark_jet_classes_retained",hasAll atlas ["semi-visible jets","emerging jets","missing transverse momentum","dark quarks into exotic matter"]),
 ("atlas_limits_remain_model_dependent",hasAll atlas ["exclusion limits","mediator mass","dark quark couplings","proper decay length"]),
 ("dark_abundance_and_gravity_rows_retained",(← flag darkChecks "ratio_passes") && (← flag darkChecks "absolute_transport_passes") && (← flag darkChecks "sparc_complete")),
 ("smithion_measurement_not_invented",!(← flag darkChecks "smithion_mass_measured") && Text.isPrefix "The four spectra remain standing exact predictions".toUTF8.data.toList smithionPolicy.toUTF8.data.toList),
 ("complete_scope_boundary_retained",vector.length==9 && establishes.length==5 && excludes.length==6 && hasValue excludes "retirement of a standing prediction from current non-observation")]
def certificate (record force dark darkChecks : Value) (raw : SourceTexts) : Except String Value := do
 let tests ← checks record force dark darkChecks raw
 let sources ← field record "sources" >>= array
 let ids ← sources.mapM fun source=>field source "source_id"
 let excludes ← field record "source_power" >>= fun x=>field x "does_not_establish" >>= array
 pure (.object [("checks",.object (tests.map fun (k,b)=>(k,.boolean b))),
  ("all_passed",.boolean (tests.all Prod.snd)),("source_ids",.array ids),
  ("source_count",.integer (.ofNat sources.length)),
  ("standing_predictions_retained",.boolean ((← flag force "standing_predictions_retained") && !(← flag darkChecks "smithion_mass_measured"))),
  ("nonobservation_not_retirement",.boolean (hasValue excludes "retirement of a standing prediction from current non-observation"))])
def directSourceCertificate (files : List Snapshot) (record forcePayload darkPayload : Value) (raw : SourceTexts) : Except String Value := do
 verifySources files
 let anchorFiles ← SectorAnchorRecords.sourceHashes.mapM fun (name,_)=>do
  let bytes ← SFT.Materials.MaterialSource.readSnapshot files (Text.append "experiments/external_sources/physics/snapshots/" name)
  pure (name,bytes)
 let force ← SectorAnchorRecords.anchorRecord anchorFiles forcePayload
 let dark ← SmithionObservationRecords.authoritativeRecord (files.map fun f=>(f.path,f.bytes)) darkPayload
 let analysis ← SmithionObservationAnalysis.exactAnalysis dark
 certificate record force dark analysis raw
theorem completeArtifactCount : sourceFiles.length=11 := rfl
theorem sourceFailureRetained (files : List Snapshot) (record force dark : Value) (raw : SourceTexts) (message : String)
 (h : verifySources files=.error message) : directSourceCertificate files record force dark raw=.error message := by
 unfold directSourceCertificate
 rw [h];rfl
end SFT.Physics.NewSectorObservationDirect
