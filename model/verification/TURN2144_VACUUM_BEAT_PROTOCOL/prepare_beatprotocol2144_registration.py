from pathlib import Path
w=Path('work');s=(w/'register_vacuumprotocol2143.py').read_text().replace('2143','2144').replace('vacuumprotocol','beatprotocol').replace('VacuumInertiaProtocol','VacuumBeatProtocol').replace('VACUUM_INERTIA_PROTOCOL','VACUUM_BEAT_PROTOCOL').replace('SFT-ENG-VACUUM-INERTIA-RESPONSE-PROTOCOL-002','SFT-ENG-VACUUM-BEAT-RESTORATION-PROTOCOL-002').replace("mods=[","mods=['PositiveProtocolLedger',").replace('==30','==28').replace('source_manifest_artifacts=30','source_manifest_artifacts=28').replace(';30 pinned artifacts.',';28 pinned artifacts.').replace('exact_operation_cases=1','exact_operation_cases=23')
s=s.replace("reports=['", "reports=['beatprotocol2144_ledger_cases_report.json','",1)
a='Exact vacuum/inertial-response assembly reuses the verified protocol constructor:12 common plus5 domain fields,4 upstream slots,7 controls,5 stops and all4 result classes. Original witnesses establish paired response and restoration channels,7controls and unperformed status; law selection remains false. All256 alternatives, controls, closure and independent validator with3adverses.'
b='Exact positive-Fraction ledger preserves all original type, positivity and nonempty guards and exact sum equality. Reused existing one-third plus one-sixth equals half-One and complete restoration proofs. Complete eight-field beat protocol retains18records,3upstream slots,5controls,5stops and4outcome classes. Three original witnesses,22ledger cases,256alternatives and independent validator with3adverses.'
s=s.replace(a,b).replace('vacuum/inertial-response protocol','vacuum-beat protocol').replace("['SFT/EngineeringTranslation/NovelProtocolRecord.lean','SFT/Host/Text.lean']","['SFT/EngineeringTranslation/NovelProtocolRecord.lean','SFT/Physics/VacuumBeat.lean','SFT/Physics/VacuumCycle.lean','SFT/Physics/LeptonIntervals.lean']")
for a,b in [('1454','1455'),('1453','1454'),('1,454','1,455'),('1,453','1,454'),('pending=1327','pending=1326'),('1,327 entries remain unfinished.','1,326 entries remain unfinished.'),('1,328 entries remain unfinished.','1,327 entries remain unfinished.')]:s=s.replace(a,b)
(w/'register_beatprotocol2144.py').write_text(s)
(w/'beatprotocol2144_paper_section.txt').write_text('''
Vacuum-beat transfer and complete restoration protocol

The protocol binds the existing asymmetric beat, complete returned-cycle ledger and empirical validation receipts to a source-custodied apparatus record. The original transfer is
    1/2 - 1/3 = (3-2)/6 = 1/6,
    1/3 + 1/6 = (2+1)/6 = 1/2.
The retained third-One plus outward sixth-One closes the initial half-One ledger. Returning that same sixth-One reconstructs the initial carrier. Lean reuses VacuumBeat.sourceRecomposition and VacuumCycle.sourceAssembly; the returned-cycle record has initial carrier1/2, retained carrier1/3, outward transfer1/6, restoration cost1/6, restored carrier1/2 and empty residual-work list. The protocol does not replace these existing derivations with an answer table.

For an input x and ordered carrier list c, the original operational ledger is
    exactLedger(x,c) = false,
        if x is not a Fraction or x<=0,
        or c is empty, or any ci is not a Fraction or ci<=0;
    exactLedger(x,c) = [sum_i ci = x], otherwise.
The native implementation preserves that complete domain, including positive fractions greater than One. Its exact sum starts at Fraction(0,1) and adds in source order. Lean proves rejection for a non-fraction or nonpositive input, an empty list and a failed carrier guard, and proves reduction to exact sum equality on the accepted domain. Both original ledger witnesses evaluate
    exactLedger(1/2,(1/3,1/6)) = true.
The third witness retains net-gain-claim-with-open-ledger among the mandatory halt conditions.

The common twelve-field record is extended by six fields: initial half-One, generator-three unit, outward sixth-One, retained third-One, returned sixth-One, and pump/boundary/final-state identity. Thus |R|=12+6=18. Five controls retain pump-absent, boundary-unchanged, load-disconnected, restoration-omitted and independent calorimetric/electrical ledgers. Five stop conditions retain unmeasured source/pump, missing outward or return carrier, changed final state, an open-ledger gain claim and unsafe state. The eight-field constructor preserves all four outcome classes, unperformed status and law_selection_by_outcome=false. All2^8=256original protocol alternatives remain enumerated, with the admitted relation one-sixth-outward-and-one-sixth-return-ledger-protocol.

Original source: sft/engineering/novel_translation_laws_v1.py (exact_ledger, vacuum_beat_protocol, VACUUM_BEAT), novel_translation_execution_v1.py and claims/SFT-ENG-VACUUM-BEAT-RESTORATION-PROTOCOL-002/execution.py, pinned to V3 commit76f1b34e9e9682989adcbb088797b4ae4ce4fcf1. Lean: SFT/EngineeringTranslation/PositiveProtocolLedger.lean; VacuumBeatProtocol.lean; VacuumBeatProtocolEntryWitnesses, Grammar, Controls and Evidence. Reused original derivation translations: SFT/Physics/VacuumBeat.lean and VacuumCycle.lean. Timeline: TURN2144.
'''.replace('All2^8=256original','All 2^8=256 original').replace('carrier1/','carrier 1/').replace('transfer1/','transfer 1/').replace('cost1/','cost 1/'))
s=(w/'checkpoint_vacuumprotocol2143.py').read_text().replace('2143','2144').replace('vacuumprotocol','beatprotocol').replace('VacuumProtocolEntry','BeatProtocolEntry').replace('VACUUM_INERTIA_PROTOCOL','VACUUM_BEAT_PROTOCOL').replace('vacuum/inertial-response protocol','vacuum-beat protocol')
a=s.index("with(r/'TIMELINE.txt')");b=s.index('\npaths=',a)
s=s[:a]+'''with(r/'TIMELINE.txt').open('a')as f:f.write(f"\\nTURN2144 — {now} — Vacuum-beat/restoration protocol002,1454→1455. Continued after registering vacuum/inertial-response. Preserved upload1180; verified69remote paths and synced its frozen checkpoint. Read exact_ledger/vacuum_beat_protocol/VACUUM_BEAT and28-file certificate-bound manifest. Reused VacuumBeat.sourceRecomposition, VacuumCycle.sourceAssembly and the protocol constructor. Implemented original Fraction/nonfraction, positivity, nonempty and exact-sum guards, without imposing a through-One cap. Corrected the FoldFirstReturn namespace after compiler feedback. The first audit identified propext/Classical.choice/Quot.sound in the default equality path; replaced it with the existing rational ordered comparison used by the original return-cycle translation, preserving exact equality behavior. Corrected implementation passes empty-axiom audit. Native22ledger-domain cases, eight-field protocol, all256alternatives and independent validator with3adverses pass. Registered count immediately and updated the manuscript with transfer/restoration equations, ledger domain, fields and source/Lean/timeline references. Original V3 unchanged; no stronger criterion or duplicated upstream derivation. Continue recorded next entry toward1500 review.\\n")
''' +s[b:]
s=s.replace('The eight-field native vacuum-beat protocol record matches V3 exactly;','The eight-field native vacuum-beat protocol record and 22 ledger-domain cases match V3 exactly;')
(w/'checkpoint_beatprotocol2144.py').write_text(s)
# The original running driver is preserved; this additional case run starts only after it finishes.
s=(w/'run_beatprotocol2144_checks.py').read_text();s=s[s.index("caseOut=w/"):]
(w/'check_beatprotocol2144_ledger_cases.py').write_text("from pathlib import Path\nimport json,subprocess,hashlib\nw=Path('work');r=json.load(open(w/'beatprotocol2144_entry_program_native_build.json'))\n"+s)
