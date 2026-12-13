import SFT.Physics.StrongCPHands
import SFT.Physics.StrongCPActions
namespace SFT.Physics.StrongCPCertificate
open StrongCPHands StrongCPActions LeptonIntervals VacuumLedgerProofs
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
set_option genInjectivity false in
structure Proton where
 initialColourWord : List Int
 initialBaryonTally : Rat
 generatedOneStepImages : List (List Int)
 generatedImageCount : Nat
 allImagesRetainBaryonOne : Bool
 quarkToLeptonAction : List String
 leptonOnlyDecayImage : List String
 finiteCompositionLaw : String
 baryogenesisBoundary : String

theorem Proton.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 y0 y1 y2 y3 y4 y5 y6 y7 y8} (h : Proton.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 = Proton.mk y0 y1 y2 y3 y4 y5 y6 y7 y8) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Proton.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 y0 y1 y2 y3 y4 y5 y6 y7 y8} : Proton.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 = Proton.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 := by
  constructor
  · exact Proton.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    cases h7
    cases h8
    rfl

def protonTransitionCertificate : Except String Proton := do
 let words ← completeColourWords
 let colour ← FoldFirstReturn.generatorPeriod
 let initial := (List.range colour).map (fun i=>Int.ofNat (i+1))
 let action ← sectorActionCertificate
 if !action.generatedCrossFibreActions.isEmpty then throw "a cross-fibre action entered the closed mediator grammar"
 let tallies ← words.mapM baryonTally
 .ok ⟨initial,← baryonTally initial,words,words.length,tallies.all (fun x=>x==wholeRatio 1),["empty-One"],["empty-One"],"composition-of-same-fibre-maps-remains-same-fibre","the admitted retained-residue law has a distinct cosmological tally-changing premise; the complete mediator grammar contains no such low-energy proton transition"⟩
set_option genInjectivity false in
structure Certificate where
 alignment : Alignment
 actions : StrongCPActions.Certificate
 proton : Proton
 uniqueStrongHandForm : Bool
 onlyTwoPhaseClasses : Bool
 noExtraCompensator : Bool
 baryonOneInvariant : Bool

theorem Certificate.mk.inj {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} (h : Certificate.mk x0 x1 x2 x3 x4 x5 x6 = Certificate.mk y0 y1 y2 y3 y4 y5 y6) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Certificate.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} : Certificate.mk x0 x1 x2 x3 x4 x5 x6 = Certificate.mk y0 y1 y2 y3 y4 y5 y6 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  constructor
  · exact Certificate.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    rfl

def samePhase (a b : String × SFT.Foundation.ExactPartCarrier.Part) : Bool :=
 SFT.Host.Text.equal a.1 b.1 && StrongCPHands.samePart a.2 b.2
def theoremCertificate : Except String Certificate := do
 let alignment ← strongAlignmentCertificate
 let actions ← sectorActionCertificate
 let proton ← protonTransitionCertificate
 let rows ← strongHandCensus
 let phases := rows.foldl (fun acc row=>if acc.any (fun p=>samePhase p row.phase) then acc else acc++[row.phase]) []
 .ok ⟨alignment,actions,proton,(rows.filter Row.completeColourHandProduct).length==1,phases.length==2,sameHands alignment.extraCompensatorRequired ["empty-One"],proton.initialBaryonTally==wholeRatio 1 && proton.allImagesRetainBaryonOne⟩
theorem protonOne : (protonTransitionCertificate.map (fun p=>(p.initialBaryonTally,p.generatedImageCount,p.allImagesRetainBaryonOne)))=.ok (wholeRatio 1,27,true) := rfl
theorem originalCertificateFlags : (theoremCertificate.map (fun c=>(c.uniqueStrongHandForm,c.onlyTwoPhaseClasses,c.noExtraCompensator,c.baryonOneInvariant)))=.ok (true,true,true,true) := rfl
#print axioms protonTransitionCertificate
#print axioms theoremCertificate
#print axioms protonOne
#print axioms originalCertificateFlags
end SFT.Physics.StrongCPCertificate
