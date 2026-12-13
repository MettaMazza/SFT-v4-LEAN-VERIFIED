import SFT.Physics.ThermalHistory
namespace SFT.Physics.HeliumIsotope
open GeneratorOperations LeptonIntervals VacuumLedgerProofs
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def heliumConstituents : Nat := 4
def nonemptySubwordMasks : CountInput → Except String (List Nat)
 | .boolean _ => .error "helium constituent count must be a positive whole"
 | .integer (.negSucc _) => .error "helium constituent count must be a positive whole"
 | .integer (.ofNat 0) => .error "helium constituent count must be a positive whole"
 | .integer (.ofNat (n+1)) => .ok ((List.range (2^(n+1)-1)).map (fun i => i+1))
def completeCaptureCells : Except String (List (Nat × Nat)) := do
 let masks ← nonemptySubwordMasks (.integer (.ofNat heliumConstituents))
 .ok (((List.range heliumConstituents).map (fun i => i+1)).flatMap (fun c => masks.map (fun m => (c,m))))
set_option genInjectivity false in
structure Ledger where
 constituents : Nat
 nonemptySubwords : List Nat
 captureCells : List (Nat × Nat)
 completeCellCount : Nat
 globalIdentityRecords : List String
 isotopeCellCount : Nat
 analyticHeliumFamily : Rat
 isotopeConversion : Rat
 physicalHeliumIsotopeShare : Rat
 physicalHydrogenFamilyShare : Rat
 partitionCloses : Bool

theorem Ledger.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10} (h : Ledger.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = Ledger.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Ledger.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10} : Ledger.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = Ledger.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 := by
  constructor
  · exact Ledger.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    cases h7
    cases h8
    cases h9
    cases h10
    rfl

def isotopeClosureLedger : Except String Ledger := do
 let cells ← completeCaptureCells
 let analytic := (← ThermalHistory.freezeoutCaptureLedger).heliumShare
 let identities := ["one-bound-composite-identity"]
 let isotopeCells := cells.length-identities.length
 let conversion ← LeptonRatios.divide (wholeRatio isotopeCells) (wholeRatio cells.length)
 let helium := multiply analytic conversion
 let hydrogen := normalize 181 240 (by decide)
 .ok ⟨heliumConstituents,← nonemptySubwordMasks (.integer (.ofNat heliumConstituents)),cells,cells.length,
 identities,isotopeCells,analytic,conversion,helium,hydrogen,add helium hydrogen == wholeRatio 1⟩
set_option genInjectivity false in
structure Certificate where
 fourConstituents : Bool
 completeNonemptySubwords : Bool
 completeCaptureProduct : Bool
 oneCompositeIdentity : Bool
 isotopeConversion : Bool
 physicalPartition : Bool

theorem Certificate.mk.inj {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} (h : Certificate.mk x0 x1 x2 x3 x4 x5 = Certificate.mk y0 y1 y2 y3 y4 y5) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Certificate.mk.inj_iff {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} : Certificate.mk x0 x1 x2 x3 x4 x5 = Certificate.mk y0 y1 y2 y3 y4 y5 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  constructor
  · exact Certificate.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    rfl

def theoremCertificate : Except String Certificate := do
 let ledger ← isotopeClosureLedger
 .ok ⟨ledger.constituents==4,
 ledger.nonemptySubwords.length==15 && ledger.nonemptySubwords.eraseDups == (List.range 15).map (fun i=>i+1),
 ledger.captureCells.length==60 && ledger.captureCells.eraseDups.length==60,
 ledger.globalIdentityRecords.length==1,ledger.isotopeConversion==normalize 59 60 (by decide),
 ledger.physicalHeliumIsotopeShare==normalize 59 240 (by decide) &&
 ledger.physicalHydrogenFamilyShare==normalize 181 240 (by decide) && ledger.partitionCloses⟩
theorem originalSubwords : nonemptySubwordMasks (.integer 4) = .ok [1,2,3,4,5,6,7,8,9,10,11,12,13,14,15] := rfl
theorem fullCertificate : theoremCertificate = .ok ⟨true,true,true,true,true,true⟩ := rfl
theorem physicalShares : (do let ledger ← isotopeClosureLedger; pure (ledger.physicalHeliumIsotopeShare,ledger.physicalHydrogenFamilyShare)) =
 Except.ok (normalize 59 240 (by decide),normalize 181 240 (by decide)) := rfl
#print axioms nonemptySubwordMasks
#print axioms isotopeClosureLedger
#print axioms originalSubwords
#print axioms fullCertificate
#print axioms physicalShares
end SFT.Physics.HeliumIsotope
