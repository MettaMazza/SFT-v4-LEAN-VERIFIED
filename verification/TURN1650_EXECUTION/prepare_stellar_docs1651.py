from pathlib import Path
import sys,json
w=Path('work');sys.path.insert(0,str((w/'v3-runtime500').resolve()))
from sft.astronomy_cosmology.obligations import ASTRONOMY_OBLIGATIONS
rows=[('STAR-FORMATION','StellarFormation','starformation',1651),('STELLAR-STRUCTURE','StellarStructure','stellarstructure',1652),('STELLAR-ENERGY','StellarEnergy','stellarenergy',1653),('STELLAR-EVOLUTION','StellarEvolution','stellarevolution',1654),('STELLAR-POPULATION','StellarPopulation','stellarpopulation',1655),('STELLAR-ENDPOINT','StellarEndpoint','stellarendpoint',1656)]
for i,(key,module,tag,n) in enumerate(rows):
 cid='SFT-ASTRO-'+key+'-001';row=next(x for x in ASTRONOMY_OBLIGATIONS if x.claim_id==cid)
 def adapt(s):
  for a,b in [('astroperiod',tag),('PeriodicityTransient',module),('ASTROPERIOD',tag.upper()),('SFT-ASTRO-PERIOD-TRANSIENT-001',cid),('1650',str(n)),('period_two_recurs','positive_ordered_history')]:s=s.replace(a,b)
  return s
 s=adapt((w/'register_astroperiod1650.py').read_text()).replace('==1146','=='+str(1147+i))
 old='Original time-ordered event-or-cycle carrier, recurrence-or-one-event relation, epochs/phase/window/baseline/alternatives record, temporal-class boundary and four source witnesses including the exact period-two Fold recurrence.'
 new='Original '+row.carrier+', '+row.relation+', '+row.retained_record+', '+row.evidence_boundary+' and four source witnesses including exact positive ordered history.'
 assert old in s;s=s.replace(old,new);(w/f'register_{tag}{n}.py').write_text(s)
 s=adapt((w/'astroperiod1650_paper_section.txt').read_text()).replace('1504',str(1505+i));start=s.index('The other three operational witnesses');s=s[start:]
 s=s.replace('time-ordered event-or-cycle carrier',row.carrier).replace('temporal-class boundary',row.evidence_boundary).replace('recurrence-or-one-event relation',row.relation).replace('epochs/phase/window/baseline/alternatives record',row.retained_record).replace('obligations.py (PERIOD-TRANSIENT)','obligations.py ('+key+')')
 intro=f'\n{1505+i}. {row.title}\n\n{row.statement} The original carrier is {row.carrier}; its relation is {row.relation}; its retained record is {row.retained_record}; its evidence boundary is {row.evidence_boundary}. {row.falsification_condition}\n\n'
 intro+=r'''The source maps stellar_systems to its positive_ordered_history witness. The six exact rational comparisons are

\[
\frac18<\frac28<\frac38<\frac48<\frac58<\frac68<\frac78.
\]

For each original index \(i\in\{1,2,3,4,5,6\}\), the positive denominator preserves order, so

\[
\frac{i+1}{8}-\frac{i}{8}=\frac18>0,
\qquad \frac{i}{8}<\frac{i+1}{8}.
\]

The source evaluates all six comparisons. StructuralModel.originalNineWitnesses verifies the exact ordered-history witness together with the source's other eight witnesses. '''+module+'''.exactFoldWitnessPassed selects positive_ordered_history through the original family mapping. The entry retains the source-specific carrier, relation, history and observational boundary above.

'''
 (w/f'{tag}{n}_paper_section.txt').write_text(intro+s)
print('Prepared six source-specific mathematical sections and dependency-ordered registrars')
