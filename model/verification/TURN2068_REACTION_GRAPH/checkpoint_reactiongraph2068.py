from pathlib import Path
import json,hashlib,datetime
w=Path('work');r=w/'turn1064_recovery';now=datetime.datetime.now(datetime.timezone.utc).isoformat();e=r/'verification/TURN2068_REACTION_GRAPH'
assert json.load(open(r/'verification/TURN2068_REACTION_GRAPH_COMPLETION.json'))['status']=='complete'
with (r/'TIMELINE.txt').open('a')as f:f.write(f'''
TURN2068 — {now} — Reaction Graph Generation complete; 1,385 entries
1. Previous turn made authoritative progress: COMP006 completed and104file checkpoint678a7ec6c1d3cfe787fd89022cd5e5c38c48bcfc verified publicly and canonically. Ran current_step and read current authorized_action/coverage/dependencies; continued COMP007. No live scientific job was restarted.
2. Read actual pinned computational_chemistry_laws_v1.py ReactionGraph and LAW_ROWS007, own source programme and validation branch007. Traced original catalysis_interfaces_derivation.py reaction-network base/successor and stereochemistry_organic_polymer_derivation.py reaction-family base/successor, then read their existing complete Lean proofs. Reused path-completeness, incidence origins, carrier conservation, extension paths and minimal directed bond-change proofs.
3. Added generatedProducts as held network nodes filtered by the existing reachable operation. Proved exact membership iff held node plus path witness; source transitions, carrier conservation, extension retention, complete bond-change trace, exact changed-row membership and mechanism-record separation. Eight declarations pass empty-axiom audit. Imports first failed because9canonical compiled dependency files were absent from the overlay; copied existing compiled files with hashes, without rebuilding completed proofs. Corrected the namespace for the existing filter-membership theorem.
4. Translated ReactionGraph constructor, sorted element inventory, inventory equality, balance, complete source/terminal atom supports and integer mapping test. Preserved original empty-support error and unrestricted integer mapping inputs. Initial count proof used the wrong Nat Boolean-equality eliminator; changed to existing Nat.eq_of_beq_eq_true and explicitly unfolded balanced in its equivalence proof. Initial Int default equality introduced propext/Classical.choice/Quot.sound; replaced it with exact Int.ofNat/negSucc constructor comparison using Nat equality. Final22carrier declarations pass empty-axiom.
5. Original007source manifest prepared. The grammar preparation used an incorrect field-list replacement and failed before applying the existing factored proof layout. Its subsequently launched unfactored build hit the8GiB resource cap and terminated. Preserved the terminal resource receipt; corrected the preparation match and source-axis evidence field, then rebuilt once. All256alternatives remain fully enumerated; grammar59/evidence21 declarations pass. No resource limits raised, no live scientific process killed or restarted.
6. Generated847 exact native/source ReactionGraph comparisons: every pair of11held molecule sides with7mapping variants. Compared sorted full element inventories,balance,mapping completeness and retained mapping rows, including reversed mapping order,duplicates,omission,zero/negative positions,empty sides andUnicode labels. All match.
7. Read original007 Rhea physical-line and USPTO DictReader row counts. A canonical search completed while independent work continued and found the identical existing MechanismSearchAnalysis count implementations. Removed the newly staged duplicate count adapter and reused those definitions; did not change their semantics. Analysis10,Experiment15,Validation10 declarations pass empty-axiom. Reused existing native objects,including the MechanismSearch parser and original shared59artifact prefix. Native own007summary/8targets and adverse controls compare against actual11,337,490byte Rhea and5,788,436byte USPTO files.
8. Native own256programme exactly matches pinned original manifest/decisions/controls/closure. Original independent validator accepts it and rejects omitted candidate,extra survivor andfailed control. Native analysis and12downstream component fields match; original TargetVault positional-binding exception is retained and full empirical entrypoint success is not asserted.
9. Fresh source-hash/audit/output checks pass145own declarations with empty dependencies. Registered COMP007 before its next dependent:1384→1385 complete,1396pending,0in_progress. Updated counts,correspondence,imports/audit and cumulative mathematical manuscript. Frozen checkpoint prepared for GitHub. Goal remains active toward1,500, with full review package required before its authorized pause; no Zenodo publication.
''')
with (r/'ZENODO_PAPER_DRAFT.txt').open('a')as f:f.write('''
Reaction graph generation: complete products, conserved carriers and held transition traces

The original reaction-network derivation starts with one balanced reaction incidence between retained species. Appending a balanced step retains all previous incidences and includes every new path, branch, merge or cycle generated by that step. The original reaction-family derivation groups complete balanced reactant-product maps by their shared minimal directed bond-change pattern, with mechanisms retained separately.

Let N be that held reaction network, V(N) its species support and E(N) its registered incidences. The existing incidence theorem states

(a,b)∈E(N) ⇔ ∃r∈steps(N), a∈reactants(r) ∧ b∈products(r).

The existing graph derivation establishes reachable(N,a,b)=true exactly when a complete path witness from a to b exists. The native generated product support is therefore the complete finite filter

P(N,a)=[b∈V(N) : reachable(N,a,b)].

Filtering and the existing reachability equivalence give the two directions directly:

b∈P(N,a) ⇔ b∈V(N) ∧ PathWitness(N,a,b).

Thus every returned member has an actual registered transition path, and every held terminal with such a path is retained. The initial balanced edge supplies its one-step path. Under the original network extension N→N′, the preserved species and incidences retain every old path, hence

P(N,a)⊆P(N′,a).

The registered successor accounts for new incidences through the newly appended balanced reaction; it does not replace the complete support with a major-product selection. Branches, merges, cycles and external source/product boundaries remain those of the original network construction.

For any held carrier test χ, the existing balanced-reaction ledger proves

inputCount_χ(flows(steps(N)))=outputCount_χ(flows(steps(N))).

This equality is reused directly for generated reaction networks. For each complete reaction-family map m, its bond-change pattern is exactly the generated source change trace. More explicitly,

row∈pattern(m) ⇔ row∈completeRows(m) ∧ before(row)≠after(row),
pattern(m)=sourceChanges(reaction(m)).

All changed rows remain; unchanged rows are excluded. Replacing the separately recorded mechanism leaves that pattern unchanged. This preserves the original separation between a net reaction pattern and a proposed mechanism.

The associated executable ReactionGraph carrier stores the reactant graphs, product graphs and complete mapping tuple. It rejects an empty reactant or product tuple. For each side, the source inventory visits every atom, increments the count for its exact element label and returns the dictionary entries in sorted-label order:

I(side)=sort([(e,Σ_{G∈side}Σ_{a∈atoms(G)}1[element(a)=e]) for occurring e]).

The native balance equivalence is

balanced(R)=true ⇔ I(R.reactants)=I(R.products).

The carrier mapping uses the original one-based molecule/atom positions. Let S and T be the complete source and terminal position sets, M the stored mapping tuple, and π_s,π_t its endpoint projections. The exact original test is

set(π_s(M))=S ∧ set(π_t(M))=T ∧ |M|=|S|=|T|.

No new input guard excludes an integer mapping value before this test: zero, negative, omitted and duplicate positions retain the source's actual behavior. The constructor, full sorted inventories, balance result, mapping result and stored rows agree in all 847 native comparisons, including empty sides, reordered maps and Unicode element labels.

The original eight binary grammar axes generate all 256 alternatives. Native decisions, controls, closure and registration match the pinned programme. Its independent external reconstruction counts all 36,444 Rhea text records and all 50,016 USPTO CSV data records using the source's universal-newline and default CSV rules. Quoted records and blank-record behavior are preserved by the existing row-count implementation reused from the same COMP007/009 source branch. All 8 summary fields and 8 target checks match; omitted targets, absent texts, an additional Rhea record and missing USPTO data are rejected. The original TargetVault binding exception is preserved; all 12 downstream component fields are checked separately.

Reaction Graph Generation is complete. The cumulative count is 1,385 of 2,781 source entries. All 145 own audited declarations have empty transitive Lean axiom dependencies; the established network, family, carrier and graph proofs are reused.

Original source: commit 76f1b34e9e9682989adcbb088797b4ae4ce4fcf1, sft/chemistry/computational_chemistry_laws_v1.py:ReactionGraph and LAW_ROWS007; computational_chemistry_batch_v1.py:SPECS_BY_NUMBER007; computational_chemistry_validation_v1.py:_independent_surface007,exact_analysis,ComputationalChemistryValidator.validate; catalysis_interfaces_derivation.py:SFT-CHEM-NET-REACTION-001; stereochemistry_organic_polymer_derivation.py:SFT-CHEM-ORGANIC-REACTION-FAMILY-001. Lean: SFT/Chemistry/ReactionGraphCarrier.lean (construct,elementInventory,balanced,mappingComplete,balanceExact); ReactionGraphGeneration.lean (generatedProducts,generatedProductExact,transitionsSourceBound,generatedCarrierConservation,extensionRetainsProducts,completeBondChangeTrace,changedRowsExactly,mechanismRecordSeparate); ReactionGraphGenerationGrammar.lean, ReactionGraphGenerationEvidence.lean, ReactionGraphGenerationAnalysis.lean, ReactionGraphGenerationExperiment.lean and ReactionGraphGenerationValidation.lean. Reused derivations: ReactionNetwork.lean and ReactionFamily.lean; reused external parser: MechanismSearchAnalysis.lean. Evidence: verification/TURN2068_REACTION_GRAPH_COMPLETION.json and verification/TURN2068_REACTION_GRAPH. Chronology: TIMELINE.txt TURN2068.
''')
mods=list(json.load(open(w/'reactiongraph2068_full_audit_report.json'))['source_sha256'])
paths=mods+['ReactionGraphProgram2068.lean','ReactionGraphEntryProgram2068.lean','ReactionGraphAnalysisProgram2068.lean','ReactionGraphCustodyProgram2068.lean','SFT.lean','Audit.lean','reference/CORRESPONDENCE.json','COVERAGE.json','README.md','docs/assets/sft-banner.svg','TIMELINE.txt','ZENODO_PAPER_DRAFT.txt','CONTINUATION_STATE.json','verification/TURN2068_REACTION_GRAPH_COMPLETION.json']+[str(p.relative_to(r))for p in e.iterdir()if p.is_file()]
frozen=Path('/Volumes/One Touch/SFT native runtime/checkpoint2068_files');manifest=[]
for rel in dict.fromkeys(paths):
 b=(r/rel).read_bytes();p=frozen/rel;p.parent.mkdir(parents=True,exist_ok=True);p.write_bytes(b);manifest.append(dict(path=rel,file=str(p),bytes=len(b),sha=hashlib.sha1(b'blob '+str(len(b)).encode()+b'\0'+b).hexdigest()))
(w/'checkpoint2068_manifest.json').write_text(json.dumps(manifest,indent=2));print('Frozen',len(manifest),'paths',sum(x['bytes']for x in manifest),'bytes')
