from pathlib import Path
import http.server,threading,json,subprocess,os,hashlib
root=Path('work/turn1064_recovery').resolve();out=Path('work/usde_http1640').resolve();out.mkdir(exist_ok=True);requests=[];master=(root/'reference/applications/discovery-SFT-v2/MASTER.md').read_text()
class Handler(http.server.BaseHTTPRequestHandler):
 def do_POST(self):
  body=json.loads(self.rfile.read(int(self.headers['Content-Length'])))
  assert self.path=='/api/generate'
  assert body['model']=='native-validation-fixture'
  assert body['stream']is False
  assert master in body['system']
  requests.append(dict(model=body['model'],prompt_sha256=hashlib.sha256(body['prompt'].encode()).hexdigest(),system_sha256=hashlib.sha256(body['system'].encode()).hexdigest()))
  response=json.dumps(dict(done=True,response='Native validation fixture response.')).encode()
  self.send_response(200);self.send_header('Content-Type','application/json');self.send_header('Content-Length',str(len(response)));self.end_headers();self.wfile.write(response)
 def log_message(self,*args):pass
server=http.server.ThreadingHTTPServer(('127.0.0.1',11434),Handler);thread=threading.Thread(target=server.serve_forever,daemon=True);thread.start()
env=dict(os.environ,SFT_USDE_OUTPUT=str(out/'reports'))
try:
 for name in ['first','cached']:
  result=subprocess.run([str(root/'applications/discovery/run_usde.sh'),'--ollama','native-validation-fixture','--max-denom','3'],env=env,capture_output=True,timeout=30)
  (out/(name+'.stdout')).write_bytes(result.stdout);(out/(name+'.stderr')).write_bytes(result.stderr);assert result.returncode==0,(name,result.stdout,result.stderr)
  if name=='first':first_count=len(requests);assert first_count>0
  else:assert len(requests)==first_count
 report=(out/'reports/discovery_atlas_inference.md').read_text();assert 'Native validation fixture response.'in report
finally:
 server.shutdown();server.server_close();thread.join(timeout=5)
result=subprocess.run([str(root/'applications/discovery/run_usde.sh'),'--align','--max-denom','3'],env=dict(env,SFT_PARTICLE_DATA=''),capture_output=True,timeout=30);assert result.returncode==0;assert b'Found 0 alignments:'in result.stdout;assert b"'particle' library unavailable"in result.stderr
(out/'unavailable.stdout').write_bytes(result.stdout);(out/'unavailable.stderr').write_bytes(result.stderr)
Path('work/usde_http_verification1640.json').write_text(json.dumps(dict(status='PASS',mock_requests=requests,repeat_served_from_native_cache=True,full_pinned_master_in_system_prompt=True,unavailable_library_branch_passed=True,live_llm_requests=0,original_programs_executed=False),indent=2)+'\n');print('PASS native CLI HTTP request, pinned master, report, persistent cache and unavailable-data branch')
