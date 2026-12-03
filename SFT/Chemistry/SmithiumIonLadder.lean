import SFT.Chemistry.Smithium
namespace SFT.Chemistry.SmithiumIonLadder
structure Orbital where
 principal : Nat
 label : String
 occupation : Nat
 deriving BEq
structure Row where
 positiveOxidationCount : Nat
 electronCount : Nat
 removedS : Orbital
 removedG : Option Orbital
 activeConfiguration : List Orbital
 closedCore : Bool

def ionRow (charge : Nat) : Row :=
 let removedG := charge-2
 let retainedG := 6-removedG
 ⟨charge,126-charge,⟨8,"s",2⟩,
  if removedG == 0 then none else some ⟨5,"g",removedG⟩,
  if retainedG == 0 then [] else [⟨5,"g",retainedG⟩],charge == 8⟩
def ionLadder : List Row := (List.range 7).map fun i => ionRow (i+2)

theorem exactCharges : ionLadder.map Row.positiveOxidationCount = [2,3,4,5,6,7,8] := rfl
theorem exactElectronCounts : ionLadder.map Row.electronCount = [124,123,122,121,120,119,118] := rfl
theorem sevenStates : ionLadder.length = 7 := rfl
theorem sourcePlusTwo : ionLadder.head? = some ⟨2,124,⟨8,"s",2⟩,none,[⟨5,"g",6⟩],false⟩ := rfl
theorem sourcePlusEight : ionLadder.getLast? = some ⟨8,118,⟨8,"s",2⟩,some ⟨5,"g",6⟩,[],true⟩ := rfl

theorem predecessorChargeSequence :
 Smithium.smithiumRecord.map Smithium.Record.predictedPositiveOxidationCounts =
 .ok (ionLadder.map Row.positiveOxidationCount) := by rw [Smithium.exactRecord]; rfl

def retainedGCount (r : Row) : Nat := (r.activeConfiguration.map Orbital.occupation).foldl Nat.add 0
def removedGCount (r : Row) : Nat := match r.removedG with
 | none => 0
 | some g => g.occupation

def Conserves (r : Row) : Prop :=
 r.electronCount+r.positiveOxidationCount = 126 ∧
 r.removedS.occupation+removedGCount r = r.positiveOxidationCount ∧
 retainedGCount r+removedGCount r = 6 ∧
 118+retainedGCount r = r.electronCount

theorem everyRowConserves (r : Row) (h : r ∈ ionLadder) : Conserves r := by
 change r ∈ [ionRow 2,ionRow 3,ionRow 4,ionRow 5,ionRow 6,ionRow 7,ionRow 8] at h
 cases h with
 | head => exact ⟨rfl,rfl,rfl,rfl⟩
 | tail _ h =>
  cases h with
  | head => exact ⟨rfl,rfl,rfl,rfl⟩
  | tail _ h =>
   cases h with
   | head => exact ⟨rfl,rfl,rfl,rfl⟩
   | tail _ h =>
    cases h with
    | head => exact ⟨rfl,rfl,rfl,rfl⟩
    | tail _ h =>
     cases h with
     | head => exact ⟨rfl,rfl,rfl,rfl⟩
     | tail _ h =>
      cases h with
      | head => exact ⟨rfl,rfl,rfl,rfl⟩
      | tail _ h =>
       cases h with
       | head => exact ⟨rfl,rfl,rfl,rfl⟩
       | tail _ h =>
        cases h

def successorCheck (charge : Nat) : Bool :=
 let a := ionRow charge
 let b := ionRow (charge+1)
 b.positiveOxidationCount == a.positiveOxidationCount+1 &&
 b.electronCount+1 == a.electronCount &&
 removedGCount b == removedGCount a+1 &&
 retainedGCount b+1 == retainedGCount a

theorem everySourceSuccessor : ([2,3,4,5,6,7] : List Nat).all successorCheck = true := by decide
theorem originalPairRemovedFirst : (ionRow 2).removedG = none ∧ (ionRow 2).removedS = ⟨8,"s",2⟩ := ⟨rfl,rfl⟩
theorem onlyTerminalCoreClosed : ionLadder.map Row.closedCore = [false,false,false,false,false,false,true] := rfl
end SFT.Chemistry.SmithiumIonLadder
