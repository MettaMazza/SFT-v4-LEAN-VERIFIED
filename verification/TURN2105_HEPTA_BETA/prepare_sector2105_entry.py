from pathlib import Path
import json
w=Path('work');q=lambda x:json.dumps(x,ensure_ascii=False);spec=json.load(open(w/'sector2105_spec.json'))
s='''import SFT.Physics.NewSectorBeta
namespace SFT.Physics.HeptaBetaEntryWitnesses
structure Witness where
 name : String
 statement : String
 passed : Bool
def exactSlopeCheck : Bool := match NewSectorBeta.sectorBetaSlope (.integer 7) with
 | .error _=>false
 | .ok q=>q==LeptonIntervals.normalize 6 1 (by decide)
def reconstructionCheck : Bool := match NewSectorPhenotype.phenotype .hepta with
 | .error _=>false
 | .ok row=>LeptonIntervals.add row.coupling row.shortfall==NewSectorPhenotype.one
def distinctCheck : Bool := match NewSectorBeta.sectorBetaSlope (.integer 5) with
 | .error _=>false
 | .ok a=>match NewSectorBeta.sectorBetaSlope (.integer 7) with
  | .error _=>false
  | .ok b=>!(a==b)
'''
names=['exactSlopeCheck','reconstructionCheck','distinctCheck']
s+='def witnesses : List Witness := ['+','.join('⟨'+q(x['name'])+','+q(x['statement'])+','+n+'⟩'for x,n in zip(spec['witnesses'],names))+']\n'
for n in names:s+='theorem '+n+'Passed : '+n+'=true := rfl\n'
s+='theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl\nend SFT.Physics.HeptaBetaEntryWitnesses\n';(w/'sector_witness2105.txt').write_text(s)
s=(w/'prepare_sector2101_entry.py').read_text().replace('sector2101','sector2105').replace('2101','2105').replace('PentaPhenotypeEntry','HeptaBetaEntry').replace('NewSectorPhenotype','NewSectorBeta').replace("['countsCheck', 'neutralPairsCheck', 'carrierCheck', 'neutralFibreCheck']",repr(names));exec(s,{})
s=(w/'prepare_sector2101_native.py').read_text().replace('sector2101','sector2105').replace('2101','2105').replace('PentaPhenotypeEntry','HeptaBetaEntry').replace('vacuum2096_entry_program_native_build','sector2103_entry_program_native_build');(w/'prepare_sector2105_native.py').write_text(s)
