from pathlib import Path
import json,hashlib,datetime,shutil
w=Path('work');r=w/'turn1064_recovery';now=datetime.datetime.now(datetime.timezone.utc).isoformat();e=r/'verification/TURN2070_MOLECULAR_SIMILARITY'
assert json.load(open(r/'verification/TURN2070_MOLECULAR_SIMILARITY_COMPLETION.json'))['status']=='complete'
shutil.copyfile('/Volumes/One Touch/SFT native runtime/retained circuit866 objects/relocation2069.json',e/'storage_relocation2069.json')
s=json.load(open(r/'CONTINUATION_STATE.json'));s['storage_relocation2069'].update(status='complete',relocated_bytes=2423882280,files=6,live_jobs=[]);s['storage_relocation2069']['action']='Completed with SHA256 checks before/after relocation and symlink readback. Preserve retained binaries and original symlink paths; no restart.';(r/'CONTINUATION_STATE.json').write_text(json.dumps(s,indent=2)+'\n')
with (r/'TIMELINE.txt').open('a')as f:f.write(f'''
TURN2070 — {now} — Exact Molecular Similarity and Distinction complete; 1,387 entries
1. Previous turn made progress: COMP008 registered,99file checkpoint4d1dbed8b00d629fedbc608d562479e4c9861ec0 publicly/canonically verified. Ran current_step and read authorized cursorCOMP010. Preserved live storage job46347 while source investigation proceeded. It finished with6retained binaries,2,423,882,280bytes relocated, all source/retained/symlink SHA256 checks passed. Copied its receipt into this checkpoint and marked storage continuation complete. No historical records,proofs or binaries lost.
2. Read original exact_similarity_vector,ExactSimilarityVector and source010analysis. Reused canonical graph isomorphism implementation/proofs. Implemented exact atom-label kinds,ordered endpoint atom-label/order bond kinds,unique supports,intersection/difference,PositiveCount-or-EmptyOne andfive-field assembly. Bond orientation remains outside this source's bond-kind projection; graph identity retains the original full canonical operation. No input/model change.
3. Proved string-label/kind equality soundness andreflexivity,contains iff membership,complete unique/intersection/difference membership andexact positive/empty support constructors. Initial induction rewrites redundantly rewrote already substituted Boolean cases; removed redundant rewrites. One branch substituted away its named head; used inferred variable. Core21declarations pass empty-axiom. Added uniqueHasNoDuplicates andduplicate-freeintersection/difference counts; corrected a nested induction-hypothesis name collision with a small local structural filter-membership proof. Final3set declarations pass empty-axiom.
4. Own010manifest,source programme andeight-axis256grammar prepared; corrected inherited first-axis field toactualleft. Grammar59/Evidence21 pass. Analysis6 passed independently. Experiment was initially launched before grammar evidence had finished; retained the running grammar/evidence job, then built onlyExperiment15/Validation10 after its terminal success. No successful analysis rerun orlivebuild restart.
5. Prepared all7,569ordered pairs of87graphs: all75simple carbon graphs throughfourvertices and12element,isotope,charge,orientation,Unicode andreversed-endpoint variants. Native five-field outputs match every pinned original vector, including exact identity. Existing canonical resource/error behavior reused; source outputs are not inserted into the Lean computation.
6. Translated own010similarityresponse:100unique IDs andfirst2244. Native7summaryfields/8targets match source; omitted target,absent record,duplicate IDs andwrong firstID rejected. Native256programme matches source ownmanifest,all decisions,closure andcontrols. Original independent validator accepts it andrejects omitted candidate,extra survivor andfailed control. Native12downstream components andoriginalprogramme/registration match; originalTargetVaultexception retained andfull empirical entrypoint success remainsfalse. Shared59artifact prefix reused.
7. Fresh check passes135own empty-axiom declarations with current source hashes andexact outputs. RegisteredCOMP010 immediately:1386→1387complete,1394pending,0in_progress. Updated correspondence,imports/audit,explicit counts andmathematical paper. Goal active toward1,500andfull review package; no goal controls orZenodopublication. Frozen checkpoint prepared forGitHub.
''')
with (r/'ZENODO_PAPER_DRAFT.txt').open('a')as f:f.write('''
Exact molecular similarity and distinction: complete kind-set readings

The original vector compares two held molecular graphs L and R. It forms sets of exact atom labels and bond kinds. Atom labels retain the source element, isotope, charge-hand, charge-magnitude and orientation readings. A bond kind retains its ordered endpoint atom labels and its positive order:

A(G)={label(a):a∈atoms(G)},
B(G)={(label(atom(left(b))),label(atom(right(b))),order(b)):b∈bonds(G)}.

This preserves the exact source projection. Endpoint order is retained in B(G); the bond's separate orientation field is not added to that projection. The final exact-identity reading still uses the existing full canonical graph comparison.

The native representation distinguishes atom kinds from bond kinds, corresponding to their different original tuple forms. Its constructive equality proofs establish equality of all retained label fields, and the containment theorem proves

contains(k,X)=true ⇔ k∈X.

The unique-support operation removes repeated kinds while retaining exactly the original membership set. Induction proves both

k∈unique(X) ⇔ k∈X,
PairwiseDistinct(unique(X)).

Filtering these supports yields the exact intersection and difference correspondences:

k∈intersection(X,Y) ⇔ k∈X ∧ k∈Y,
k∈difference(X,Y) ⇔ k∈X ∧ k∉Y.

The accompanying no-duplicate proofs show that intersection and difference lists formed from unique supports count distinct kinds. Repeated occurrences of an atom or bond kind therefore do not inflate these source set-cardinality readings.

Define C(0)=EmptyOne and C(n+1)=PositiveCount(n+1). The complete original vector is

shared_atom_kinds=C(|A(L)∩A(R)|),
shared_bond_kinds=C(|B(L)∩B(R)|),
left_only_kinds=C(|(A(L)∪B(L))\\(A(R)∪B(R))|),
right_only_kinds=C(|(A(R)∪B(R))\\(A(L)∪B(L))|),
exact_identity=graph_isomorphic(L,R).

The two difference readings retain direction: exchanging the graphs exchanges those readings. Empty intersections or differences return the original structural EmptyOne, while every positive cardinality is returned as its exact PositiveCount. These are the original four counts and one identity decision; no scalar similarity score, fitted weighting or threshold replaces them.

The identity reading reuses the established canonical-word theorem:

graph_isomorphic(L,R)=true ⇔ canonicalCode(L)=canonicalCode(R)

for successful original canonical evaluations. The original resource/exhaustion behavior is propagated by the same operation. The set readings and exact graph identity retain their distinct source definitions.

All 7,569 native comparisons reproduce every field of the pinned source vector. The comparison covers all ordered pairs of the complete simple-carbon graph collection through four vertices, together with element, isotope, charge, orientation, Unicode and reversed-endpoint variants. Full vector comparison includes the structural absence/positive-count distinction and exact identity, rather than checking a selected count alone.

The original eight binary grammar axes enumerate all 256 alternatives. Native decisions, controls, closure and registration agree exactly. The external comparison retains the original aspirin-similarity response and tests its full identifier list I:

|I|=|set(I)|=100 ∧ I₀=2244.

The native reconstruction reproduces all 7 summary fields and 8 target checks; omitted targets, absent records, duplicated IDs and a changed leading ID are rejected. The original TargetVault binding exception is preserved; all 12 downstream component fields are compared separately with the original component execution.

Exact Molecular Similarity and Distinction is complete. The cumulative count is 1,387 of 2,781 source entries. All 135 own audited declarations have empty transitive Lean axiom dependencies. Existing molecular-carrier and canonical-isomorphism proofs are reused.

Original source: commit 76f1b34e9e9682989adcbb088797b4ae4ce4fcf1, sft/chemistry/computational_chemistry_laws_v1.py:ExactSimilarityVector,exact_similarity_vector,ExactAtom.label and LAW_ROWS010; computational_chemistry_batch_v1.py:SPECS_BY_NUMBER010; computational_chemistry_validation_v1.py:_independent_surface010,exact_analysis,ComputationalChemistryValidator.validate. Lean: SFT/Chemistry/MolecularSimilarity.lean (labelsEqualSound,kindEqualSound,containsExact,uniqueExact,intersectionExact,differenceExact,exactOrEmpty,assemble,exactSimilarityVector), MolecularSimilaritySets.lean (uniqueHasNoDuplicates,intersectionCountsDistinct,differenceCountsDistinct), MolecularSimilarityGrammar.lean, MolecularSimilarityEvidence.lean, MolecularSimilarityAnalysis.lean, MolecularSimilarityExperiment.lean and MolecularSimilarityValidation.lean. Reused identity proof: MolecularGraphIsomorphism.lean. Evidence: verification/TURN2070_MOLECULAR_SIMILARITY_COMPLETION.json and verification/TURN2070_MOLECULAR_SIMILARITY. Chronology: TIMELINE.txt TURN2070.
''')
mods=list(json.load(open(w/'similarity2070_full_audit_report.json'))['source_sha256'])
paths=mods+['SimilarityProgram2070.lean','SimilarityEntryProgram2070.lean','SimilarityAnalysisProgram2070.lean','SimilarityCustodyProgram2070.lean','SFT.lean','Audit.lean','reference/CORRESPONDENCE.json','COVERAGE.json','README.md','docs/assets/sft-banner.svg','TIMELINE.txt','ZENODO_PAPER_DRAFT.txt','CONTINUATION_STATE.json','verification/TURN2070_MOLECULAR_SIMILARITY_COMPLETION.json']+[str(p.relative_to(r))for p in e.iterdir()if p.is_file()]
frozen=Path('/Volumes/One Touch/SFT native runtime/checkpoint2070_files');manifest=[]
for rel in dict.fromkeys(paths):
 b=(r/rel).read_bytes();p=frozen/rel;p.parent.mkdir(parents=True,exist_ok=True);p.write_bytes(b);manifest.append(dict(path=rel,file=str(p),bytes=len(b),sha=hashlib.sha1(b'blob '+str(len(b)).encode()+b'\0'+b).hexdigest()))
(w/'checkpoint2070_manifest.json').write_text(json.dumps(manifest,indent=2));print('Frozen',len(manifest),'paths',sum(x['bytes']for x in manifest),'bytes')
