from pathlib import Path
import json,hashlib,shutil
w=Path('work');r=w/'turn1064_recovery';assert json.loads((r/'COVERAGE.json').read_text())['summary']['fully_reconstructed_claims']==1250
paths=['AGENTS.md','COVERAGE.json','CONTINUATION_STATE.json','reference/CORRESPONDENCE.json','TIMELINE.txt','ZENODO_PAPER_DRAFT.txt','README.md','docs/assets/sft-banner.svg','SFT.lean','Audit.lean','verification/TURN1755_REVIEW_HARDENING/REMOTE_PUBLICATION_RECEIPT.json']
for tag,n in [('socialagent', 1706), ('socialrelation', 1707), ('socialgroup', 1708), ('socialcollective', 1709), ('socialorganization', 1710), ('socialpopulation', 1711), ('socialobservation', 1712), ('socialaction', 1713), ('socialmessage', 1714), ('socialsharedrecord', 1715), ('socialcommonknowledge', 1716), ('socialcommunicationnoise', 1717), ('socialcoordination', 1718), ('socialcooperation', 1719), ('socialcompetition', 1720), ('socialconflict', 1721), ('socialbargaining', 1722), ('socialcollectiveaction', 1723), ('socialnorm', 1724), ('socialrule', 1725), ('socialinstitution', 1726), ('socialenforcement', 1727), ('socialcompliance', 1728), ('socialinstitutionalchange', 1729), ('socialtrust', 1730), ('socialreputation', 1731), ('socialtestimony', 1732), ('socialcollectiveknowledge', 1733), ('socialexpertise', 1734), ('socialmisinformation', 1735), ('socialexchange', 1736), ('socialvalue', 1737), ('socialallocation', 1738), ('socialproduction', 1739), ('socialdistribution', 1740), ('socialmobility', 1741), ('socialpower', 1742), ('socialauthority', 1743), ('socialdependency', 1744), ('socialexclusion', 1745), ('socialstratification', 1746), ('socialgatekeeping', 1747), ('socialsocialnetwork', 1748), ('socialdiffusion', 1749), ('socialsynchronization', 1750), ('socialcascade', 1751), ('socialcollectivetransition', 1752), ('socialsocialcycle', 1753), ('socialculture', 1754)]:
 audit=json.loads((w/f'{tag}{n}_full_entry_audit_report.json').read_text());assert audit['status']=='PASS'
 paths += [f'verification/TURN{n}_{tag.upper()}_COMPLETION.json']+['SFT/SocialCollectiveSystems/'+m+'.lean'for m in audit['source_sha256']]+[str(p.relative_to(r))for p in(r/f'verification/TURN{n}_{tag.upper()}').iterdir()if p.is_file()]
d=r/'verification/TURN1650_EXECUTION';d.mkdir(exist_ok=True)
for p in [w/'pinned_authority1650/receipt.json',w/'prepare_local_authority1650.py',w/'finish_local_preparation1650.py',w/'prepare_stellar_batch1651.py',w/'build_stellar_batch1651.py',w/'finish_scientific_batch1650.py',w/'prepare_stellar_docs1651.py',w/'finish_astroperiod1650_comparison.py']:
 shutil.copyfile(p,d/p.name);paths.append(str((d/p.name).relative_to(r)))
paths += [str(p.relative_to(r)) for p in (r/'verification/TURN1756_CONTINUATION').iterdir() if p.is_file()]
manifest=[]
for rel in sorted(set(paths)):
 p=r/rel;q=w/'checkpoint1754_files'/rel;q.parent.mkdir(parents=True,exist_ok=True);assert not q.exists();shutil.copyfile(p,q);b=q.read_bytes();manifest.append(dict(path=rel,file=str(q.resolve()),bytes=len(b),sha=hashlib.sha1(b'blob '+str(len(b)).encode()+b'\0'+b).hexdigest()))
(w/'checkpoint1754_manifest.json').write_text(json.dumps(manifest,indent=2)+'\n')
s=(w/'sync_checkpoint1594.py').read_text().replace('1594','1754');(w/'sync_checkpoint1754.py').write_text(s)
print('Frozen',len(manifest),'paths;',sum(x['bytes']for x in manifest),'bytes')
