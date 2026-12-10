"""Assemble a local review copy, preserving all relative reading links."""
from pathlib import Path as P
import zipfile,hashlib,json,os,re,urllib.parse,subprocess,tempfile,sys
from review_build import modules,checks,drivers,h,d,parent_review
files={}
def add(p):
 p=P(os.path.normpath(p))
 assert not p.is_absolute() and '..' not in p.parts
 files[str(p)]=p.read_bytes()
for p in [d/'parent_manifests.py',d/'parent-manifests.json',d/'parent_review.py',d/'parent-evidence.json',d/'dependencies.json',*parent_review.local_files()]:add(p)
files[str(d/parent_review.manifest_name)]=parent_review.release()
for p in modules():add(p)
for src,log in checks.items():
 add(src)
 if log:add(log)
for src in drivers:add(src)
for src in [h/'recurrence_review.py',h/'compare_vacuum.py',h/'vocabulary.py']:add(src)
for src in [h/'recurrence-evidence.json',h/'vacuum-comparison.json',h/'test_recurrence.py',*h.glob('VacuumRecurrence*.verified.json')]:add(src)
import loop_sources
for path in loop_sources.evidence():add(path.relative_to(P.cwd()))
cr=h/'closure-run'
for pat in ['audit-*.json','audit-*.lean','audit-*.log','Report.html','reader.jsonl','rows.jsonl','verify.py','registration-extract.json','imports.json']:
 for path in cr.glob(pat):add(path)
add(h/'closure-evidence/evidence.json')
add(h/'vacuum-comparison-expanded.json')
for row in json.loads((cr/'registration-extract.json').read_bytes())['claims']:
 if row['claim_id'] in {x['id'] for x in json.loads((h/'closure-evidence/evidence.json').read_bytes())['recurrence']}:
  add(row['completion_evidence'])
import proton_sources
for path in proton_sources.evidence():add(path.relative_to(P.cwd()))
import majorana_sources
for path in majorana_sources.evidence():add(path.relative_to(P.cwd()))
add(d/'test_majorana.py')
import grand_sources
grand_sources.verify()
for path in grand_sources.evidence():add(path.relative_to(P.cwd()))
for name in ['proof_ledger.py','proof-logs.json','proof-ledger.json','grand_sources.py','grand-history.json']:add(d/name)
for name in json.loads((d/'proof-logs.json').read_bytes()):add(name)
import critical_sources,successors,reconciliation
for src in reconciliation.evidence():add(src.relative_to(P.cwd()))
add(d/'selection_binding.py');add(d/'selection-binding.json');add(d/'test_selection_binding.py')
add(d/'reconciliation.py');add(d/'reconciliation.json')
for name in ['pending.py','pending.json','test_pending.py']:add(d/name)
for src in successors.evidence():add(src.relative_to(P.cwd()))
import measurement_sources
for path in measurement_sources.evidence():add(path.relative_to(P.cwd()))
import host_sources
for path in host_sources.evidence():add(path.relative_to(P.cwd()))
import demon_sources
for path in demon_sources.evidence():add(path.relative_to(P.cwd()))
import formal_sources
for path in formal_sources.evidence():add(path.relative_to(P.cwd()))
import remaining_sources
for path in remaining_sources.evidence():add(path.relative_to(P.cwd()))
import other_sources
for path in other_sources.historical_files():add(path.relative_to(P.cwd()))
for path in other_sources.evidence():add(path.relative_to(P.cwd()))
import label_sources
for path in label_sources.evidence():add(path.relative_to(P.cwd()))
import thermal_pair
for path in thermal_pair.evidence():add(path.relative_to(P.cwd()))
add(d/'thermal_pair.py')
import regge_sources
for path in regge_sources.evidence():add(path.relative_to(P.cwd()))
add(d/'regge_sources.py');add(d/'regge-excerpt.txt')
assert regge_sources.excerpt(P('ZENODO_PAPER_DRAFT.txt').read_text())==(d/'regge-excerpt.txt').read_text()
import cosmic_sources
add(d/'cosmic_sources.py');add(d/'cosmic-excerpt.txt')
assert cosmic_sources.excerpt(P('ZENODO_PAPER_DRAFT.txt').read_text())==(d/'cosmic-excerpt.txt').read_text()
import common_sources
for path in common_sources.saved_files():add(P('verification')/path.name)
add(d/'common_sources.py');add(P('SFT/Physics/CommonMeasuredRecords.lean'))
add(d/"successors.py");add(d/"successors.json")
for src in critical_sources.evidence():add(src.relative_to(P.cwd()))
for src in [d/'critical_sources.py',d/'weak_sources.py',P('SFT/Physics/ElectroweakMeasuredRecords.lean'),h/'decision-trace/direction.log',d/'helium_sources.py',P('SFT/Physics/ThermalObservationRecords.lean'),P('SFT/Physics/ThermalMeasuredRecords.lean'),d/'selection.py',d/'selection.json',d/'census.py',d/'versions.py',d/'git_evidence.py',P('SFT/Physics/ProtonRadiusRecords.lean'),P('SFT/Physics/StellarObservationRecords.lean')]:add(src)
with tempfile.TemporaryDirectory() as tmp:
 ref=P(tmp)/'reference'
 inputs=P(tmp)/'inputs.zip'
 subprocess.run([sys.executable,'-B',d/'census.py',ref,'--export',inputs],check=True)
 for suffix,name in [('', 'physics.jsonl'),('.seals','seals.json'),('.versions','versions.json')]:
  if P(str(ref)+suffix).read_bytes()!=(d/name).read_bytes():raise ValueError(name)
 files[str(d/'inputs.zip')]=inputs.read_bytes()
