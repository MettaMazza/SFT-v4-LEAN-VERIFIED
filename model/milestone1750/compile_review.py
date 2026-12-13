from compile_new import *
dest=root/'milestone1750'
src=dest/'review/Run.lean'
tag='Review1750Run'
def main():
 cursor=read(root/'CONTINUATION_STATE.json')['translation_cursor']
 assert cursor['position']==1750
 prior=out/(tag+'.json')
 cached=read(prior) if prior.exists() else None
 if not (cached and cached['exit']==0 and cached['spec']['source']==sha(src)):
  imports={m:sha(stage/(m.replace('.','/')+'.olean')) for m in re.findall(r'(?m)^import (SFT\.\S+)',src.read_text())}
  assert len(imports)==260
  with capacity():check(tag,src,imports,[src])
 with (root/'TIMELINE.txt').open('a') as f:f.write('\nLean accepted the integrated review driver for positions 1501–1750. Historical programs were not executed. The milestone remains on hold for packaging and report.\n')
if __name__=='__main__':main()
