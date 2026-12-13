from pathlib import Path
import ast,json,html
w=Path('work');r=w/'turn1064_recovery';q=lambda x:json.dumps(x,ensure_ascii=False)
tree=ast.parse((w/'pinned1312/sft/physics/new_sector_complete_family_empirical_v1.py').read_text());v={}
for n in tree.body:
 if isinstance(n,ast.Assign) and isinstance(n.targets[0],ast.Name):
  try:v[n.targets[0].id]=ast.literal_eval(n.value)
  except (ValueError,TypeError):pass
chars=set(''.join(html.unescape((w/'pinned1312'/v['SOURCE_FILES'][i][0]).read_text(errors='replace'))for i in [3,4,5]));lower=[(ord(c),c.lower())for c in sorted(chars)if ord(c)>127 and c.lower()!=c]
(w/'sector2109_unicode_lower.json').write_text(json.dumps(lower,ensure_ascii=False,indent=2))
s='''import SFT.Physics.NewSectorObservationWitnesses
import SFT.Physics.SectorAnchorRecords
import SFT.Physics.SmithionObservationRecords
import SFT.Physics.SmithionObservationAnalysis
import SFT.Chemistry.HtmlUnescapeLinear
import SFT.Chemistry.NuclideCarrierAnalysis
namespace SFT.Physics.NewSectorObservationDirect
open SFT.Host SFT.Host.Canonical
open SFT.Chemistry.NuclideCarrierAnalysis (Snapshot field array text)
'''
assert not lower, 'non-ASCII lowercase mapping requires explicit preservation'
s+='def sourceLower (s : String) : String := Text.lowerAscii s\n'
s+='''def htmlText (s : String) : String := sourceLower (SFT.Chemistry.HtmlUnescapeLinear.normalizeSpace (SFT.Chemistry.HtmlUnescapeLinear.unescape s))
structure SourceTexts where
 summary : String
 searches : String
 atlas : String
'''
for name,key in [('sourcePath','SOURCE_PATH'),('sourceHash','SOURCE_HASH'),('preregistrationPath','PREREGISTRATION_PATH'),('preregistrationHash','PREREGISTRATION_HASH')]:s+='def '+name+' : String := '+q(v[key])+'\n'
s+='def sourceFiles : List (String×String) := ['+','.join('('+q(a)+','+q(b)+')'for a,b in v['SOURCE_FILES'])+']\n'
s+='''def verifySources (files : List Snapshot) : Except String Unit := do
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
'''
(r/'SFT/Physics/NewSectorObservationDirect.lean').write_text(s)
s=(w/'build_sector2109_witnesses.py').read_text().replace("['NewSectorObservationWitnesses']","['NewSectorObservationDirect']");(w/'build_sector2109_direct.py').write_text(s)
print('Prepared exact10checks,11artifacts; Unicode mappings',lower)