for p in ['lean-toolchain',h/'review_build.py',h/'ProtocolFields.lean',h/'vocabulary.json',h/'restored.sha256',h/'build-restored.sh',h/'verify-restoration.sh',h/'generated-check.sh',h/'continuity-check.sh']:add(p)
for line in (h/'restored.sha256').read_text().splitlines():
 sha,p=line.split('  ',1);add(p)
 assert hashlib.sha256(files[p]).hexdigest()==sha,p
for row in json.loads((h/'restoration.json').read_text())['rows']:
 for k in ['originals','implementation']:
  for p,sha in row[k].items():
   add(h/p);assert hashlib.sha256(files[os.path.normpath(h/p)]).hexdigest()==sha
for name in ['cycle.json','readings.log','physics.jsonl','versions.json','seals.json','residuals.log']:
 add(d/name)
for p in [h/'adverse-review/chronometers.txt',h/'decision-trace/versions.log',h/'adverse-review/compare.log']:add(p)
# Carry the original source trail and its dated interpretation with the correction.
k=str(h/'return/Restored.html')
s=P(k).read_text()
files[k]=s.encode()
report=h/'decision-trace/Report.html'
history=report.read_text().replace('<h1>How fourteen', '<p>Earlier investigation. See the <a href="../return/Restored.html">restored comparisons</a> for subsequent work.</p><h1>How fourteen',1)
files[str(report)]=history.encode()
for url in re.findall('href="([^"]+)"',history):
 if not url.startswith(('#','https:')):
  ref=report.parent/urllib.parse.unquote(url.split('#')[0])
  if os.path.normpath(ref) not in files:add(ref)
for url in re.findall('href="([^"]+)"',s):
 if not url.startswith(('#','https:')):assert os.path.normpath(h/'return'/urllib.parse.unquote(url.split('#')[0])) in files,url
for url in re.findall('href="([^"]+)"',(h/'Restored.html').read_text()):
 if not url.startswith('#'):assert os.path.normpath(h/urllib.parse.unquote(url)) in files,url
