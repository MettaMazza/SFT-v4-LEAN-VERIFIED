import SFT.Physics.NewSectorPhenotype
import SFT.Physics.StrongCPComposition
import SFT.Physics.GravityEquivalence
namespace SFT.Physics.SmithionSearchSignatures
open NewSectorPhenotype LeptonIntervals
set_option genInjectivity false in
structure Signature where
 electromagneticChargeRecord : String
 crossFibreNuclearRecoilCarrier : String
 gravitationalResponse : Rat
 confiningJetCarriers : Nat
 neutralBoundConstituents : Nat
 missingCarrierRecord : String
 sectorCoupling : Rat

theorem Signature.mk.inj {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} (h : Signature.mk x0 x1 x2 x3 x4 x5 x6 = Signature.mk y0 y1 y2 y3 y4 y5 y6) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Signature.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} : Signature.mk x0 x1 x2 x3 x4 x5 x6 = Signature.mk y0 y1 y2 y3 y4 y5 y6 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  constructor
  · exact Signature.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    rfl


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
