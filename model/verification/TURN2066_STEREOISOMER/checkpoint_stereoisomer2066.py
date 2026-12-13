from pathlib import Path
import json,hashlib,datetime
w=Path('work');r=w/'turn1064_recovery';now=datetime.datetime.now(datetime.timezone.utc).isoformat();e=r/'verification/TURN2066_STEREOISOMER'
receipt=json.load(open(r/'verification/TURN2066_STEREOISOMER_COMPLETION.json'));assert receipt['status']=='complete'
with (r/'TIMELINE.txt').open('a') as f:f.write(f'''
TURN2066 — {now} — Stereoisomer enumeration complete; 1,383 entries
1. Classified previous turn as progress: COMP004 registered and checkpoint e34cdd6005b512431f085e5ed047a36cc129b4a5 remotely/canonically verified. Ran canonical current_step.py; preserved its live handle while drive access completed, read the current local authorized_action and continued COMP005 only. No running scientific work was restarted.
2. Read actual pinned enumerate_stereoisomers and source005grammar. Implemented original positive-centre list,duplicate/out-of-range guard, complete ordered two-fibre product, zip assignment, original atom reconstruction, original retained bonds, canonical first-representative collection and sorted output. Reused existing exact graph/code/order,distinct-images and canonical retention definitions. No changes to V3 or new model criteria.
3. Core13 declarations passed empty-axiom. Proved both directions of complete fibre-assignment membership and assignment length. Added fibreWordCount=2^n, distinct from the quotient's class count. Proved source atom reconstruction preserves element,isotope,charge hand and magnitude while assigning orientation, and graph reconstruction retains bonds. An initial generic cases tactic introduced Quot.sound; nested split attempts encountered do/Boolean reflection terms. Explicit cases on the original five guards plus Except.ok injectivity removed the dependency without changing any executable behavior. Corrected a definitional length goal in the count proof. Final fields3 declarations pass empty-axiom.
4. Reused ConstitutionalIsomerCollection's exact first-representative key relation and sorting membership. Proved stereo collection-key equivalence,row origins,every returned stereo graph generated and every generated canonical class returned. Collection5 declarations passed first build with empty dependencies. These proofs follow the actual source loop and original canonical resource behavior.
5. Generated original eight-axis256grammar/evidence. Grammar59 passed. The inherited evidence template initially used carrier instead of the actual constitution field; corrected it and its generator. Evidence21 passed empty-axiom. Prepared and executed1,372 exact original/native comparisons: every centre subset on all75simple carbon graphs through four vertices, reverse centre ordering,duplicate/out-of-range lists,and7isotope/charge/element/orientation/bond variants. Complete representative labels,bonds and ordering all match. No source results were substituted into the Lean constructor.
6. Read the actual source005independent analysis and its pinned PubChem5288826record, including the actual Absolute/Connectivity scalar SMILES descriptors. Reused the existing source property-default helper and scalar string adapter; translated last-assignment property projection,exact marker count and comparison. Analysis7,Experiment15,Validation10 passed empty-axiom. The two native builds needed compiled ResonanceEquivalent dependencies for the existing adapter; preserved both live bounded jobs and their resulting objects. Observed about1.2GiB each during compilation; no limits changed and no scientific validation was restarted.
7. Native256programme matches original own005manifest,registration,decisions,closure andcontrols. Original independent validator accepts it and rejects omitted candidate,extra survivor andfailed control. Own nativeanalysis matches7summaryfields/8targets and the actual stereo marker count. Its four adverse cases reject omitted target,absent record,below-five-marker descriptor and equal descriptors withfive markers. Native12downstream fields and originalprogramme/registration match the existing isolated component harness. Original TargetVault positional-binding exception remains; original_full_empirical_replay_passed=false. Shared59artifact native prefix reused without replay.
8. Verified133current audited declarations have empty dependencies,all source hashes match,the actualnative outputs equal originaloutputs andall registered scientific dependencies are complete. Registered COMP005 before its dependant:1382→1383 complete,1398pending,0in_progress. Updated correspondence,imports/audit,countdisplays and paper; explicit reused completion evidence includes COMP003/004. Next cursor:SFT-CHEM-CONFORMER-ENUMERATION-006. All scientific jobs terminal. No goal controls changed.
9. Prepared mathematical manuscript/checkpoint for GitHub; retain active goal toward1500 and its full-package author-review pause. No Zenodo publication authorized for this checkpoint.
''')
with (r/'ZENODO_PAPER_DRAFT.txt').open('a') as f:f.write('''
Stereoisomer enumeration: complete fibre assignments and exact graph quotient

The original operation consumes the held constitutional graph G and its positive centre positions C=(c₁,…,c_k). It rejects a repeated centre or a position exceeding the atom support. It then generates the full ordered product

H₀=[[]],
H_{k+1}=map(cons(fibre-a),H_k) ++ map(cons(fibre-b),H_k).

The native soundness and completeness proofs establish that a word occurs in H_k exactly when every position is assigned one of those two original fibres. The length proof gives |word|=k, and the census recurrence yields

|H₀|=1,
|H_{k+1}|=2|H_k|,
|H_k|=2^k.

This is the pre-quotient assignment count, not an unconditional claim that there are2^k distinct stereoisomers. Exact graph identity determines which assignments share a canonical class.

For a generated word h, the original assignment is zip(C,h). At atom position i, the reconstructed orientation is

orientation_h(i)=h_j if i=c_j,
orientation_h(i)=orientation_G(i) if i is not assigned.

Reconstruction uses the original ExactAtom constructor. Its proof preserves the element,isotope support,charge hand andcharge magnitude exactly; only the supplied orientation field changes. The original bond list is retained exactly. Thus each generated candidate G_h is built from the fixed constitutional graph with the original held fibre assignment, without a new element,bond or charge rule.

Each G_h is passed to the existing canonical graph code K. The source retains the first representative for each key and returns representatives in sorted-key order. The native collection theorem establishes

keys(collectStereo(H,U))=keys(U)∪{K(G_h):h∈H and the original construction/code operations return G_h,K(G_h)}.

The corresponding row-origin and sorted-membership proofs give both final directions: every returned stereo graph comes from an actual generated fibre assignment, and every generated canonical class has a representative in a successfully completed result. This implements the original exact graph quotient. No separate manual symmetry exception or count-only output replaces the construction. The source's canonical enumeration budget and exhaustion error are propagated unchanged.

The empty centre list is retained: H₀ contains one empty assignment, so the source reconstructs the graph with its original orientations and returns its canonical representative. Duplicate and out-of-range centre lists return the original stereocentre-support error. All1,372 native comparisons match the pinned source's full representative atom/bond data and ordering, including empty/reversed/invalid centre lists and explicit isotope,charge,orientation and bond-label preservation cases.

COMP005's original256-candidate programme,closure,controls andregistration agree exactly with the source. Its external comparison reads the original PubChem5288826 Absolute and Connectivity SMILES strings, counts the literal@markers in the Absolute reading and checks

Absolute≠Connectivity and count_@(Absolute)≥5.

That observational comparison is retained downstream of the model's generated graph law. The native result reproduces all7summaryfields and8registered targets. Omitted targets,absent records,too few markers and equal readings are rejected. The original TargetVault constructor exception is retained, while12downstream component fields match separately; successful full empirical entrypoint replay is not asserted.

Stereoisomer Enumeration is complete. The cumulative count is1,383of2,781 source entries. All133 own audited declarations have empty transitive Lean axiom dependencies. Existing molecular-carrier,canonical-code,order and first-representative proofs are reused.

Original source: commit76f1b34e9e9682989adcbb088797b4ae4ce4fcf1, sft/chemistry/computational_chemistry_laws_v1.py:enumerate_stereoisomers,ExactAtom,MolecularGraph and LAW_ROWS005; computational_chemistry_batch_v1.py:SPECS_BY_NUMBER005; computational_chemistry_validation_v1.py:_props,_independent_surface005,exact_analysis and ComputationalChemistryValidator.validate. Native implementation/proofs: SFT/Chemistry/StereoisomerEnumeration.lean (handCensusSound,handCensusComplete,handCensusExact,assignmentLength), StereoisomerFields.lean (atomReconstruction,candidateRetainsBonds,fibreWordCount), StereoisomerCollection.lean (collectedStereoKeysExact,collectedStereoRowOrigin,everyReturnedStereoGenerated,everyGeneratedStereoClassReturned), StereoisomerEnumerationGrammar.lean, StereoisomerEnumerationEvidence.lean, StereoisomerEnumerationAnalysis.lean, StereoisomerEnumerationExperiment.lean and StereoisomerEnumerationValidation.lean. Reused collection proofs: SFT/Chemistry/ConstitutionalIsomerCollection.lean. Evidence: verification/TURN2066_STEREOISOMER_COMPLETION.json and verification/TURN2066_STEREOISOMER. Chronology: TIMELINE.txt TURN2066.
''')
p=r/'ZENODO_PAPER_DRAFT.txt';t=p.read_text();a=t.index('\nStereoisomer enumeration: complete fibre assignments and exact graph quotient\n');tail=t[a:]
for old,new in [('are2^k','are 2^k'),('andcharge','and charge'),('All1,372','All 1,372'),("original256-candidate","original 256-candidate"),('PubChem5288826','PubChem 5288826'),('literal@markers','literal @ markers'),('all7summaryfields and8registered','all 7 summary fields and 8 registered'),('while12downstream','while 12 downstream'),('is1,383of2,781','is 1,383 of 2,781'),('All133','All 133'),('commit76','commit 76')]:tail=tail.replace(old,new)
p.write_text(t[:a]+tail)
mods=list(json.load(open(w/'stereoisomer2066_full_audit_report.json'))['source_sha256'])
paths=mods+['StereoisomerProgram2066.lean','StereoisomerEntryProgram2066.lean','StereoisomerAnalysisProgram2066.lean','StereoisomerCustodyProgram2066.lean','SFT.lean','Audit.lean','reference/CORRESPONDENCE.json','COVERAGE.json','README.md','docs/assets/sft-banner.svg','TIMELINE.txt','ZENODO_PAPER_DRAFT.txt','CONTINUATION_STATE.json','verification/TURN2066_STEREOISOMER_COMPLETION.json']+[str(p.relative_to(r))for p in e.iterdir()if p.is_file()]
frozen=Path('/Volumes/One Touch/SFT native runtime/checkpoint2066_files');manifest=[]
for rel in dict.fromkeys(paths):
 b=(r/rel).read_bytes();p=frozen/rel;p.parent.mkdir(parents=True,exist_ok=True);p.write_bytes(b);manifest.append(dict(path=rel,file=str(p),bytes=len(b),sha=hashlib.sha1(b'blob '+str(len(b)).encode()+b'\0'+b).hexdigest()))
(w/'checkpoint2066_manifest.json').write_text(json.dumps(manifest,indent=2));print('Frozen',len(manifest),'paths',sum(x['bytes']for x in manifest),'bytes;1383complete')
