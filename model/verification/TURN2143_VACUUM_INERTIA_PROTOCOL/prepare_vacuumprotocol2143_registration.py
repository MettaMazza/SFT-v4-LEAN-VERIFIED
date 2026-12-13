from pathlib import Path
w=Path('work');s=(w/'register_teslaprotocol2142.py').read_text().replace('2142','2143').replace('teslaprotocol','vacuumprotocol').replace('TeslaResonantProtocol','VacuumInertiaProtocol').replace('TESLA_PROTOCOL','VACUUM_INERTIA_PROTOCOL').replace('SFT-ENG-TESLA-RESONANT-TRANSFER-PROTOCOL-002','SFT-ENG-VACUUM-INERTIA-RESPONSE-PROTOCOL-002').replace("mods=['NovelProtocolRecord',","mods=[").replace("==24","==30").replace('source_manifest_artifacts=24','source_manifest_artifacts=30').replace(';24 pinned artifacts.',';30 pinned artifacts.')
a='Exact eight-field protocol_record constructor and Tesla assembly:12 common plus4 domain fields,2 upstream slots,6 controls,5 stops and all4 result classes. Universal projection proofs preserve original arguments and unperformed status with law selection false. Three original witnesses,256 alternatives, controls, closure and independent validator with3adverses.'
b='Exact vacuum/inertial-response assembly reuses the verified protocol constructor:12 common plus5 domain fields,4 upstream slots,7 controls,5 stops and all4 result classes. Original witnesses establish paired response and restoration channels,7controls and unperformed status; law selection remains false. All256 alternatives, controls, closure and independent validator with3adverses.'
s=s.replace(a,b).replace('Tesla protocol','vacuum/inertial-response protocol').replace("['SFT/Chemistry/SourceExtraction.lean','SFT/Host/Text.lean']","['SFT/EngineeringTranslation/NovelProtocolRecord.lean','SFT/Host/Text.lean']")
for a,b in [('1453','1454'),('1452','1453'),('1,453','1,454'),('1,452','1,453'),('pending=1328','pending=1327'),('1,328 entries remain unfinished.','1,327 entries remain unfinished.'),('1,329 entries remain unfinished.','1,328 entries remain unfinished.')]:s=s.replace(a,b)
(w/'register_vacuumprotocol2143.py').write_text(s)
(w/'vacuumprotocol2143_paper_section.txt').write_text('''
Driven vacuum/inertial-response engineering protocol

The four upstream receipts retain local resonant drive083, inertia covariation084, the complete ledger086 and source-bound family validation087. The protocol reuses the exact eight-coordinate constructor P established in the preceding engineering entry. Its five ordered domain fields are drive-and-resonance history, inertial-response channel, vacuum-proxy channel, thermal/electromagnetic/mechanical/gravitational confounds, and restoration history. Thus
    R = C ++ V,     |C|=12,     |V|=5,     |R|=17.
The paired and restoration channels obey the original source witness
    all(x in R for x in {inertial-response-channel,
        vacuum-proxy-channel, restoration-history}) = true.

The seven distinct controls are drive-absent, off-resonance, phase-reversed, shielded-dummy, thermal-matched, orientation-reversed and independent-inertial-reference. Hence |K|=7. The five mandatory stops are unpaired-response-channel, confound-unbounded, restoration-unmeasured, source-ledger-open and safety-boundary-crossed. The four source classes remain Q=(favourable,adverse,absent,unresolved), while the constructor preserves its unperformed status and law_selection_by_outcome=false. In particular, the witness equations are
    pairedChannels(R)=true,     (|K|==7)=true,
    startsWith(P.outcomeStatus,"unperformed")=true.
These identities check the specified measurement protocol; V3 leaves an actual driven-inertia observation to a source-custodied apparatus execution.

The same eight original protocol axes generate all 2^8=256 alternatives. Here the admitted relation is paired-drive-response-restoration-protocol; its premise requires the two response channels, ordinary confounds and complete restoration to remain independently measurable and preregistered. All decisions, records, controls and closure are translated with the original dependency identities, including the preceding Tesla protocol.

Original source: sft/engineering/novel_translation_laws_v1.py (vacuum_inertia_protocol, VACUUM_INERTIA), novel_translation_execution_v1.py and claims/SFT-ENG-VACUUM-INERTIA-RESPONSE-PROTOCOL-002/execution.py at pinned V3 commit76f1b34e9e9682989adcbb088797b4ae4ce4fcf1. Lean: SFT/EngineeringTranslation/VacuumInertiaProtocol.lean; VacuumInertiaProtocolEntryWitnesses, Grammar, Controls and Evidence; reused NovelProtocolRecord.lean. Timeline: TURN2143.
''')
s=(w/'checkpoint_teslaprotocol2142.py').read_text().replace('2142','2143').replace('teslaprotocol','vacuumprotocol').replace('TeslaProtocolEntry','VacuumProtocolEntry').replace('TESLA_PROTOCOL','VACUUM_INERTIA_PROTOCOL').replace('Tesla protocol','vacuum/inertial-response protocol')
a=s.index("with(r/'TIMELINE.txt')");b=s.index('\npaths=',a)
s=s[:a]+'''with(r/'TIMELINE.txt').open('a')as f:f.write(f"\\nTURN2143 — {now} — Driven vacuum/inertial-response protocol002,1453→1454. Continued only after registering Tesla. Preserved its upload1171. Used original vacuum_inertia_protocol/VACUUM_INERTIA and the certificate-bound execution;30source artifacts match the pinned manifest. Reused the already audited protocol constructor and upstream physics evidence. Translated all eight returned fields:17required records,4upstream receipt slots,7controls,5stops,4outcome classes, unperformed status and law-selection false. Proved the original paired-channel, control-count and status witnesses without axioms. Preserved all256grammar alternatives and controls; native complete output, registration, decisions, closure and independent validator with3adverses pass. Updated count immediately, manuscript equations/source/Lean/timeline references, and frozen publication checkpoint. No original physical law change or apparatus-outcome claim. Continue recorded dependency toward1500.\\n")
''' +s[b:]
(w/'checkpoint_vacuumprotocol2143.py').write_text(s)
