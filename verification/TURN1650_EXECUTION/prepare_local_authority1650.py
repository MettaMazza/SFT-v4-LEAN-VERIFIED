from pathlib import Path
import subprocess,tarfile,json,hashlib
w=Path('work');root=w/'pinned_authority1650/ernos-labs-sft-platform';root.mkdir(parents=True,exist_ok=True);archive=w/'pinned_authority1650/authority.tar'
with archive.open('wb')as f:subprocess.run(['git','-C','/Volumes/One Touch/ernos-labs-sft-platform','archive','76f1b34e9e9682989adcbb088797b4ae4ce4fcf1','census','receipts/engine/model_admitted'],stdout=f,check=True)
with tarfile.open(archive)as t:
 assert all(not Path(x.name).is_absolute()and '..'not in Path(x.name).parts and (x.isfile()or x.isdir())for x in t.getmembers());t.extractall(root)
report={'status':'PASS','commit':'76f1b34e9e9682989adcbb088797b4ae4ce4fcf1','archive_sha256':hashlib.sha256(archive.read_bytes()).hexdigest(),'root':str(root.resolve()),'method':'git archive of exact pinned census and admitted receipt trees; unchanged root basename'}
(w/'pinned_authority1650/receipt.json').write_text(json.dumps(report,indent=2)+'\n');print(report,flush=True)
# Only not-yet-launched empirical preparations use the pinned local authority tree.
for tag,n in [('stellarenergy',1653),('stellarevolution',1654),('stellarpopulation',1655),('stellarendpoint',1656)]:
 p=w/f'prepare_{tag}{n}_empirical.py';s=p.read_text();anchor='result=BlindAstronomyBoundaryValidator('
 idx=s.index(anchor);prefix="import shutil\nlocal_root=Path("+repr(str(root.resolve()))+")\nsnapshot=local_root/spec.source_snapshot_path;snapshot.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(w/'pinned"+str(n)+"'/spec.source_snapshot_path,snapshot)\n"
 s=s[:idx]+prefix+s[idx:];s=s.replace("BlindAstronomyBoundaryValidator(Path('/Volumes/One Touch/ernos-labs-sft-platform'),spec)","BlindAstronomyBoundaryValidator(local_root,spec)");p.write_text(s)
print('Prepared local pinned source snapshots for four unstarted comparisons')
