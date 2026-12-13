"""Exercise the project refusal path without a compiler or real build cache."""
import runpy, subprocess, unittest
from pathlib import Path
from unittest.mock import patch
import slot

class Admission(unittest.TestCase):
 def test_refuse_before_toolchain(self):
  for free,normal in [(37,True),(167,True),(300,False)]:
   with self.subTest(free=free,normal=normal), patch.object(slot,'sample',return_value=({},free*slot.GIB,512*slot.GIB,normal)), patch.object(subprocess,'Popen',side_effect=AssertionError('unexpected launch')) as start:
    with self.assertRaises(SystemExit) as stop:
     runpy.run_path(str(Path(__file__).with_name('project-build.py')))
    self.assertEqual(stop.exception.code,75)
    start.assert_not_called()
