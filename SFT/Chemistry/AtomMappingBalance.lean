import SFT.Chemistry.ReactionGraphCarrier
import SFT.Chemistry.ReactionMechanism
import SFT.Chemistry.ReactionTotals
import SFT.Mathematics.GeometryTopology
namespace SFT.Chemistry.AtomMappingBalance
open ReactionGraphCarrier SFT.Foundation.Count.TraceDerivation SFT.Mathematics.DiscreteObjects
private theorem andTrue (a b : Bool) : (a && b)=true ↔ a=true ∧ b=true :=
 SFT.Mathematics.GeometryTopology.andTrue a b
theorem integerEquality (a b : Int) : integerEqual a b=true ↔ a=b := by
 cases a with
 | ofNat a=>cases b with
   | ofNat b=>
    constructor
    · intro h; exact congrArg Int.ofNat (Nat.eq_of_beq_eq_true h)
    · intro h; cases h; exact decide_eq_true rfl
   | negSucc b=>constructor <;> intro h <;> cases h
 | negSucc a=>cases b with
   | ofNat b=>constructor <;> intro h <;> cases h
   | negSucc b=>
    constructor
    · intro h; exact congrArg Int.negSucc (Nat.eq_of_beq_eq_true h)
    · intro h; cases h; exact decide_eq_true rfl
theorem pairEquality (a b : Int × Int) : pairEqual a b=true ↔ a=b := by
 constructor
 · intro h
   have p:=(andTrue _ _).mp h
   have x:=(integerEquality _ _).mp p.1
   have y:=(integerEquality _ _).mp p.2
   cases a; cases b; cases x; cases y; rfl
 · intro h; cases h
   exact (andTrue _ _).mpr ⟨(integerEquality _ _).mpr rfl,(integerEquality _ _).mpr rfl⟩
theorem containsExactly (a : Int × Int) (xs : List (Int × Int)) : contained a xs=true ↔ a∈xs := by
 constructor
 · intro h
   obtain ⟨b,held,same⟩ := (SFT.Mathematics.GeometryTopology.anyTrueIff _ _).mp h
   exact (pairEquality a b).mp same ▸ held
 · intro h
   exact (SFT.Mathematics.GeometryTopology.anyTrueIff _ _).mpr ⟨a,h,(pairEquality _ _).mpr rfl⟩
theorem setsExactly (xs ys : List (Int × Int)) : setEqual xs ys=true ↔ (∀x,x∈xs↔x∈ys) := by
 constructor
 · intro h x
   have p:=(andTrue _ _).mp h
   constructor
   · intro hx
     exact (containsExactly _ _).mp ((allTrueIffMembers _ _).mp p.1 x hx)
   · intro hy
     exact (containsExactly _ _).mp ((allTrueIffMembers _ _).mp p.2 x hy)
 · intro h
   exact (andTrue _ _).mpr ⟨(allTrueIffMembers _ _).mpr (fun x hx=>(containsExactly _ _).mpr ((h x).mp hx)),
    (allTrueIffMembers _ _).mpr (fun x hx=>(containsExactly _ _).mpr ((h x).mpr hx))⟩
theorem mappingCriteriaExact (r : ReactionGraph) : mappingComplete r=true ↔
 (∀x,x∈support r.reactants ↔ x∈sourceMap r.atomMapping) ∧
 (∀x,x∈support r.products ↔ x∈terminalMap r.atomMapping) ∧
 r.atomMapping.length=(support r.reactants).length ∧
 (support r.reactants).length=(support r.products).length := by
 constructor
 · intro h
   have p:=(andTrue _ _).mp h
   have q:=(andTrue _ _).mp p.1
   have t:=(andTrue _ _).mp q.1
   exact ⟨(setsExactly _ _).mp t.1,(setsExactly _ _).mp t.2,Nat.eq_of_beq_eq_true q.2,Nat.eq_of_beq_eq_true p.2⟩
 · intro h
   have one : (r.atomMapping.length==(support r.reactants).length)=true := by rw [h.2.2.1]; exact decide_eq_true rfl
   have two : ((support r.reactants).length==(support r.products).length)=true := by rw [h.2.2.2]; exact decide_eq_true rfl
   exact (andTrue _ _).mpr ⟨(andTrue _ _).mpr ⟨(andTrue _ _).mpr ⟨(setsExactly _ _).mpr h.1,(setsExactly _ _).mpr h.2.1⟩,one⟩,two⟩
theorem fullCarrierSequence (r : ReactionIdentity.Reaction) :
 (SFT.Physics.MatterConservedLabels.destinations (ReactionIdentity.flows r.placements)).map Prod.fst=r.trace.raw.conservedCarriers :=
 ReactionIdentity.everyCarrierReachesOutput r
theorem everyCarrierClassConserved (r : ReactionIdentity.Reaction) (test : ReactionIdentity.HeldLabel → Bool) :
 SFT.Physics.MatterConservedLabels.inputCount test (ReactionIdentity.flows r.placements)=
 SFT.Physics.MatterConservedLabels.outputCount test (ReactionIdentity.flows r.placements) := ReactionIdentity.noCarrierLoss _ _
theorem allMechanismComponentsConserved (steps : List ReactionMechanism.BoundStep) (test : ReactionIdentity.HeldLabel → Bool) :
 SFT.Physics.MatterConservedLabels.inputCount test (ReactionMechanism.chemicalFlows steps)=
 SFT.Physics.MatterConservedLabels.outputCount test (ReactionMechanism.chemicalFlows steps) := ReactionMechanism.wholeMechanismConserves steps test
theorem inventoryBalanceExact (r : ReactionGraph) : balanced r=true ↔ elementInventory r.reactants=elementInventory r.products := balanceExact r
end SFT.Chemistry.AtomMappingBalance
