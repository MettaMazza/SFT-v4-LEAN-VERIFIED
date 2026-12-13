"""Exercise checkpoint handling in a temporary fixture. Never invoke a compiler."""
import contextlib,io,json,tempfile,unittest
from pathlib import Path as P
from unittest.mock import patch,Mock
import pending as p

class Checkpoints(unittest.TestCase):
 def setUp(self):
  stack=contextlib.ExitStack();self.addCleanup(stack.close)
  root=P(stack.enter_context(tempfile.TemporaryDirectory()))
  self.root=root;self.cache=root/'cache'/'pending-v1'
  self.a=root/'Fixture.lean';self.a.write_text('import FixtureDep\n')
  self.dep=root/'FixtureDep.lean';self.dep.write_text('-- test input\n')
  self.bin=root/'fixture';self.bin.write_text('inert fixture')
  self.data=dict(toolchain='test:v0.0',groups=[dict(group='Fixture',audit='Fixture.lean',declarations=[dict(name='Fixture.only')])])
  self.calls=[];self.stop=False;self.wrong=False
  stack.enter_context(patch.object(p,'root',root))
  stack.enter_context(patch.object(p,'inventory',return_value=self.data))
  stack.enter_context(patch.object(p.slot,'CACHE',root/'cache'))
  stack.enter_context(patch.object(p.slot,'sample',return_value=({},400*p.slot.GIB,512*p.slot.GIB,True)))
  self.probe=stack.enter_context(patch.object(p.subprocess,'check_output',side_effect=self.probe_tool))
  stack.enter_context(patch.object(p.slot,'main',side_effect=self.simulate))
  stack.enter_context(contextlib.redirect_stdout(io.StringIO()))
 def probe_tool(self,cmd,**kw):
  return str(self.bin) if cmd[0]=='elan' else 'fixture version 0.0, test'
 def simulate(self,cmd,stdout,**kw):
  self.assertEqual(kw['expected_binary'],self.bin.resolve())
  if cmd==['--version']:
   stdout.write(b'fixture version 0.0, test');return 0
  self.calls.append(cmd[-1])
  if '-o' in cmd:
   dest=P(cmd[cmd.index('-o')+1]);dest.write_bytes(b'fixture')
   dest.with_suffix('.ir').write_bytes(b'auxiliary')
  else:
   self.assertTrue((P(kw['env']['LEAN_PATH'])/'FixtureDep.olean').is_file())
   if self.stop:return 75
   stdout.write(b"unexpected output\n" if self.wrong else b"'Fixture.only' does not depend on any axioms\n")
  return 0
 def check_group(self):p.run({'Fixture'},self.data)
 def test_withheld_before_probe(self):
  for state in [({},41*p.slot.GIB,512*p.slot.GIB,True),({},400*p.slot.GIB,512*p.slot.GIB,False)]:
   with patch.object(p.slot,'sample',return_value=state),self.assertRaises(SystemExit):self.check_group()
  self.probe.assert_not_called();self.assertEqual(self.calls,[])
 def test_exclusive(self):
  with tempfile.TemporaryDirectory() as tmp,p.session(tmp,self.data['toolchain']):
   with self.assertRaises(BlockingIOError):self.check_group()
  self.assertEqual(self.calls,[])
 def test_changed_input_before_completion(self):
  with tempfile.TemporaryDirectory() as tmp,p.session(tmp,self.data['toolchain']) as (process,finish,_):
   process(self.dep);process(self.a,['Fixture.only'])
   self.dep.write_text('-- different source')
   with self.assertRaises(ValueError):finish('fixture')
  self.assertFalse(list(self.cache.glob('verified-*')))
 def test_coverage(self):
  import proof_ledger as ledger
  self.data['groups'][0]['open_names']=['Fixture.only']
  self.data['groups'].append(dict(group='Saved',audit='Saved.lean',open_names=[]))
  self.assertEqual(ledger.selected(self.data,'open'),{'Fixture'})
  self.assertEqual(ledger.selected(self.data,'all'),{'Fixture','Saved'})
  with self.assertRaises(ValueError):ledger.require_queries(self.data,['Fixture.lean'])
  ledger.require_queries(self.data,['Fixture.lean','Saved.lean'])
 def test_interruption(self):
  self.stop=True
  with self.assertRaises(SystemExit):self.check_group()
  self.assertFalse(list(self.cache.glob('verified-*')))
  self.stop=False;self.check_group();self.check_group()
  self.assertEqual(self.calls,['FixtureDep.lean','Fixture.lean','Fixture.lean'])
 def test_changed_input_or_binary(self):
  self.check_group();self.dep.write_text('-- altered input');self.check_group()
  self.bin.write_text('altered fixture');self.check_group()
  self.assertEqual(self.calls,['FixtureDep.lean','Fixture.lean']*3)
 def test_damaged_artifacts(self):
  self.check_group()
  next(self.cache.glob('*/FixtureDep.ir')).unlink()
  self.check_group()
  self.assertEqual(self.calls,['FixtureDep.lean','Fixture.lean']*2)
  for path in self.cache.glob('*/output.log'):
   if path.read_bytes():path.write_bytes(b'unexpected output')
  self.check_group();self.assertEqual(len(self.calls),5)
 def test_wrong_report(self):
  self.wrong=True
  with self.assertRaises(ValueError):self.check_group()
  self.assertFalse(list(self.cache.glob('verified-*')))
 def test_unchanged_object_changed_audit(self):
  self.check_group();self.a.write_text('import FixtureDep\n-- changed check\n')
  self.check_group();self.assertEqual(self.calls,['FixtureDep.lean','Fixture.lean','Fixture.lean'])

