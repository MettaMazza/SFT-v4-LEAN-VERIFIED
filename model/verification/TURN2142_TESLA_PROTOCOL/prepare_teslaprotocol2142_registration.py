from pathlib import Path
w=Path('work')
s=(w/'register_cycle2140.py').read_text().replace('2140','2142').replace('cycle','teslaprotocol').replace('DissipativeCycle','TeslaResonantProtocol').replace('DISSIPATIVE_CYCLE','TESLA_PROTOCOL').replace('SocialCollectiveSystems','EngineeringTranslation').replace('SFT-SOCIAL-DISSIPATIVE-PERIOD-TWO-CYCLE-002','SFT-ENG-TESLA-RESONANT-TRANSFER-PROTOCOL-002')
s=s.replace("mods=['TeslaResonantProtocol'","mods=['NovelProtocolRecord','TeslaResonantProtocol'").replace("==12","==24").replace('source_manifest_artifacts=12','source_manifest_artifacts=24')
s=s.replace('sft/social/exact_return_laws_v1.py; sft/social/exact_return_execution_v1.py','sft/engineering/novel_translation_laws_v1.py; sft/engineering/novel_translation_execution_v1.py')
old='Exact third/two-thirds period-two orbit, complete partition and computed half-One balance. Reused Fold alternation and least-positive-period proofs; induction proves every iterate from either state stays in the two-state orbit and never reaches One or half-One. All five source fields,256 alternatives, controls, closure and independent validator with3adverses.'
new='Exact eight-field protocol_record constructor and Tesla assembly:12 common plus4 domain fields,2 upstream slots,6 controls,5 stops and all4 result classes. Universal projection proofs preserve original arguments and unperformed status with law selection false. Three original witnesses,256 alternatives, controls, closure and independent validator with3adverses.'
s=s.replace(old,new).replace("['SFT/Foundation/FoldDynamics.lean','SFT/Mathematics/ExactRatioRelations.lean']","['SFT/Chemistry/SourceExtraction.lean','SFT/Host/Text.lean']")
s=s.replace('Complete original dissipative period-two teslaprotocol and all-iterate nonarrival proofs.','Complete original Tesla protocol, its constructor and all original witnesses.').replace('PASS complete five-field period-two teslaprotocol record','PASS complete eight-field Tesla protocol record').replace(';12 pinned artifacts.',';24 pinned artifacts.')
s=s.replace('Dissipative period-two teslaprotocol registered with empty-axiom least-period and all-iterate closure proofs','Tesla protocol registered with empty-axiom constructor, exact field, control and status proofs')
# Only transition/display literals; no source constants changed.
for a,b in [('1451','1453'),('1450','1452'),('1,451','1,453'),('1,450','1,452'),('pending=1330','pending=1328'),('1,331 entries remain unfinished.','1,329 entries remain unfinished.'),('1,330 entries remain unfinished.','1,328 entries remain unfinished.')]:s=s.replace(a,b)
(w/'register_teslaprotocol2142.py').write_text(s)
(w/'teslaprotocol2142_paper_section.txt').write_text('''
Tesla resonant-transfer engineering protocol

The previously derived resonant transfer and its source-bound validation supply the two upstream scientific receipts. The engineering entry constructs the record required for testing those relations. Let C be the ordered twelve common protocol fields and T the four Tesla fields: source-drive phase history, resonator mode and boundary, receiver-load history, and stored, delivered, returned and loss carriers. The required record is the ordered concatenation
    R = C ++ T,     |C| = 12,     |T| = 4,     |R| = 16,
with no repeated field. Its upstream slots are exactly Tesla Resonant Transfer081 and Tesla Resonance Family082; the registration also retains the eight common engineering dependencies.

The source constructor takes a name n, upstream slots U, domain fields T, controls K and stops H, and returns
    P(n,U,T,K,H) = (n,U,C++T,K,H,Q,s,false),
    Q = (favourable, adverse, absent, unresolved),
    s = unperformed-until-a-source-custodied-apparatus-run-is-attached.
Projection of each of these eight coordinates recovers its source argument or the stated fixed common value. Lean proves these identities for every constructor input. The Tesla controls are drive-absent, off-resonance, disconnected-path, phase-reversed, dummy-load and independent-power-ledger, so |K|=6. The five stops are calibration-expired, unclosed-energy-ledger, undeclared-mode, unsafe-field-or-temperature and raw-record-custody-broken. The source witness equations are
    unique(R)=true,     (|K|==6)=true,     startsWith(s,"unperformed")=true.
All four outcome classes remain present, and law_selection_by_outcome=false. This is precisely V3's protocol boundary: an apparatus result requires a subsequently attached source-custodied run.

The original eight binary axes are authority, relation, record, controls, outcomes, safety, measurement and extension. Their Cartesian product has 2^8=256 candidates. Each admitted coordinate preserves sealed upstream receipts, the phase-bound connected-path ledger, all records, all controls, all four outcomes, visible halts, protocol seal before measurement, and no law rewrite. The original rejection decisions and controls are retained.

Original source: sft/engineering/novel_translation_laws_v1.py (protocol_record, tesla_protocol, TESLA), novel_translation_execution_v1.py, and claims/SFT-ENG-TESLA-RESONANT-TRANSFER-PROTOCOL-002/execution.py, pinned to V3 commit76f1b34e9e9682989adcbb088797b4ae4ce4fcf1. Lean: SFT/EngineeringTranslation/NovelProtocolRecord.lean; TeslaResonantProtocol.lean; TeslaResonantProtocolEntryWitnesses, Grammar, Controls and Evidence. Timeline: TURN2142.
''')
s=(w/'checkpoint_cycle2140.py').read_text().replace('2140','2142').replace('cycle','teslaprotocol').replace('CycleEntry','TeslaProtocolEntry').replace('DISSIPATIVE_CYCLE','TESLA_PROTOCOL')
a=s.index('with(r/\'TIMELINE.txt\')');b=s.index('\npaths=',a)
s=s[:a]+'''with(r/'TIMELINE.txt').open('a')as f:f.write(f"\\nTURN2142 — {now} — Tesla resonant-transfer protocol002,1452→1453. Preserved Social family uploader1129 and verified its86remote paths at921e102 before canonical sync51578. Read the pinned engineering laws, exact execution and24-file manifest. Implemented the eight-field protocol constructor with universal projection proofs and the exact Tesla assembly; retained12common plus4domain fields,2upstream slots,6controls,5stops and all4outcome classes. Preserved the original unperformed-apparatus boundary and false law-selection flag. Reused SourceExtraction.unique and Text.isPrefix for the original witnesses. Built and audited all current declarations, compared the entire native eight-field record and256programme alternatives to pinned V3, then ran its independent validator and3adverses. Registered only after these checks and updated count immediately. Added paper exposition with constructor and witness equations and source/Lean/timeline references. No scientific changes, repeated upstream derivations, process termination or goal-control action. Continue the recorded next dependency toward1500.\\n")
''' +s[b:]
s=s.replace('The five-field native period-two teslaprotocol record','The eight-field native Tesla protocol record')
(w/'checkpoint_teslaprotocol2142.py').write_text(s)