files['START_HERE.txt']=b'''Maria Smith | Smithian Fold Theory | Historical mathematics

10 December closure. Open historical-fidelity/closure-run/Report.html.
All 256 requested names have clean Lean reports. The three recurrence
entries are registered and all 87 expanded cases matched. This supersedes
older pending notes for these checks only. Use closure-run/verify.py to
check the saved evidence without running Lean.

Quantum measurement, B5 and RED-3
Open the comparison report at Quantum measurement. From the extracted root,
python3 -B historical-fidelity/review_build.py --measurement-only checks
the binary correspondence, both boundary rules, the signed Walsh comparison,
the recreated search and both later programs. Add --sources-only for source
checks without compilation. Fresh Lean verification remains pending.

Cross-host identity, A5 and B9
Open historical-fidelity/return/Restored.html at Cross-host identity.
Run python3 -B historical-fidelity/review_build.py --host-only from this
extracted root to compare the original four-state rule with full cycles,
check the new proofs and replay both later receipt versions. Add
--sources-only to omit compilation. Fresh Lean verification is pending.

Maxwell demon, B4
The physics review separates the two V1 programs, the V2 reset and both
later entries. Use python3 -B historical-fidelity/review_build.py --demon-only
from the extracted root for Lean verification. Add --sources-only to check
source evidence without compilation. New Lean replay remains pending.

Two formal flags and the subsequent observations
The physics index links the four records, both versions of their wording,
the V1 and V2 calculations, and the underlying source snapshots. Use
--formal-pairs-only with review_build.py in the extracted review to check
the new statements and rerun the two recreated validators. The new entry
points decode the record directly from the selected source bytes.
The historical reports are preserved. Fresh Lean execution is pending.

Other empirical comparisons
The remaining 58 records contain 310 fixed sentences and 39 formatted
lines. Read the pass expressions and registered results together in
historical-fidelity/return/Restored.html. The interval section derives
13 CODATA comparisons and follows four cross-entry substitutions.
Use --intervals-only with review_build.py for the new Lean checks.
The source-only mode verifies the pinned inputs and receipt arithmetic.
Fresh Lean execution remains pending.

Shared labels in the physics index
Across 176 records all 372 printed matches compare registered labels.
The first 123 share a direct wrapper. See other-evidence.json in the
same directory for the remaining 53, including checks that can reject
an otherwise matching label. All 176 have saved label equality reports.
The paired replay covers the first 123. The remaining 53 have axiom
queries and source comparisons. No fresh Lean result is claimed. See return/label-evidence.json
and return/label-lean.json under historical-fidelity. The saved reports
cover label equality. Fresh execution remains pending. In the extracted
review, --labels-only selects the axiom queries and paired controls.
Changing both targets and the prediction together probes the comparator
only. It does not create a valid registration or replace an admission.

Open historical-fidelity/Restored.html for the original exhibits and 41 reading routes.
The linked physics index includes all 347 records. From this extracted
directory, run python3 historical-fidelity/review_build.py --sources-only
to verify file hashes, follow the imports and reconstruct the three reference
files from the bundled V3 inputs and registry receipt selections. It also
checks the three recurrence source manifests, the 22 registered prerequisite
records and the two receipt generations for three affected prerequisites.
The edition 0.6 manifest and the completion records cover 166 prerequisite
module files. Saved reports cover 458 declarations in the three affected
entries. These are historical checks. See return/parent-evidence.json under
historical-fidelity for the evidence by entry.
The main V3 inputs are checked against their Git paths at commit
76f1b34e9e9682989adcbb088797b4ae4ce4fcf1. Original prerequisite inputs
are separately authenticated at 780de3a7888d69c6d1c10678a174654f3dcc0a02.
Both sets of eight source paths per claim are read from their execution
bindings. Six reconstructed manifest hashes match the certificates. The local registry
selection and reconstructed manifest lists are checked against those records.

Finite loop comparison

See historical-fidelity/return/Restored.html#loops and loop-evidence.json.
The earlier reciprocal-square sum and the later dyadic sum exchange pass
and fail when the threshold changes at depth 20. The archived receipt
matches the registered result. The added PDG calculation uses equations
10.16 and 10.24. The new Lean proofs and reader controls await replay.

Proton mass ratio

See historical-fidelity/return/Restored.html#proton for the structural
conversion, one-third calculation, muon correction and terminal relation.
The review compares both root precisions and all four inverse-alpha levels
on the same target. Seven target pairs distinguish label retention from
overlap and containment. Only the first is the archived observation.
Use --direction-only with review_build.py to check the exact fractions,
historical labels and new proofs. Fresh Lean execution remains pending.

Majorana comparison

See historical-fidelity/return/Restored.html#majorana. The comparison
separates the lightest mass, solar anchor, atmospheric splitting and
mixing weights. It records both xenon limits and the observation status.
The archived PDG review is inside inputs.zip at the path in
majorana-evidence.json. The rational witnesses are reference checks.
Use --direction-only with review_build.py for the paired Lean replay.
Fresh verification remains pending.

Ordered selection check

The review reader reconstructs all 347 stored flags and checks both copies
of the ordered ID list. The 4,887 reference cases include every single
replacement by an unselected ID. Each comparison holds the census fixed.
The digest comparison varies only the ordered IDs in the receipt payload.
See Restored.html#ordered-selection in historical-fidelity/return.
Use --receipts-only with review_build.py in the extracted review for the
Lean comparisons and named proofs. Fresh execution remains pending.

Grand Lock and the full proof inventory

Read historical-fidelity/return/Restored.html#grand for the recovered
certificate, the later correction and four pending comparator tests.
The inner control checks count, uniqueness and census membership. The
outer receipt binds the selected IDs. Neither establishes whether an
adverse label was justified. The 277 formal and 214 observation reports
belong to their historical versions.

Run python3 -B historical-fidelity/return/proof_ledger.py from the extracted
root to check the inventory without Lean. On macOS, --check open selects
whole files containing names without historical reports. --check all covers
every named query. Neither runs the full empirical comparisons. The default
full macOS review shares verified import and query checkpoints, runs the
comparisons again and requires every query file before recording completion.
Historical logs never substitute for a current checkpoint.

On macOS, historical-fidelity/return/pending.py checks the outstanding proof
map without launching Lean. Its optional --check GROUP runs a single group
serially under the memory guard. Use --check all for all eight groups. The
guard can withhold a launch. Verified checkpoints remain available across
interruptions. These checks cover named declarations only. See the proof
map in historical-fidelity/return/Restored.html.

Use --receipts-only to replay the earlier record checks and the new reader
that decodes the same bytes it submits for validation. It compares the full
output with the saved receipt. A separate diagnostic deliberately pairs
different inputs and has no standing as an admitted result. The source check
reconstructs the aggregate measurement hash and verifies the six extracted
empirical outputs against the archive from before readmission.

Use --successors-only to compile the imports for the six measured-value
successors and compare 777 named axiom reports with the saved logs. The
source check verifies the family against the pinned physics directory,
checks 58 module hashes and compares 57 required empirical field names.
The criticality log appears in both reviews and counts only once here.

Use --direction-only to replay the saved direction and version comparisons
and run the paired electroweak, common-scale, cosmic, thermal, Regge and criticality readers. The criticality check
reports failures of each empirical condition, including the exact mean check. The local inputs include both cited
PDG snapshots so the earlier reader can check their hashes. Synthetic cases
change copies of the transcriptions only. They cannot receive original seals.

The source check reconstructs the exact pooled input from both retained regions.
The full run checks the saved pooled output and reports both regional tests.
The regional comparison was specified after the pooled result was known.
Use --survey-only to compile just the survey imports and run these comparisons.

Run python3 historical-fidelity/review_build.py with the pinned Lean toolchain
to perform those checks and compile the included dependency graph from source.
The command checks named declarations for axiom dependencies and compares
program outputs, including the integrated measurement readers, against saved
records. Use --recurrence-only to isolate the three audits and their replay. The saved comparison covers six negative cases per claim. The revised reader has 29 named cases per claim and awaits fresh execution. It runs the three recurrence derivations and independent validator
against the archived candidate records, decisions, controls and seals.
It also repeats both receipt generations for work, conservation and the
first law, including 24 independent cases and all 458 named axiom checks.
Successful parent replay details are printed as JSON. No registry is edited.
It removes its temporary build on exit. The source comparison alone
does not run Lean. The archive includes both historical and reissued evidence.

This local supplement contains the focused mathematics. Some original claims
remain conditional or have counterexamples. The published census is unchanged.
Original Python files are exhibits only. Other project scripts and references
may need the full repository, pinned V3 history, or external observational data.
The review command does not certify those, the entire project or a physical result.
'''
files['REVIEW.sha256']=''.join(hashlib.sha256(v).hexdigest()+'  '+k+'\n' for k,v in sorted(files.items())).encode()
out=P('peer-review/Restored-derivations.zip')
tmp=out.with_suffix('.zip.partial')
with zipfile.ZipFile(tmp,'w',zipfile.ZIP_DEFLATED) as z:
 for k,v in sorted(files.items()):z.writestr(k,v)
