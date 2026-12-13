from pathlib import Path
import json,hashlib
w=Path('work');r=w/'turn1064_recovery';H=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
report=json.loads((w/'xray1163_empirical_report.json').read_text());assert report['status']=='PASS'
assert json.loads((w/'xray1163_empirical_output.json').read_text())==json.loads((w/'xray1163_original_empirical.json').read_text())
audit=json.loads((w/'xray1163_full_audit_report.json').read_text());assert audit['status']=='PASS'
for rel,h in audit['source_sha256'].items():assert H(r/rel)==h,rel
pin=json.loads((w/'rotationalline2035_source_pin.json').read_text());verified=[]
for row in pin['files']:
 prior=w/'pinned1163'/row['path']
 if not prior.exists():continue
 current=w/'pinned_analytical2029'/row['path'];assert H(current)==H(prior)==row['sha256'],row['path'];verified.append(row)
assert len(verified)==267
# Every authority/artifact is among the hash-matched source files.
verifiedPaths={x['path']for x in verified}
s=(r/'SFT/Chemistry/XrayDiffractionAnalysis.lean').read_text()
for name in ['authorities','artifacts']:
 line=next(l for l in s.splitlines()if l.startswith('def '+name+' '));rows=json.loads('['+line.split(':= [',1)[1][:-1].replace('(', '[').replace(')',']')+']');assert all(path in verifiedPaths for path,_ in rows)
path='experiments/external_sources/chemistry/snapshots/anal-012-022-whole-subfield-v1/complete-postseal-analysis-v1.json';a=json.loads((w/'pinned_analytical2029'/path).read_text());surf=a['source_surface'];data=json.loads((w/'rotationalline2035_empirical_input.json').read_text());data['source_prefix']=dict(count=surf['unique_artifact_count'],bytes=surf['unique_source_bytes'],pages=surf['pdf_page_count'],htmls=surf['html_document_count'],vector_hash=a['complete_result_vector_sha256']);(w/'rotationalline2036_resolved_input.json').write_text(json.dumps(data,ensure_ascii=False))
(w/'rotationalline2036_reused_source_evidence.json').write_text(json.dumps(dict(status='PASS',prior_actual_native_output_sha256=H(w/'xray1163_empirical_output.json'),prior_original_output_sha256=H(w/'xray1163_original_empirical.json'),prior_full_native='xray1163_empirical_report.json',same_native_source=audit['source_sha256'],same_source_files=verified,reused_operation='SFT.Chemistry.XrayDiffractionAnalysis.sourcePrefix',source_prefix=data['source_prefix'],remaining_fresh='Rotational91-row reconstruction, all eight own targets, full custody/isolation comparison and original controls'),indent=2)+'\n')
s=(r/'RotationalSpectrumLineValidationProgram2035.lean').read_text().replace('work/rotationalline2035_empirical_input.json','work/rotationalline2036_resolved_input.json')
s=s.replace(' let source ← IO.ofExcept (RotationalSpectrumLineAnalysis.sourcePrefix analysis files)',''' let held ← IO.ofExcept (field input "source_prefix")
 let source : XrayDiffractionAnalysis.SourcePrefix := ⟨← IO.ofExcept (held.getObjValAs? Nat "count"),
  ← IO.ofExcept (held.getObjValAs? Nat "bytes"),← IO.ofExcept (field held "pages" >>= convert 10),
  ← IO.ofExcept (field held "htmls" >>= convert 10),← IO.ofExcept (text held "vector_hash")⟩''')
(r/'RotationalSpectrumLineResolvedProgram2036.lean').write_text(s)
