import SFT.Chemistry.MolecularGraphIsomorphism
namespace SFT.Chemistry.MolecularGraphIsomorphismWitness
open MolecularGraphCarrier MolecularGraphEnumeration MolecularGraphIsomorphism

theorem enumeratedWordHasOrder (graph : Graph) (cells : List (List Nat))
 (limit : SFT.Physics.CapabilityValues.PositiveCount) (word : Code)
 (returned : enumerateCode graph cells limit=.ok word) :
 ∃order,order∈cellOrders cells ∧ wordForOrder graph order=word := by
 unfold enumerateCode at returned
 split at returned
 · cases returned
 · cases selected : least (candidates graph cells) with
   | none=>rw [selected] at returned; cases returned
   | some chosen=>
    rw [selected] at returned
    have same := Except.ok.inj returned
    cases same
    have generated := (MolecularGraphMinimum.leastIsGeneratedMinimum _ _ selected).1
    exact SFT.Foundation.Count.TraceDerivation.memMapPreimage _ _ _ generated

theorem acceptedGeneratedOrders (left right : Graph) (leftCells rightCells : List (List Nat))
 (limit : SFT.Physics.CapabilityValues.PositiveCount) (a b : Code)
 (leftReturned : enumerateCode left leftCells limit=.ok a)
 (rightReturned : enumerateCode right rightCells limit=.ok b)
 (accepted : compareWords a b=true) :
 ∃leftOrder rightOrder,leftOrder∈cellOrders leftCells ∧ rightOrder∈cellOrders rightCells ∧
  wordForOrder left leftOrder=wordForOrder right rightOrder := by
 obtain ⟨lo,lg,lw⟩ := enumeratedWordHasOrder left leftCells limit a leftReturned
 obtain ⟨ro,rg,rw⟩ := enumeratedWordHasOrder right rightCells limit b rightReturned
 exact ⟨lo,ro,lg,rg,lw.trans ((comparisonSound a b accepted).trans rw.symm)⟩

theorem acceptedOrdersRetainAllWords (left right : Graph) (leftCells rightCells : List (List Nat))
 (limit : SFT.Physics.CapabilityValues.PositiveCount) (a b : Code)
 (leftReturned : enumerateCode left leftCells limit=.ok a)
 (rightReturned : enumerateCode right rightCells limit=.ok b)
 (accepted : compareWords a b=true) :
 ∃leftOrder rightOrder,leftOrder∈cellOrders leftCells ∧ rightOrder∈cellOrders rightCells ∧
  (wordForOrder left leftOrder).atomWord=(wordForOrder right rightOrder).atomWord ∧
  (wordForOrder left leftOrder).bondWord=(wordForOrder right rightOrder).bondWord := by
 obtain ⟨lo,ro,lg,rg,same⟩ := acceptedGeneratedOrders left right leftCells rightCells limit a b leftReturned rightReturned accepted
 exact ⟨lo,ro,lg,rg,congrArg Code.atomWord same,congrArg Code.bondWord same⟩

theorem returnedTraceHasOrder (graph : Graph) (steps : Nat) (cells : List (List Nat))
 (limit : SFT.Physics.CapabilityValues.PositiveCount) (word : Code)
 (trace : MolecularGraphCanonical.runSteps graph steps .initial=.finished cells)
 (returned : MolecularGraphCanonical.canonicalGraphCodeAt graph steps limit=some (.ok word)) :
 ∃order,order∈cellOrders cells ∧ wordForOrder graph order=word := by
 rw [MolecularGraphCanonical.returnedCodeUsesOriginalEnumeration graph steps cells limit trace] at returned
 exact enumeratedWordHasOrder graph cells limit word (Option.some.inj returned)
end SFT.Chemistry.MolecularGraphIsomorphismWitness