with zipfile.ZipFile(tmp) as z:
 assert set(z.namelist())==set(files)
 for k,v in files.items():assert z.read(k)==v
 with tempfile.TemporaryDirectory() as extracted:
  z.extractall(extracted)
  subprocess.run([sys.executable,'-B',h/'review_build.py','--sources-only'],cwd=extracted,check=True)
  subprocess.run([sys.executable,'-B',h/'closure-run/verify.py'],cwd=extracted,check=True)
  subprocess.run([sys.executable,'-B',d/'test_loop_comparison.py'],cwd=extracted,check=True)
  subprocess.run([sys.executable,'-B',d/'test_proton.py'],cwd=extracted,check=True)
  subprocess.run([sys.executable,'-B',d/'test_majorana.py'],cwd=extracted,check=True)
  subprocess.run([sys.executable,'-B',d/'test_selection_binding.py'],cwd=extracted,check=True)
  subprocess.run([sys.executable,'-B',d/'test_pending.py'],cwd=extracted,check=True)
  subprocess.run([sys.executable,'-B',d/'proof_ledger.py'],cwd=extracted,check=True)
  subprocess.run([sys.executable,'-B',h/'review_build.py','--sources-only','--receipts-only'],cwd=extracted,check=True)
  subprocess.run([sys.executable,'-B',h/'test_recurrence.py'],cwd=extracted,check=True)
  subprocess.run([sys.executable,'-B',h/'review_build.py','--sources-only','--recurrence-only'],cwd=extracted,check=True)
tmp.replace(out)
print(out,len(files),out.stat().st_size)
