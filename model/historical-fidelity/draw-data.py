"""Read the archived literal dataset without loading the historical program."""
import ast,json,pathlib,sys
P=pathlib.Path
src=P('publication/emergency/riemann-comparison/original-snapshots/SFT-v1/secondary_investigation/lotto_historical_data.py')
tree=ast.parse(src.read_text())
rows=ast.literal_eval(next(s.value for s in tree.body if isinstance(s,ast.Assign) and s.targets[0].id=='DRAWS'))
data='namespace HistoricalDraws\ndef archived : List (String × List Nat × Nat) := [\n'+',\n'.join(' ('+json.dumps(r['date'])+','+str(r['main'])+','+str(r['bonus'])+')' for r in rows)+']\nend HistoricalDraws\n'
p=P('SFT/Historical/DrawData.lean')
if '--write' in sys.argv:p.write_text(data)
assert p.read_text()==data
print(len(rows),'archived draws in source order')
