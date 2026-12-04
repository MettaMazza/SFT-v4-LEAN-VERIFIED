from pathlib import Path
w=Path('work');s=(w/'register_vacuumprotocol2143.py').read_text().replace('2143','2146').replace('vacuumprotocol','smithprotocol').replace('VacuumInertiaProtocol','SmithiumIdentificationProtocol').replace('VACUUM_INERTIA_PROTOCOL','SMITHIUM_IDENTIFICATION_PROTOCOL').replace('SFT-ENG-VACUUM-INERTIA-RESPONSE-PROTOCOL-002','SFT-ENG-SMITHIUM-SYNTHESIS-IDENTIFICATION-PROTOCOL-002').replace('==30','==26').replace('source_manifest_artifacts=30','source_manifest_artifacts=26').replace(';30 pinned artifacts.',';26 pinned artifacts.')
a='Exact vacuum/inertial-response assembly reuses the verified protocol constructor:12 common plus5 domain fields,4 upstream slots,7 controls,5 stops and all4 result classes. Original witnesses establish paired response and restoration channels,7controls and unperformed status; law selection remains false. All256 alternatives, controls, closure and independent validator with3adverses.'
b='Exact Smithium synthesis/identification protocol reuses the verified constructor and prior coordinate/joint-evidence proofs. Preserves19records,3upstream slots,6controls,5stops and4outcomes. Original coordinate, joint-channel and status witnesses; all256alternatives, original controls, closure and independent validator with3adverses.'
s=s.replace(a,b).replace('vacuum/inertial-response protocol','Smithium synthesis/identification protocol').replace("['SFT/EngineeringTranslation/NovelProtocolRecord.lean','SFT/Host/Text.lean']","['SFT/EngineeringTranslation/NovelProtocolRecord.lean','SFT/Chemistry/SmithiumSynthesisConservation.lean','SFT/Chemistry/SmithiumJointDetection.lean']")
for a,b in [('1454','1457'),('1453','1456'),('1,454','1,457'),('1,453','1,456'),('pending=1327','pending=1324'),('1,327 entries remain unfinished.','1,324 entries remain unfinished.'),('1,328 entries remain unfinished.','1,325 entries remain unfinished.')]:s=s.replace(a,b)
(w/'register_smithprotocol2146.py').write_text(s)
(w/'smithprotocol2146_paper_section.txt').write_text('''
Smithium synthesis and joint-identification protocol

The engineering protocol carries forward the derived nuclear coordinate Z=126, N=184 and A=310, together with the completed synthesis-conservation, joint-detection and source-validation receipts. The preceding conservation proof retains, for each allowed entrance partition,
    z+(126-z)=126,     n+(184-n)=184,
    [z+(126-z)]+[n+(184-n)]=126+184=310.
The prior joint-detection construction requires nuclear coordinate, mass coordinate, genetically linked decay, ion/oxidation and spectroscopy records. Writing H for held evidence, its proved completeness equivalence is
    Complete(H) iff every k in {nuclear,mass,decay,ion,spectroscopy} belongs to H.
The protocol module directly reuses the established coordinate and complete-evidence results.

The seven added protocol fields retain the sealed126/184/310coordinate; target/projectile/beam ledger; production cross-section/yield; mass/nuclear coordinate; genetically linked decay; ion/oxidation/spectroscopy; and the distinction from official discovery criteria. Therefore R=C++S has12+7=19fields. The original witnesses retain the coordinate field and the three grouped joint-identification fields:
    coordinateField in R = true,
    all(x in R for x in {mass-and-nuclear-coordinate,
       genetically-linked-decay-chain,
       ion-oxidation-and-spectroscopic-record}) = true,
    startsWith(P.outcomeStatus,"unperformed") = true.
The protocol fixes what an attempted synthesis must record; the original source does not supply an apparatus success in this entry.

The six controls are blank-target, neighboring-isotope, known-decay-chain, mass-calibration, chemistry-separation-control and independent-laboratory-reconstruction. The five stops are failed carrier conservation, broken decay linkage, ambiguous mass/charge identity, expired calibration and a single-channel discovery claim. The eight returned fields retain all four outcome classes and law_selection_by_outcome=false. All256original alternatives across the eight binary protocol axes are preserved, with Smithium-126-complete-synthesis-identification-protocol as the admitted relation.

Original source: sft/engineering/novel_translation_laws_v1.py (smithium_protocol, SMITHIUM), novel_translation_execution_v1.py and claims/SFT-ENG-SMITHIUM-SYNTHESIS-IDENTIFICATION-PROTOCOL-002/execution.py, pinned V3 commit76f1b34e9e9682989adcbb088797b4ae4ce4fcf1. Lean: SFT/EngineeringTranslation/SmithiumIdentificationProtocol.lean and SmithiumIdentificationProtocolEntryWitnesses, Grammar, Controls and Evidence. Reused derivations: SFT/Chemistry/SmithiumSynthesisConservation.lean and SmithiumJointDetection.lean; shared constructor NovelProtocolRecord.lean. Timeline: TURN2146.
'''.replace('sealed126/184/310coordinate','sealed 126/184/310 coordinate').replace('has12+7=19fields','has 12+7=19 fields').replace('All256original','All 256 original'))
s=(w/'checkpoint_vacuumprotocol2143.py').read_text().replace('2143','2146').replace('vacuumprotocol','smithprotocol').replace('VacuumProtocolEntry','SmithProtocolEntry').replace('VACUUM_INERTIA_PROTOCOL','SMITHIUM_IDENTIFICATION_PROTOCOL').replace('vacuum/inertial-response protocol','Smithium synthesis/identification protocol')
a=s.index("with(r/'TIMELINE.txt')");b=s.index('\npaths=',a)
s=s[:a]+'''with(r/'TIMELINE.txt').open('a')as f:f.write(f"\\nTURN2146 — {now} — Smithium synthesis/identification protocol002,1456→1457. Previous goal turn was progress: verified source entries registered, pushed and canonical copies synchronized through1456. Ran current_step with workspace and read current authorized action/cursor and count; no earlier compiler job was running. Reused the retained26-file pinned source manifest and reread actual smithium_protocol/SMITHIUM, claim execution and completed conservation/joint-evidence code. Implemented the exact eight-field protocol with19records,3upstream slots,6controls and5stops; reused priorCoordinate and originalRecordComplete directly. Preserved original coordinate, joint-channel and unperformed-status witnesses plus all256grammar alternatives and controls. Built/audited current modules with empty axioms, compared native complete record/programme to V3 and ran original independent validator plus3adverses. Registered immediately, updated paper with conservation/completeness equations and source/Lean/timeline links, counts and source correspondence. No duplicate upstream proof work, resource-limit change or goal-control action. Continue recorded dependency toward1500 full-package review.\\n")
''' +s[b:]
(w/'checkpoint_smithprotocol2146.py').write_text(s)
