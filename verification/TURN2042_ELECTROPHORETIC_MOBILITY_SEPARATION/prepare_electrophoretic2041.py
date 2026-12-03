from pathlib import Path
w=Path('work')
s=(w/'prepare_chromatography2039.py').read_text().replace('ChromatographicRetentionResolution','ElectrophoreticMobilitySeparation').replace('chromatography2039','electrophoretic2041').replace('2039','2041').replace('"018"','"019"').replace("'018'","'019'").replace('SFT-CHEM-CHROMATOGRAPHIC-RETENTION-RESOLUTION-018','SFT-CHEM-ELECTROPHORETIC-MOBILITY-SEPARATION-019').replace('with analyte :=','with species :=')
a=s.index('s=replace((r/\'ElectronNeutronDiffractionAnalysis.lean\')');b=s.index("for kind in ['grammar','analysis','rest']:",a)
s=s[:a]+'''s=replace((r/'ElectronNeutronDiffractionAnalysis.lean').read_text()).replace('import SFT.Chemistry.MassIsotopeFragmentAnalysis','import SFT.Chemistry.MassIsotopeFragmentAnalysis')
sys.path.insert(0,str((w/'v3-runtime500').resolve()));import sft.chemistry;sft.chemistry.__path__.insert(0,str((stage/'sft/chemistry').resolve()));from sft.chemistry.analytical_terminal_batch_v1 import SPECS_BY_NUMBER
spec=SPECS_BY_NUMBER['019'];s='\\n'.join('def claimId : String := '+json.dumps(cid) if l.startswith('def claimId') else 'def targetIds : List String := '+json.dumps([t.target_id for t in spec.target_rows]) if l.startswith('def targetIds') else l for l in s.splitlines())+'\\n'
a=s.index('-- Parsed host-library');b=s.index('def resolvedAnalysis',a)
s=s[:a]+"""def independentSurface (inputs : List SurfaceInput) : Except String (Nat × Bool) := do
 let first ← XrayDiffractionAnalysis.pdfPages inputs "nist-srm-1980-electrophoretic-mobility.pdf"
 let second ← XrayDiffractionAnalysis.pdfPages inputs "nist-sp260-209-zeta-mobility.pdf"
 let pages := first+second
 pure (pages,pages==67)
"""+s[b:]
s=s.replace('(nodes : List HtmlNode) ','').replace('let (tables,rows,independent) ← independentSurface nodes inputs','let (pages,independent) ← independentSurface inputs').replace(' nodes inputs',' inputs')
s=s.replace('("independent_neutron_table_count",.integer (.ofNat tables)),\\n ("independent_neutron_row_count",.integer (.ofNat rows)),','("independent_pdf_pages",.integer (.ofNat pages)),')
(r/'ElectrophoreticMobilitySeparationAnalysis.lean').write_text(s)
p=r/'ElectrophoreticMobilitySeparationValidation.lean';s=p.read_text().replace('(nodes : List ElectronNeutronDiffractionAnalysis.HtmlNode)','(inputs : List NuclideCarrierAnalysis.SurfaceInput)').replace(' nodes',' inputs');p.write_text(s)
'''+s[b:]
s=s.replace("print('Prepared exact 018 grammar, native witness binding, reused direct-row operation and original 16/619 checks')","print('Prepared original019 grammar/witnesses and exact two-PDF total67 check')")
(w/'prepare_electrophoretic2041_actual.py').write_text(s);exec(s,{})
