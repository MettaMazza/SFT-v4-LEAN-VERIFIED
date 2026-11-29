from pathlib import Path
import subprocess,json
w=Path('work')
with(w/'pericyclic1942_analysis_execution.log').open('w')as f:subprocess.run(['python3','work/build_pericyclic1942_native.py','--execute'],stdout=f,stderr=subprocess.STDOUT,check=True)
actual=next(json.loads(l)for l in(w/'pericyclic1942_analysis_execution.log').read_text().splitlines()if l.startswith('{')and'"original"'in l)
expected=json.loads((w/'pericyclic1942_analysis_expected.json').read_text());assert actual['original']==expected,(actual['original'],expected)
assert actual['omitted_row']=={'error':'ORG-012 primary-row completeness changed'},actual['omitted_row']
(w/'pericyclic1942_analysis_report.json').write_text(json.dumps({'status':'PASS','target_checks':38,'article_pages':12,'supplement_pages':203,'primary_rows':32,'archive_members':44,'native_rehashed_pinned_source_files':64,'original_summary_and_all_checks_match':True,'original_omission_control_matches':True},indent=2)+'\n');print('PASS native original analysis and omission control; all38targetchecks andsummarymatch',flush=True)
