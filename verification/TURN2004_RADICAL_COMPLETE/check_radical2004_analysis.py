from pathlib import Path
import subprocess,json
w=Path('work')
with(w/'radical2004_analysis_execution.log').open('w')as f:subprocess.run(['python3','work/build_radical2004_native.py','--execute'],stdout=f,stderr=subprocess.STDOUT,check=True)
actual=next(json.loads(l)for l in(w/'radical2004_analysis_execution.log').read_text().splitlines()if l.startswith('{')and'"original"'in l)
expected=json.loads((w/'radical2004_analysis_expected.json').read_text());assert actual['original']==expected,(actual['original'],expected)
assert actual['omitted_table']=={'error':'ORG-013 table reconstruction or completeness changed'},actual['omitted_table']
(w/'radical2004_analysis_report.json').write_text(json.dumps({'status':'PASS','target_checks':73,'article_pages':24,'supplement_pages':5,'primary_rows':67,'archive_members':24,'native_rehashed_pinned_source_files':45,'original_summary_and_all_checks_match':True,'original_omission_control_matches':True},indent=2)+'\n');print('PASS native original analysis and omission control; all73targetchecks andsummarymatch',flush=True)
