import SFT.Chemistry.InorganicColourDerivation
namespace SFT.Chemistry.OrganometallicBond
open SFT.Host SFT.Physics.CapabilityValues
open InorganicColour (sameLabel distinctLabels)
set_option genInjectivity false in
structure Incidence where
 centre : HeldLabel
 carbon : HeldLabel
 electrons : List HeldLabel

theorem Incidence.mk.inj {x0 x1 x2 y0 y1 y2} (h : Incidence.mk x0 x1 x2 = Incidence.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Incidence.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Incidence.mk x0 x1 x2 = Incidence.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Incidence.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

def incidence (centre carbon : HeldLabel) (electrons : List HeldLabel) : Except String Incidence :=
 if !Text.equal centre.family "organometallic-centre-occurrence" then
  .error "organometallic incidence requires one retained centre occurrence"
 else if !Text.equal carbon.family "carbon-occurrence" then
  .error "organometallic incidence requires one retained carbon occurrence"
 else if electrons.isEmpty || electrons.any (fun e => !Text.equal e.family "held-bond-electron") then
  .error "direct metal-carbon incidence requires complete positive held electron support"
 else if !distinctLabels electrons then .error "held bond-electron support cannot duplicate an occurrence"
 else .ok ⟨centre,carbon,electrons⟩
def sameKey (a b : Incidence) : Bool := sameLabel a.centre b.centre && sameLabel a.carbon b.carbon
def distinctKeys : List Incidence → Bool
 | [] => true
 | row::rest => !(rest.any (sameKey row)) && distinctKeys rest
set_option genInjectivity false in
structure Topology where
 entity : HeldLabel
 incidences : List Incidence
 directCount : PositiveCount
 classification : HeldLabel

theorem Topology.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : Topology.mk x0 x1 x2 x3 = Topology.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Topology.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : Topology.mk x0 x1 x2 x3 = Topology.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact Topology.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl

def topology (entity : HeldLabel) (rows : List Incidence) (count : PositiveCount) (classification : HeldLabel) : Except String Topology :=
 if !Text.equal entity.family "chemical-entity" then
  .error "organometallic topology requires one retained chemical entity"
 else if rows.isEmpty || count.value != rows.length then
  .error "organometallic count must equal complete positive direct incidence support"
 else if !distinctKeys rows then .error "metal-carbon direct incidences cannot be duplicated"
 else if !sameLabel classification ⟨"chemical-class","organometallic",rfl,rfl⟩ then
  .error "positive direct metal-carbon support uniquely forces organometallic class"
 else .ok ⟨entity,rows,count,classification⟩
def direct (centre carbon : String) (n : PositiveCount) : Except String Incidence := do
 let c ← heldLabel "organometallic-centre-occurrence" centre
 let a ← heldLabel "carbon-occurrence" carbon
 let electrons ← ((List.range n.value).map (fun i => i+1)).mapM fun i =>
  heldLabel "held-bond-electron" (Text.intercalate "-" [centre,carbon,toString i])
 incidence c a electrons
set_option genInjectivity false in
inductive Input where
 | empty (identity : String := "empty-One")
 | rows (values : List Incidence)

theorem Input.empty.inj {identity identity_1 : String} (h : Input.empty identity = Input.empty identity_1) :
    identity = identity_1 := by
  cases h
  exact rfl

theorem Input.empty.inj_iff {identity identity_1 : String} :
    Input.empty identity = Input.empty identity_1 ↔ identity = identity_1 := by
  constructor
  · exact Input.empty.inj
  · rintro h0
    cases h0
    rfl

theorem Input.rows.inj {values values_1 : List Incidence} (h : Input.rows values = Input.rows values_1) :
    values = values_1 := by
  cases h
  exact rfl

theorem Input.rows.inj_iff {values values_1 : List Incidence} :
    Input.rows values = Input.rows values_1 ↔ values = values_1 := by
  constructor
  · exact Input.rows.inj
  · rintro h0
    cases h0
    rfl

set_option genInjectivity false in
inductive BondSupport where
 | empty (identity : String := "empty-One")
 | positive (value : Topology)

theorem BondSupport.empty.inj {identity identity_1 : String} (h : BondSupport.empty identity = BondSupport.empty identity_1) :
    identity = identity_1 := by
  cases h
  exact rfl

theorem BondSupport.empty.inj_iff {identity identity_1 : String} :
    BondSupport.empty identity = BondSupport.empty identity_1 ↔ identity = identity_1 := by
  constructor
  · exact BondSupport.empty.inj
  · rintro h0
    cases h0
    rfl

theorem BondSupport.positive.inj {value value_1 : Topology} (h : BondSupport.positive value = BondSupport.positive value_1) :
    value = value_1 := by
  cases h
  exact rfl

theorem BondSupport.positive.inj_iff {value value_1 : Topology} :
    BondSupport.positive value = BondSupport.positive value_1 ↔ value = value_1 := by
  constructor
  · exact BondSupport.positive.inj
  · rintro h0
    cases h0
    rfl

def forceRows (entity : String) (rows : List Incidence) : Except String Topology := do
 if h : 0<rows.length then
  topology (← heldLabel "chemical-entity" entity) rows ⟨rows.length,h⟩
   (← heldLabel "chemical-class" "organometallic")
 else throw "host empty tuple is not structural EmptyOne"
def forced (entity : String) : Input → Except String BondSupport
 | .empty _ => .ok (.empty "empty-One")
 | .rows rows => (forceRows entity rows).map BondSupport.positive
def appendDirect (t : Topology) (i : Incidence) : Except String Topology :=
 forceRows t.entity.label (t.incidences++[i])
def first : Except String Topology := do forceRows "one" [← direct "M1" "C1" ⟨2,by decide⟩]
def second : Except String Topology := do appendDirect (← first) (← direct "M1" "C2" ⟨2,by decide⟩)
def absenceWitness : Bool := match forced "absent" (.empty "empty-One") with
 | .ok (.empty _) => true | .error _ | .ok (.positive _) => false
def firstWitness : Bool := match first with
 | .error _ => false
 | .ok t => t.directCount.value==1 && Text.equal t.classification.label "organometallic"
def successorWitness : Bool := match second with
 | .error _ => false | .ok t => t.directCount.value==2
def duplicateControl : Except String Topology := do
 let row ← direct "M1" "C1" ⟨2,by decide⟩
 forceRows "bad" [row,row]
def duplicateWitness : Bool := match duplicateControl with
 | .error _ => true | .ok _ => false
theorem absencePassed : absenceWitness=true := by decide
theorem firstPassed : firstWitness=true := by decide
theorem successorPassed : successorWitness=true := by decide
theorem duplicatePassed : duplicateWitness=true := by decide
end SFT.Chemistry.OrganometallicBond
