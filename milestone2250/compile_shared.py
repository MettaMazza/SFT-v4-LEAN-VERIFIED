"""Compile authored family modules using the existing guarded receipt store."""
from compile_new import module
import sys
for family in sys.argv[1:]:
 for suffix in ['Observations','Reconstruction','Common','External','Independent','Execution']:
  module('SFT.MathematicsTranslation.'+family+suffix)