class Guard(unittest.TestCase):
 def setUp(self):
  stack=contextlib.ExitStack();self.addCleanup(stack.close)
  stack.enter_context(patch.object(p.slot,'CACHE',P(stack.enter_context(tempfile.TemporaryDirectory()))))
  self.lookup=stack.enter_context(patch.object(p.slot.sp,'check_output',return_value='fixture'))
  self.child=Mock(pid=42);self.child.poll.return_value=None
  self.launch=stack.enter_context(patch.object(p.slot.sp,'Popen',return_value=self.child))
  self.good=({},400*p.slot.GIB,512*p.slot.GIB,True)
  stack.enter_context(contextlib.redirect_stderr(io.StringIO()))
 def test_refusal(self):
  with patch.object(p.slot,'sample',return_value=({},40*p.slot.GIB,512*p.slot.GIB,True)):
   self.assertEqual(p.slot.run_guarded(lambda:0),75)
  self.lookup.assert_not_called()
  self.launch.assert_not_called()
 def test_pressure_during_lookup(self):
  with patch.object(p.slot,'sample',side_effect=[self.good,({},40*p.slot.GIB,512*p.slot.GIB,True)]):
   self.assertEqual(p.slot.run_guarded(lambda:0),75)
  self.lookup.assert_called_once()
  self.launch.assert_not_called()
 def test_pressure_after_launch(self):
  with patch.object(p.slot,'sample',side_effect=[self.good,self.good,({42:1,77:1},40*p.slot.GIB,512*p.slot.GIB,False)]):
   self.assertEqual(p.slot.run_guarded(lambda:0),75)
  self.child.terminate.assert_called_once();self.child.wait.assert_called_once()
 def test_cancel_during_launch(self):
  with patch.object(p.slot,'sample',return_value=self.good):
   self.assertEqual(p.slot.run_guarded(lambda:15 if self.launch.called else 0),143)
  self.child.terminate.assert_called_once();self.child.wait.assert_called_once()
 def test_monitor_error(self):
  with patch.object(p.slot,'sample',side_effect=[self.good,self.good,OSError('sample failed')]),self.assertRaises(OSError):
   p.slot.run_guarded(lambda:0)
  self.child.terminate.assert_called_once();self.child.wait.assert_called_once()
 def test_normal_exit(self):
  self.child.poll.return_value=0;self.child.returncode=0
  with patch.object(p.slot,'sample',return_value=self.good):
   self.assertEqual(p.slot.run_guarded(lambda:0),0)
  self.child.terminate.assert_not_called()

if __name__=='__main__':unittest.main()
