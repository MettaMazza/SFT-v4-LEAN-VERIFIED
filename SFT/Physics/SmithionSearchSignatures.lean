import SFT.Physics.NewSectorPhenotype
import SFT.Physics.StrongCPComposition
import SFT.Physics.GravityEquivalence
namespace SFT.Physics.SmithionSearchSignatures
open NewSectorPhenotype LeptonIntervals
structure Signature where
 electromagneticChargeRecord : String
 crossFibreNuclearRecoilCarrier : String
 gravitationalResponse : Rat
 confiningJetCarriers : Nat
 neutralBoundConstituents : Nat
 missingCarrierRecord : String
 sectorCoupling : Rat

def signature (p : NewSector) : Except String Signature := do
 let row ← phenotype p
 pure ⟨"empty-One","empty-One",one,row.mediators,number p,"lightest-neutral-sector-singlet",row.coupling⟩
def smithionSearchSignatures : Except String (List (Nat × Signature)) :=
 ([NewSector.penta,.hepta]).mapM fun p=>do pure (number p,← signature p)
theorem exactSectorKeys : smithionSearchSignatures.map (List.map Prod.fst)=.ok [5,7] := rfl
theorem everyDarkRecord (p : NewSector) : (signature p).map (fun s=>(s.electromagneticChargeRecord,s.crossFibreNuclearRecoilCarrier))=.ok ("empty-One","empty-One") := by cases p <;> rfl
theorem everyGravity (p : NewSector) : (signature p).map Signature.gravitationalResponse=.ok one := by cases p <;> rfl
theorem exactJets : smithionSearchSignatures.map (List.map (fun (_,s)=>s.confiningJetCarriers))=.ok [24,48] := rfl
theorem exactBoundConstituents : smithionSearchSignatures.map (List.map (fun (_,s)=>s.neutralBoundConstituents))=.ok [5,7] := rfl
theorem exactCouplings : smithionSearchSignatures.map (List.map (fun (_,s)=>(s.sectorCoupling.num,s.sectorCoupling.den)))=.ok [(4,5),(6,7)] := rfl
theorem retainedMissingCarrier (p : NewSector) : (signature p).map Signature.missingCarrierRecord=.ok "lightest-neutral-sector-singlet" := by cases p <;> rfl
theorem neutralSinglet (p : NewSector) : (phenotype p).map Phenotype.neutralCompleteFibre=.ok one := everyCompleteFibreNeutral p
theorem noGeneratedElectromagneticPath (p : NewSector) (path : StrongCPComposition.Path (number p) 2) : False := by
 have h := StrongCPComposition.everyFiniteComposition path
 cases p
 · exact (by decide : (5:Nat)≠2) h
 · exact (by decide : (7:Nat)≠2) h
theorem noGeneratedNuclearPath (p : NewSector) (path : StrongCPComposition.Path (number p) 3) : False := by
 have h := StrongCPComposition.everyFiniteComposition path
 cases p
 · exact (by decide : (5:Nat)≠3) h
 · exact (by decide : (7:Nat)≠3) h
theorem universalResponse (p : NewSector) :
 (GravityEquivalence.fromCommonPath one : GravityEquivalence.UniversalFreeResponse NewSector Rat).gravitational p=one :=
 GravityEquivalence.freeResponseConstructed one p
end SFT.Physics.SmithionSearchSignatures
