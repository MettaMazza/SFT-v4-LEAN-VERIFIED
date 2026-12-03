from pathlib import Path
w=Path('work');s=(w/'prepare_polymer2078_analysis.py').read_text().replace('2078','2079').replace('PolymerDispersity','PolymerGrowthNetwork').replace("['004']","['005']")
a=s.index(' let exact ←');b=s.index("'''",a)
s=s[:a]+''' let rows ← field vectors "pams_table4_complete_rows" >>= array
 let anchors ← field analysis "source_anchor_checks" >>= fun x=>field x "005" >>= array
 match anchors with
 | first::second::_ =>
   let a ← field first "passed"
   let b ← field second "passed"
   pure (rows.length==20 && sourceTruth a && sourceTruth b)
 | _=>pure false
'''+s[b:]
s=s.replace('("SRM_2886_dispersity",.text "1.21 uncorrected; 1.12 corrected"),("PAMS_rows",.integer 20),("source_internal_defects_preserved",.integer 1)','("PAMS_conversion_distribution_rows",.integer 20),("operations",.array [.text "initiation",.text "propagation",.text "transfer",.text "termination"])')
exec(s,{})
p=w/'turn1064_recovery/PolymerAnalysisProgram2079.lean';p.write_text((w/'turn1064_recovery/PolymerAnalysisProgram2078.lean').read_text().replace('2078','2079').replace('PolymerDispersity','PolymerGrowthNetwork'))
for k in ['entry','bindings']:
 s=(w/f'build_polymer2078_{k}.py').read_text().replace('2078','2079').replace('PolymerDispersity','PolymerGrowthNetwork');(w/f'build_polymer2079_{k}.py').write_text(s)
for k in ['outputs','independent']:
 s=(w/f'check_polymer2078_{k}.py').read_text().replace('2078','2079').replace('SFT-CHEM-POLYMER-DISPERSITY-004','SFT-CHEM-CHAIN-GROWTH-POLYMERIZATION-NETWORK-005');(w/f'check_polymer2079_{k}.py').write_text(s)
