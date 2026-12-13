"""Read pinned source and records without executing either historical validator."""
import hashlib,json,re
from fractions import Fraction
from pathlib import Path
root=Path(__file__).resolve().parents[2]/'SFT/Physics'

def verify(raw):
    if not __debug__:raise RuntimeError('Source comparison requires assertions')
    def snapshot(module):
        code=(root/(module+'.lean')).read_text()
        path=re.search(r'def sourcePath : String := "([^"]+)"',code)[1]
        digest=re.search(r'sha256:[0-9a-f]{64}',code)[0]
        data=raw(path)
        assert 'sha256:'+hashlib.sha256(data).hexdigest()==digest
        return path,digest,json.loads(data)
    path,digest,old=snapshot('ThermalObservationRecords')
    _,_,new=snapshot('ThermalMeasuredRecords')
    ref=new['registered_target_source']
    assert (ref['path'],ref['hash'],ref['all_original_rows_retained'])==(path,digest,True)
    def source(record):
        [row]=[x for x in record['sources'] if x['source_id']=='AVER-ET-AL-2026-PRIMORDIAL-HELIUM']
        return row['snapshot_path'],row['snapshot_hash']
    assert source(old)==source(new)
    assert new['superseded_validation_claim_id']=='SFT-PHYS-VALIDATION-THERMAL-HISTORY-RECOMBINATION-038'
    assert new['physical_isotope_claim_id']=='SFT-PHYS-THERMAL-HELIUM-ISOTOPE-TERMINAL-057'
    target=old['registered_target']
    values=[Fraction(target['primordial_helium_mass_fraction_'+k]) for k in ['central','standard_uncertainty']]
    earlier=(root/'ThermalObservationAnalysis.lean').read_text().split('def originalTarget : Target :=',1)[1]
    later=(root/'ThermalMeasuredAnalysisProofs.lean').read_text().split('def originalTarget : Target :=',1)[1].splitlines()[0]
    def pairs(matches):return [Fraction(int(n),int(d)) for n,d in matches]
    assert pairs(re.findall(r'helium(?:Width)? := natRatio (\d+) (\d+)',earlier))==values
    assert pairs(re.findall(r'normalize \((\d+)\) (\d+)',later))[2:4]==values
    # Exact source operations. A changed rule requires review even if the published
    # point still passes. Git membership of each file is checked by census.py.
    checks={
      'thermal_history_validation': ['"exact_quarter_excluded": Fraction(1, 4) > helium_interval[1]', 'analysis["exact_quarter_excluded"]'],
      'helium_isotope_closure_terminal_law': ['global_identity_records = ("one-bound-composite-identity",)', 'isotope_cells = len(cells) - len(global_identity_records)', 'helium_isotope = analytic_family * conversion', 'hydrogen_family = Fraction(181, 240)'],
      'thermal_history_measured_value_successor_validation': ['record["registered_target_source"]["path"]','helium[0] <= physical_helium <= helium[1]', 'tampered_helium_rejected']}
    for name,lines in checks.items():
        text=raw('sft/physics/'+name+'_v1.py').decode()
        assert all(line in text for line in lines),name
    print('Helium records share the original target, cited snapshot hash, centre and uncertainty. Both source gates located.')
