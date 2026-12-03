from pathlib import Path
import json
w=Path('work');r=w/'turn1064_recovery'
data=json.loads((w/'uvvisible2033_custody_input.json').read_text());data['analysis_document']=json.loads((w/'infraredline2030_empirical_input.json').read_text())['analysis_document'];(w/'uvvisible2033_empirical_input.json').write_text(json.dumps(data,ensure_ascii=False))
s=(r/'InfraredLineIntensityValidationProgram2030.lean').read_text().replace('InfraredLineIntensity','UVVisibleLineIntensity').replace('infraredline2030','uvvisible2033');(r/'UVVisibleLineIntensityValidationProgram2033.lean').write_text(s)
s=(w/'prepare_infraredline2032_reuse.py').read_text();s=s[:s.index("s=(w/'build_infraredline2030_validation_native.py')")]
s=s.replace('infraredline2032','uvvisible2034').replace('infraredline2030','uvvisible2033').replace('InfraredLineIntensityValidationProgram2030','UVVisibleLineIntensityValidationProgram2033').replace('InfraredLineIntensityResolvedProgram2032','UVVisibleLineIntensityResolvedProgram2034').replace('InfraredLineIntensity','UVVisibleLineIntensity').replace('Infrared63-file','UV-visible3-file').replace('analytical2029_source_pin.json','uvvisible2033_source_pin.json')
(w/'bind_uvvisible2034_reuse.py').write_text(s);exec(s,{})
s=(w/'build_uvvisible2033_program_native.py').read_text().replace("visit('SFT.Chemistry.UVVisibleLineIntensityEvidence')","visit('SFT.Chemistry.UVVisibleLineIntensityValidation')").replace('uvvisible2033_program','uvvisible2034_resolved').replace('UVVisibleLineIntensityProgram2033','UVVisibleLineIntensityResolvedProgram2034')
s=s.replace("prior=Path('/Volumes/One Touch/SFT native runtime/analytical2033_program_native')/(module+'.c')","""prior=Path('/Volumes/One Touch/SFT native runtime/analytical2033_program_native')/(module+'.c')
  if not prior.exists():prior=Path('/Volumes/One Touch/SFT native runtime/analytical2033_validation_native')/(module+'.c')""")
(w/'build_uvvisible2034_resolved_native.py').write_text(s)
