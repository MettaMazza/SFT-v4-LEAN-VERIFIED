from pathlib import Path
import json
w=Path('work');r=w/'turn1064_recovery'
data=json.loads((w/'rotationalline2035_custody_input.json').read_text());data['analysis_document']=json.loads((w/'infraredline2030_empirical_input.json').read_text())['analysis_document'];(w/'rotationalline2035_empirical_input.json').write_text(json.dumps(data,ensure_ascii=False))
s=(r/'InfraredLineIntensityValidationProgram2030.lean').read_text().replace('InfraredLineIntensity','RotationalSpectrumLine').replace('infraredline2030','rotationalline2035');(r/'RotationalSpectrumLineValidationProgram2035.lean').write_text(s)
s=(w/'prepare_infraredline2032_reuse.py').read_text();s=s[:s.index("s=(w/'build_infraredline2030_validation_native.py')")]
s=s.replace('infraredline2032','rotationalline2036').replace('infraredline2030','rotationalline2035').replace('InfraredLineIntensityValidationProgram2030','RotationalSpectrumLineValidationProgram2035').replace('InfraredLineIntensityResolvedProgram2032','RotationalSpectrumLineResolvedProgram2036').replace('InfraredLineIntensity','RotationalSpectrumLine').replace('Infrared63-file','Rotational91-row').replace('analytical2029_source_pin.json','rotationalline2035_source_pin.json')
(w/'bind_rotationalline2036_reuse.py').write_text(s);exec(s,{})
s=(w/'build_rotationalline2035_program_native.py').read_text().replace("visit('SFT.Chemistry.RotationalSpectrumLineEvidence')","visit('SFT.Chemistry.RotationalSpectrumLineValidation')").replace('rotationalline2035_program','rotationalline2036_resolved').replace('RotationalSpectrumLineProgram2035','RotationalSpectrumLineResolvedProgram2036')
s=s.replace("prior=Path('/Volumes/One Touch/SFT native runtime/analytical2035_program_native')/(module+'.c')","""prior=Path('/Volumes/One Touch/SFT native runtime/analytical2035_program_native')/(module+'.c')
  if not prior.exists():prior=Path('/Volumes/One Touch/SFT native runtime/analytical2035_validation_native')/(module+'.c')""")
(w/'build_rotationalline2036_resolved_native.py').write_text(s)
