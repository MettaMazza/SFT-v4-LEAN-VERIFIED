from pathlib import Path
import json,re,hashlib,ast
first=Path('work/max_full_reports1638');rebuilt=Path('work/max_rebuilt_reports1638');rows=[]
for p in sorted(first.iterdir()):
 b=p.read_bytes();assert b==(rebuilt/p.name).read_bytes(),p.name
 rows.append(dict(file=p.name,bytes=len(b),sha256=hashlib.sha256(b).hexdigest()))
assert len(rows)==8
for n in ['auto_extend_report.md','cross_identities.md','sector_scan.md','unclaimed_census.md']:
 assert (first/n).read_bytes()==Path('work/turn1064_recovery/verification/APPLICATION_DISCOVERY1605/native_artifacts',n).read_bytes(),n
for a,b in [('predictions_dashboard.md','predictions1637.md'),('falsification_register.md','falsification1637.md')]:assert (first/a).read_bytes()==Path('work',b).read_bytes(),a
clean=lambda s:re.sub(r'\b\d+\.\ds\b','<elapsed>',s)
assert clean(Path('work/max_full1638.log').read_text())==clean(Path('work/max_rebuilt1638.log').read_text())
text=Path('work/max_rebuilt1638.log').read_text()
expected=['PREDICTIONS DASHBOARD','DEEP AXIS 1','SECTOR SCAN','CROSS-SECTOR IDENTITY MINING','ORBIT CENSUS','FALSIFICATION REGISTER','AUTO-EXTEND','RUNNING CURVES','UNCLAIMED STRUCTURE CENSUS']
actual=[x.split(' — ')[0]for x in re.findall(r'^MODE: (.*)$',text,re.M)];assert actual==expected,actual
assert '490050 expressions' in text and '7140 rationals' in text and 'depths 0..56' in text
assert re.search(r'RETURNS_ONE\s+43090 of 490050',text)
assert re.search(r'FIXED\s+40368 of 490050',text)
assert re.search(r'CYCLE\s+406592 of 490050',text)
assert 'Longest cycle found: 96' in text and 'Max period: 106' in text and 'Max transient: 6' in text
assert Path('work/max_console_check1638.log').read_text().count('PASS ')==10
assert 'PASS both full-range CSVs' in Path('work/max_defaults1638.log').read_text()
report=dict(status='PASS',fixtures=10,mode_order=actual,deep_axis=dict(expressions=490050,returns_one=43090,fixed=40368,cycles=406592,unresolved=0,longest_cycle=96),orbit_census=dict(rationals=7140,max_period=106,max_transient=6),running_depth=56,reports=rows,clean_rebuild_stdout_equal_except_elapsed=True,original_programs_executed=False)
Path('work/max_verification1638.json').write_text(json.dumps(report,indent=2)+'\n');print('PASS nine modes, ten fixtures, eight report byte comparisons and clean-build stdout')
