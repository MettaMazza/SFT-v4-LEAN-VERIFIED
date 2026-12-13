import SFT.Chemistry.NucleophilicPath
namespace SFT.Chemistry.ElectrophilicCarrier
open SFT.Host SFT.Physics.CapabilityValues
open NucleophilicCarrier (Pair Bond State samePair sameEdge edge bondAt matchesPair contains sameSet electrons)
open DihedralTorsion (equalLabel equalLabels distinctAtoms)
set_option genInjectivity false in
inductive AcceptorSlot where
 | emptyOne
 | otherEmptyOne (identity : String)
 | occupied

theorem _root_.SFT.Chemistry.ElectrophilicCarrier.AcceptorSlot.otherEmptyOne.inj : ∀ {identity identity_1 : String},
  SFT.Chemistry.ElectrophilicCarrier.AcceptorSlot.otherEmptyOne identity =
      SFT.Chemistry.ElectrophilicCarrier.AcceptorSlot.otherEmptyOne identity_1 →
    identity = identity_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.ElectrophilicCarrier.AcceptorSlot.otherEmptyOne.inj_iff : ∀ (identity identity_1 : String),
  SFT.Chemistry.ElectrophilicCarrier.AcceptorSlot.otherEmptyOne identity =
      SFT.Chemistry.ElectrophilicCarrier.AcceptorSlot.otherEmptyOne identity_1 ↔
    identity = identity_1 := by
  intros
  constructor
  · exact SFT.Chemistry.ElectrophilicCarrier.AcceptorSlot.otherEmptyOne.inj
  · rintro rfl
    rfl
set_option genInjectivity false in
structure Carrier where
 identity : HeldLabel
 left : HeldLabel
 centre : HeldLabel
 right : HeldLabel
 entering : HeldLabel
 leaving : HeldLabel
 donorPair : Pair
 recurrencePair : Pair
 leavingPair : Pair
 slot : AcceptorSlot
 source : State

theorem Carrier.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10} (h : Carrier.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = Carrier.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Carrier.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10} : Carrier.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = Carrier.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 := by
  constructor
  · exact Carrier.mk.inj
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

set_option genInjectivity false in
structure Transition where
 occurrence : PositiveCount
 entry : State
 exit : State
 action : HeldLabel

theorem Transition.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : Transition.mk x0 x1 x2 x3 = Transition.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Transition.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : Transition.mk x0 x1 x2 x3 = Transition.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact Transition.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl


def singletonEmpty : AcceptorSlot → Bool
 | .emptyOne => true
 | .otherEmptyOne _ | .occupied => false

def touches (roles : List HeldLabel) (e : HeldLabel × HeldLabel) : Bool :=
 roles.any (fun a => equalLabel a e.1 || equalLabel a e.2)
def carrier (identity left centre right entering leaving : HeldLabel) (donor recurrence displaced : Pair)
 (slot : AcceptorSlot) (source : State) : Except String Carrier := do
 if !Text.equal identity.family "registered-reaction" then throw "acceptor-driven substitution requires one registered reaction"
 let roles := [left,centre,right,entering,leaving]
 if !distinctAtoms roles || roles.any (fun a => !contains source.atoms a) then throw "aromatic exchange roles require five distinct retained occurrences"
 if !singletonEmpty slot then throw "the unoccupied entering acceptor slot is structural EmptyOne"
 let required := [((left,centre),donor),((centre,right),recurrence),((centre,leaving),displaced)]
 if required.any (fun (e,p) => !matchesPair (bondAt source e) p) || !source.freePairs.isEmpty then
  throw "source must retain the complete aromatic donor, recurrence and leaving supports"
 let extras := source.bonds.filter (fun b => !(required.any (fun p => sameEdge (edge b) p.1)))
 if extras.any (fun b => touches [centre,entering,leaving] (edge b)) then
  throw "source extensions cannot alter the local aromatic exchange support"
 if source.bonds.any (fun b => touches [entering] (edge b)) then
  throw "the source acceptor cannot already carry the entering bond"
 return ⟨identity,left,centre,right,entering,leaving,donor,recurrence,displaced,slot,source⟩
def transition (n : PositiveCount) (entry exit : State) (action : HeldLabel) : Except String Transition := do
 if !Text.equal action.family "acceptor-substitution-action" || !(["exchange-and-restore-in-one-transition","transfer-aromatic-pair-to-entering-support","relinquish-leaving-pair-to-restore-recurrence"].any (Text.equal action.label)) then
  throw "transition action is outside the generated acceptor-exchange alphabet"
 if !equalLabels entry.atoms exit.atoms then throw "every atom occurrence must survive the transition"
 if !sameSet (electrons entry) (electrons exit) then throw "every held electron occurrence must survive the transition"
 return ⟨n,entry,exit,action⟩
-- Dictionary equality checks all keys and the original last-value pair lookup.
def localMatches (s : State) (allowed : List (HeldLabel × HeldLabel))
 (expected : List ((HeldLabel × HeldLabel) × Pair)) : Bool :=
 (s.bonds.filter (fun b => allowed.any (sameEdge (edge b)))).all
  (fun b => expected.any (fun p => sameEdge (edge b) p.1)) &&
 expected.all (fun (e,p) => matchesPair (bondAt s e) p)
def stateRole (c : Carrier) (s : State) : Except String String := do
 let donor := (c.left,c.centre)
 let recurrence := (c.centre,c.right)
 let leaving := (c.centre,c.leaving)
 let entering := (c.centre,c.entering)
 let allowed := [donor,recurrence,leaving,entering]
 let background := s.bonds.filter (fun b => !(allowed.any (sameEdge (edge b))))
 if background.any (fun b => touches [c.centre,c.entering,c.leaving] (edge b)) then
  throw "an extension cannot alter the local exchange support"
 if !matchesPair (bondAt s recurrence) c.recurrencePair || !s.freePairs.isEmpty then
  throw "the retained aromatic recurrence support changed"
 if localMatches s allowed [(donor,c.donorPair),(recurrence,c.recurrencePair),(leaving,c.leavingPair)] then return "source"
 if localMatches s allowed [(recurrence,c.recurrencePair),(leaving,c.leavingPair),(entering,c.donorPair)] then return "addition-intermediate"
 if localMatches s allowed [(donor,c.leavingPair),(recurrence,c.recurrencePair),(entering,c.donorPair)] then return "restored-terminal"
 throw "state is not generated by the complete acceptor-driven aromatic exchange"
end SFT.Chemistry.ElectrophilicCarrier
