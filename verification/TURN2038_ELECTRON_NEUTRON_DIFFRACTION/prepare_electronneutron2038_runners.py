from pathlib import Path
import json
w=Path('work');r=w/'turn1064_recovery'
def sub(s):return s.replace('RotationalSpectrumLine','ElectronNeutronDiffraction').replace('rotationalline2035','electronneutron2037').replace('rotationalline2036','electronneutron2038').replace('Program2035','Program2037').replace('Program2036','Program2038').replace('analytical2035','analytical2037')
(r/'ElectronNeutronDiffractionProgram2037.lean').write_text(sub((r/'RotationalSpectrumLineProgram2035.lean').read_text()))
s=sub((w/'build_rotationalline2035_program_native.py').read_text()).replace("'uvvisible2034_resolved_native_build.json'","'uvvisible2034_resolved_native_build.json','rotationalline2035_program_native_build.json','rotationalline2036_resolved_native_build.json'")
(w/'build_electronneutron2037_program_native.py').write_text(s)
(w/'check_electronneutron2037_program.py').write_text(sub((w/'check_rotationalline2035_program.py').read_text()).replace('SPECS_BY_NUMBER["015"]','SPECS_BY_NUMBER["017"]'))
data=json.loads((w/'electronneutron2037_custody_input.json').read_text());data['analysis_document']=json.loads((w/'infraredline2030_empirical_input.json').read_text())['analysis_document'];(w/'electronneutron2037_empirical_input.json').write_text(json.dumps(data,ensure_ascii=False))
s=(w/'bind_rotationalline2036_reuse.py').read_text();s=sub(s);s=s[:s.index("s=(r/'ElectronNeutronDiffractionValidationProgram2037.lean')")];exec(s,{})
s=sub((r/'RotationalSpectrumLineResolvedProgram2036.lean').read_text())
a=s.index(' let files ←');b=s.index(' let before ←',a)
s=s[:a]+''' let viewsRaw ← IO.FS.readFile "work/electronneutron2037_source_views.json"
 let views ← IO.ofExcept (Lean.Json.parse viewsRaw)
 let nodes : List ElectronNeutronDiffractionAnalysis.HtmlNode ← IO.ofExcept (do
  (← items views "html_nodes").mapM fun row => do
   return ⟨← text row "tag",← row.getObjValAs? Nat "parent"⟩)
 let inputs : List SurfaceInput ← IO.ofExcept (do
  (← items views "surfaces").mapM fun row => do
   let pages ← (← items row "pages").mapM fun page =>
    if page == Lean.Json.null then pure none else do return some (← page.getStr?)
   return ⟨← text row "path",pages,[]⟩)
'''+s[b:]
s=s.replace('(XrayDiffractionJSON.view analysis) files','(XrayDiffractionJSON.view analysis) nodes inputs');(r/'ElectronNeutronDiffractionResolvedProgram2038.lean').write_text(s)
s=(w/'build_electronneutron2037_program_native.py').read_text().replace("visit('SFT.Chemistry.ElectronNeutronDiffractionEvidence')","visit('SFT.Chemistry.ElectronNeutronDiffractionValidation')").replace('electronneutron2037_program','electronneutron2038_resolved').replace('ElectronNeutronDiffractionProgram2037','ElectronNeutronDiffractionResolvedProgram2038')
s=s.replace("priorStamp=prior.with_name", "if not prior.exists():prior=Path('/Volumes/One Touch/SFT native runtime/analytical2037_validation_native')/(module+'.c')\n  priorStamp=prior.with_name")
(w/'build_electronneutron2038_resolved_native.py').write_text(s)
s=sub((w/'audit_rotationalline2036_full.py').read_text()).replace("('NMRSourceLoops',2020),",'').replace(',2035)',',2037)').replace('==166','==156').replace('new_declarations=113,reused_declarations=53','new_declarations=112,reused_declarations=44').replace('PASS166declarations:113new/53reused','PASS156declarations:112new/44reused')
(w/'audit_electronneutron2038_full.py').write_text(s)
s=sub((w/'check_rotationalline2036_resolved.py').read_text()).replace('rotational_records=91','html_nodes=3476,pdf_pages=[6,7]').replace('fresh_rotational_specific','fresh_electron_neutron_specific')
a=s.index('with(w/');s=s[:a]+'''views=json.loads((w/'electronneutron2037_source_views_report.json').read_text());assert views['status']=='PASS'
assert H(w/'electronneutron2037_source_views.json')==views['view_sha256']
for item in views['source_identities']:assert H(w/'pinned_analytical2029'/item['path'])==item['sha256']
'''+s[a:]
(w/'check_electronneutron2038_resolved.py').write_text(s)
print('Prepared source-bound native runners and comparisons')
