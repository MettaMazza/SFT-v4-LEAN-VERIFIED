import SFT.Chemistry.ComponentExchange
namespace SFT.Chemistry.ElectrolysisProduct
open SFT.Host SFT.Physics SFT.Physics.CapabilityValues SFT.Chemistry.DihedralTorsion
set_option maxRecDepth 30000
set_option maxHeartbeats 100000000
set_option genInjectivity false in
structure ElectrolysisAccount where
 processIdentity : HeldLabel
 electrodePath : HeldLabel
 productIdentity : HeldLabel
 condition : HeldLabel
 transferredCarriers : PositiveCount
 carriersPerProduct : PositiveCount

theorem ElectrolysisAccount.mk.inj {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} (h : ElectrolysisAccount.mk x0 x1 x2 x3 x4 x5 = ElectrolysisAccount.mk y0 y1 y2 y3 y4 y5) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem ElectrolysisAccount.mk.inj_iff {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} : ElectrolysisAccount.mk x0 x1 x2 x3 x4 x5 = ElectrolysisAccount.mk y0 y1 y2 y3 y4 y5 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  constructor
  · exact ElectrolysisAccount.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    rfl

set_option genInjectivity false in
inductive CountOrEmpty where
 | emptyOne
 | count (value : PositiveCount)

theorem _root_.SFT.Chemistry.ElectrolysisProduct.CountOrEmpty.count.inj : ∀ {value value_1 : SFT.Physics.CapabilityValues.PositiveCount},
  SFT.Chemistry.ElectrolysisProduct.CountOrEmpty.count value =
      SFT.Chemistry.ElectrolysisProduct.CountOrEmpty.count value_1 →
    value = value_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.ElectrolysisProduct.CountOrEmpty.count.inj_iff : ∀ (value value_1 : SFT.Physics.CapabilityValues.PositiveCount),
  SFT.Chemistry.ElectrolysisProduct.CountOrEmpty.count value =
      SFT.Chemistry.ElectrolysisProduct.CountOrEmpty.count value_1 ↔
    value = value_1 := by
  intros
  constructor
  · exact SFT.Chemistry.ElectrolysisProduct.CountOrEmpty.count.inj
  · rintro rfl
    rfl
set_option genInjectivity false in
structure ProductAmountResult where
 completeProducts : CountOrEmpty
 retainedCarrierRemainder : CountOrEmpty
 exactProductAmount : Ratio
 productIdentity : HeldLabel
 electrodePath : HeldLabel

theorem ProductAmountResult.mk.inj {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} (h : ProductAmountResult.mk x0 x1 x2 x3 x4 = ProductAmountResult.mk y0 y1 y2 y3 y4) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem ProductAmountResult.mk.inj_iff {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} : ProductAmountResult.mk x0 x1 x2 x3 x4 = ProductAmountResult.mk y0 y1 y2 y3 y4 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  constructor
  · exact ProductAmountResult.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl

def makeAccount (process path product condition : HeldLabel) (transferred required : CountInput) : Except String ElectrolysisAccount := do
 if !Text.equal process.family "electrolysis-process" || !Text.equal path.family "electrode-path" ||
  !Text.equal product.family "chemical-product" || !Text.equal condition.family "electrochemical-condition" then
  throw "electrolysis account lost process, path, product or condition custody"
 let transferred ← match transferred with
  | .count n => pure n
  | .other => throw "electrolysis carrier accounts must be positive exact counts"
 let required ← match required with
  | .count n => pure n
  | .other => throw "electrolysis carrier accounts must be positive exact counts"
 pure ⟨process,path,product,condition,transferred,required⟩
def countOrEmpty (n : Nat) : CountOrEmpty :=
 if h : 0 < n then .count ⟨n,h⟩ else .emptyOne
def electrolysisProductAmount (a : ElectrolysisAccount) : ProductAmountResult :=
 ⟨countOrEmpty (a.transferredCarriers.value / a.carriersPerProduct.value),
 countOrEmpty (a.transferredCarriers.value % a.carriersPerProduct.value),
 ⟨a.transferredCarriers,a.carriersPerProduct⟩,a.productIdentity,a.electrodePath⟩
def composeCarrierBatches (first second : ElectrolysisAccount) : Except String ElectrolysisAccount := do
 if !equalLabel first.processIdentity second.processIdentity || !equalLabel first.electrodePath second.electrodePath ||
  !equalLabel first.productIdentity second.productIdentity || !equalLabel first.condition second.condition ||
  first.carriersPerProduct.value != second.carriersPerProduct.value then throw "only like electrolysis carrier batches compose"
 pure ⟨first.processIdentity,first.electrodePath,first.productIdentity,first.condition,
  ⟨first.transferredCarriers.value+second.transferredCarriers.value,Nat.add_pos_left first.transferredCarriers.positive _⟩,
  first.carriersPerProduct⟩
def exampleAccount (transferred : Nat) (required : Nat := 2) : Except String ElectrolysisAccount := do
 makeAccount (← heldLabel "electrolysis-process" "test") (← heldLabel "electrode-path" "cathode")
  (← heldLabel "chemical-product" "product") (← heldLabel "electrochemical-condition" "held")
  (.count (← count transferred)) (.count (← count required))
def hasCount : CountOrEmpty → Nat → Bool
 | .emptyOne,_ => false
 | .count n,m => n.value==m
def isEmpty : CountOrEmpty → Bool
 | .emptyOne => true
 | .count _ => false
def witnesses : Except String (List Bool) := do
 let exact := electrolysisProductAmount (← exampleAccount 4)
 let remainder := electrolysisProductAmount (← exampleAccount 5)
 let insufficient := electrolysisProductAmount (← exampleAccount 1)
 let composed := electrolysisProductAmount (← composeCarrierBatches (← exampleAccount 2) (← exampleAccount 2))
 let mismatch := match composeCarrierBatches (← exampleAccount 2) (← exampleAccount 2 3) with
  | .error _ => true
  | .ok _ => false
 let ratio := fraction remainder.exactProductAmount
 pure [ratio.numerator==5 && ratio.denominator==2,hasCount exact.completeProducts 2,
  hasCount remainder.retainedCarrierRemainder 1,isEmpty insufficient.completeProducts,isEmpty exact.retainedCarrierRemainder,
  Text.equal exact.productIdentity.family "chemical-product",hasCount composed.completeProducts 2,mismatch]
theorem originalEightWitnesses : witnesses = .ok [true,true,true,true,true,true,true,true] := rfl
end SFT.Chemistry.ElectrolysisProduct
