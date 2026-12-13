"""Apply the proved prefix separation lemma to pending entry censuses only."""
from pathlib import Path
import json
d=Path('milestone2250');mods=Path('SFT/MathematicsTranslation')
old='theorem distinctNamesAndOneSurvivor : joinedCheck = true := by decide +kernel'
for row in json.loads((d/'review/translation-order.json').read_bytes())['entries']:
 i=row['position']
 if i<2035:continue
 tag=row['module'].split('.')[-1]
 p=mods/(tag+'.lean')
 if (Path('milestone1500/checks')/(tag+'.json')).exists():continue
 s=p.read_text()
 if old not in s:continue
 kernel='FormalKernel' if i>=2237 else 'InformationKernel'
 a=s.index('def joinedCheck');b=s.index(old)+len(old)
 s='import SFT.MathematicsTranslation.FiniteProductCensus\n'+s[:a]+f'''def joinedCheck : Bool :=
  FiniteProductCensus.join ({kernel}.candidateRecords spec) (survivorId spec)

theorem distinctNamesAndOneSurvivor : joinedCheck = true :=
  FiniteProductCensus.{"formal" if i>=2237 else "info"} spec (by first | decide +kernel | cbv) (by decide +kernel) (by decide +kernel)'''+s[b:]
 p.write_text(s)
