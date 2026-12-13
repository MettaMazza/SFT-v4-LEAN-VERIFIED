from pathlib import Path
w=Path('work')
s=(w/'register_polymer2083.py').read_text()
s=s.replace('2083','2084').replace('PolymerGelation','PolymerConformationSize').replace('POLYMER_GELATION','POLYMER_CONFORMATION_SIZE').replace('SFT-CHEM-CROSSLINK-GELATION-BOUNDARY-009','SFT-CHEM-POLYMER-CONFORMATION-SIZE-010')
for a,b in [('1399','1400'),('1,399','1,400'),('1400','1401'),('1,400','1,401')]:
 pass
# Simultaneous count replacements, preserving fixed denominator and source literals.
import re
s=re.sub(r'1399|1400|1381|1,399|1,400|1,382|1,381',lambda m:{'1399':'1400','1400':'1401','1381':'1380','1,399':'1,400','1,400':'1,401','1,382':'1,381','1,381':'1,380'}[m[0]],s)
s=s.replace('121','127').replace('3676','3586').replace('POLY009','POLY010').replace('LAW_ROWS009','LAW_ROWS010').replace('SPEC_BY_NUMBER009','SPEC_BY_NUMBER010').replace('_family_measurement_check009','_family_measurement_check010')
s=s.replace('PolymerGraph.finite_gel_certificate','squared_radius_of_gyration')
s=s.replace('Original finite graph component census, disjoint nonempty positive boundaries, first full connecting component or EmptyOne, exact original grammar and empirical bindings','Original signed exact rational coordinate arrays, nonempty common positive rank, exact finite centroid and mean squared distance, strictly positive result, exact original grammar and empirical bindings')
a=s.index("kernel_scope='");b=s.index("',reused_evidence",a)
s=s[:a]+"kernel_scope='Exact squared_radius_of_gyration over signed rational coordinates, including zero. Original empty/rank guards, full coordinate centroid, squared deviations and mean; original strictly-positive output guard and exact source error messages. Reused proved FoldScalar arithmetic and positive count division. Proved square orientation, cancellation of identical coordinates, centroid formula, domain rejections and original points1,3 squared radius1. Complete256grammar/controls, own010native witness and all source anchors, original8targets and full original validator. Shared sourcePrefix reused with unchanged source/input hashes.'"+s[b+1:]
s=s.replace('existing finite-chain and graph derivations reused','existing exact scalar and conformer derivations reused').replace('existing finite-chain and graph derivations','existing exact scalar and conformer derivations')
s=s.replace("['PolymerChain','PolymerDistribution']","['PolymerNumberAverage']")
(w/'register_polymer2084.py').write_text(s)
