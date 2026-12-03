from pathlib import Path
import json
w=Path('work');q=lambda x:json.dumps(x,ensure_ascii=False);spec=json.load(open(w/'sector2104_spec.json'))
s='''import SFT.Physics.NewSectorBeta
namespace SFT.Physics.PentaBetaEntryWitnesses
structure Witness where
 name : String
 statement : String
 passed : Bool
def exactSlopeCheck : Bool := match NewSectorBeta.sectorBetaSlope (.integer 5) with
 | .error _=>false
 | .ok q=>q==LeptonIntervals.normalize 4 1 (by decide)
def reconstructionCheck : Bool := match NewSectorPhenotype.phenotype .penta with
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
s+='theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl\nend SFT.Physics.PentaBetaEntryWitnesses\n';(w/'sector_witness2104.txt').write_text(s)
s=(w/'prepare_sector2101_entry.py').read_text().replace('sector2101','sector2104').replace('2101','2104').replace('PentaPhenotypeEntry','PentaBetaEntry').replace('NewSectorPhenotype','NewSectorBeta').replace("['countsCheck', 'neutralPairsCheck', 'carrierCheck', 'neutralFibreCheck']",repr(names));exec(s,{})
s=(w/'prepare_sector2101_native.py').read_text().replace('sector2101','sector2104').replace('2101','2104').replace('PentaPhenotypeEntry','PentaBetaEntry').replace('vacuum2096_entry_program_native_build','sector2103_entry_program_native_build');(w/'prepare_sector2104_native.py').write_text(s)
