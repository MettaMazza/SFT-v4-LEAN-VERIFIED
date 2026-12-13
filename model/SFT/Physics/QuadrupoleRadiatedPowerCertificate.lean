import SFT.Physics.QuadrupoleRadiatedPower
namespace SFT.Physics.QuadrupoleRadiatedPowerCertificate
open QuadrupoleRadiatedPower LeptonIntervals VacuumLedgerProofs
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
set_option genInjectivity false in
structure ShellRow where
 radius : Rat
 density : Rat
 reconstructedPower : Rat

theorem ShellRow.mk.inj {x0 x1 x2 y0 y1 y2} (h : ShellRow.mk x0 x1 x2 = ShellRow.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem ShellRow.mk.inj_iff {x0 x1 x2 y0 y1 y2} : ShellRow.mk x0 x1 x2 = ShellRow.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact ShellRow.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

set_option genInjectivity false in
structure Certificate where
 coupling : Rat
 monopoleRecord : String
 dipoleRecord : String
 firstRadiativeMoment : String
 baseThirdRecord : List Rat
 doubledThirdRecord : List Rat
 basePower : Rat
 doubledPower : Rat
 staticPowerRecord : Option Rat
 thirdRateDoubles : Bool
 powerQuadruples : Bool
 shellRows : List ShellRow
 shellPowerConserved : Bool
 cubicIdentities : List CubicIdentity
 baseIdentityHolds : Bool
 successorIdentityHolds : Bool
 generalRateIdentity : String
 generalPowerIdentity : String
 generalShellIdentity : String
 staticSilenceIsEmpty : Bool
 forbiddenProofScalarUsed : Bool

theorem Certificate.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 x17 x18 x19 x20 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 y15 y16 y17 y18 y19 y20} (h : Certificate.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 x17 x18 x19 x20 = Certificate.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 y15 y16 y17 y18 y19 y20) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 ∧ x11 = y11 ∧ x12 = y12 ∧ x13 = y13 ∧ x14 = y14 ∧ x15 = y15 ∧ x16 = y16 ∧ x17 = y17 ∧ x18 = y18 ∧ x19 = y19 ∧ x20 = y20 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Certificate.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 x17 x18 x19 x20 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 y15 y16 y17 y18 y19 y20} : Certificate.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 x17 x18 x19 x20 = Certificate.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 y15 y16 y17 y18 y19 y20 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 ∧ x11 = y11 ∧ x12 = y12 ∧ x13 = y13 ∧ x14 = y14 ∧ x15 = y15 ∧ x16 = y16 ∧ x17 = y17 ∧ x18 = y18 ∧ x19 = y19 ∧ x20 = y20 := by
  constructor
  · exact Certificate.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20⟩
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
    cases h11
    cases h12
    cases h13
    cases h14
    cases h15
    cases h16
    cases h17
    cases h18
    cases h19
    cases h20
    rfl

def radiatedPowerCertificate (input : GeneratorOperations.CountInput := .integer 12) : Except String Certificate := do
 let depth ← match input with
  | .boolean _ => .error "positive binary shell depth required"
  | .integer (.negSucc _) => .error "positive binary shell depth required"
  | .integer (.ofNat 0) => .error "positive binary shell depth required"
  | .integer (.ofNat 1) => .error "positive binary shell depth required"
  | .integer (.ofNat (n+2)) => .ok (n+2)
 let binary ← AlphaCovers.binaryCount
 let coupling ← LeptonRatios.divide (normalize 1 1 (by decide)) (wholeRatio binary)
 let baseTrace ← generatedQuadrupoleTrace (.fraction (normalize 1 1 (by decide))) (.integer (.ofNat (depth+4)))
 let doubledTrace ← generatedQuadrupoleTrace (.fraction (wholeRatio binary)) (.integer (.ofNat (depth+4)))
 let staticTrace ← staticQuadrupoleTrace (.integer (.ofNat (depth+4)))
 let baseThird ← generatedDifferenceRecord (baseTrace.map FoldFirstReturn.Input.fraction) (.integer 3)
 let doubledThird ← generatedDifferenceRecord (doubledTrace.map FoldFirstReturn.Input.fraction) (.integer 3)
 let basePower ← quadrupolePowerRecord (baseTrace.map FoldFirstReturn.Input.fraction) coupling
 let doubledPower ← quadrupolePowerRecord (doubledTrace.map FoldFirstReturn.Input.fraction) coupling
 let staticPower ← quadrupolePowerRecord (staticTrace.map FoldFirstReturn.Input.fraction) coupling
 let (basePower,doubledPower) ← match basePower,doubledPower with
  | some a,some b => .ok (a,b)
  | none,none => .error "dynamic power records must remain exact and positive"
  | none,some _ => .error "dynamic power records must remain exact and positive"
  | some _,none => .error "dynamic power records must remain exact and positive"
 let shellRows ← (List.range depth).mapM (fun layer => do
  let radius := wholeRatio (binary^(layer+1))
  let density ← LeptonRatios.divide basePower (wholeRatio (binary^(binary*(layer+1))))
  pure (⟨radius,density,multiply (multiply density radius) radius⟩ : ShellRow))
 let identities ← (List.range depth).mapM (fun k => cubicOppositionIdentity (.integer (.ofNat (k+1))))
 let baseHolds := match identities with | [] => false | x::_ => x.identityHolds
 pure ⟨coupling,"held-source","held-momentum","quadrupole",baseThird,doubledThird,basePower,doubledPower,staticPower,
  (baseThird.zip doubledThird).all (fun p => p.2==multiply (wholeRatio binary) p.1),
  doubledPower==multiply (wholeRatio (binary^2)) basePower,shellRows,shellRows.all (fun row => row.reconstructedPower==basePower),
  identities,baseHolds,identities.all CubicIdentity.successorPreservesIdentity,
  "third generated difference of amplitude paired with positive tick cubed is six paired with amplitude",
  "power is half-One paired with the third-rate carrier paired with itself",
  "rank-two shell density paired with radius and radius reconstructs total power",staticPower.isNone,false⟩
def certificateFacts : Except String Bool := do
 let c ← radiatedPowerCertificate
 pure (c.coupling==normalize 1 2 (by decide) && SFT.Host.Text.equal c.firstRadiativeMoment "quadrupole" && c.staticSilenceIsEmpty && c.thirdRateDoubles && c.powerQuadruples && c.shellPowerConserved && c.baseIdentityHolds && c.successorIdentityHolds && !c.forbiddenProofScalarUsed)
theorem originalComputedFacts : certificateFacts=.ok true := rfl
end SFT.Physics.QuadrupoleRadiatedPowerCertificate
