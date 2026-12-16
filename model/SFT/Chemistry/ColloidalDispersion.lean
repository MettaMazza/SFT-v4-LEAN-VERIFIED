import SFT.Chemistry.SurfaceAdsorption
namespace SFT.Chemistry.ColloidalDispersion
open SFT.Foundation.Count.TraceDerivation
abbrev HeldLabel := SFT.Physics.CapabilityValues.HeldLabel
abbrev PositiveCount := SFT.Physics.CapabilityValues.PositiveCount
abbrev Raw := SurfaceAdsorption.Raw
abbrev admit := SurfaceAdsorption.admit

set_option genInjectivity false in
structure Context where
 raw : Raw
 accepted : admit raw=.ok raw
 geometry : ChemicalPhase.Boundary
 continuous : ChemicalPhase.Record
 sameGeometry : continuous.boundary=geometry
 continuousIdentity : continuous.raw.identity=raw.secondPhase.label
 dispersedTrace : List HeldLabel
 distinctTrace : dispersedTrace≠geometry.trace continuous.root
 lowerSize : PositiveCount
 upperSize : PositiveCount
 observationInterval : PositiveCount
 conditions : SFT.Host.Canonical.Value
 sourceRecord : SFT.Host.Canonical.Value

theorem Context.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12} (h : Context.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = Context.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12) : x0 = y0 ∧ HEq x1 y1 ∧ x2 = y2 ∧ x3 = y3 ∧ HEq x4 y4 ∧ HEq x5 y5 ∧ x6 = y6 ∧ HEq x7 y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 ∧ x11 = y11 ∧ x12 = y12 := by
  cases h
  exact ⟨rfl, HEq.rfl, rfl, rfl, HEq.rfl, HEq.rfl, rfl, HEq.rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Context.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12} : Context.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = Context.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 ↔ x0 = y0 ∧ HEq x1 y1 ∧ x2 = y2 ∧ x3 = y3 ∧ HEq x4 y4 ∧ HEq x5 y5 ∧ x6 = y6 ∧ HEq x7 y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 ∧ x11 = y11 ∧ x12 = y12 := by
  constructor
  · exact Context.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12⟩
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
    rfl


set_option genInjectivity false in
structure Particle (context : Context) where
 region : ChemicalPhase.Record
 sameGeometry : region.boundary=context.geometry
 phaseIdentity : region.raw.identity=context.raw.firstPhase.label
 sameTrace : context.geometry.trace region.root=context.dispersedTrace
 interface : ChemicalPhase.Interface context.geometry region.root
 outsideInMedium : ChemicalPhase.InPhase context.geometry context.continuous.root interface.outside
 position : HeldLabel
 size : PositiveCount
 completeSize : region.members.length=size.value
 lowerBound : context.lowerSize.value≤size.value
 upperBound : size.value≤context.upperSize.value
 sourceRecord : SFT.Host.Canonical.Value

theorem Particle.mk.inj {context : Context} {region : SFT.Chemistry.ChemicalPhase.Record} {sameGeometry : SFT.Chemistry.ChemicalPhase.Record.boundary region = Context.geometry context} {phaseIdentity : SFT.Chemistry.ChemicalPhase.Raw.identity (SFT.Chemistry.ChemicalPhase.Record.raw region) = SFT.Physics.CapabilityValues.HeldLabel.label (SFT.Chemistry.SurfaceAdsorption.Raw.firstPhase (Context.raw context))} {sameTrace : SFT.Chemistry.ChemicalPhase.Boundary.trace (Context.geometry context) (SFT.Chemistry.ChemicalPhase.Record.root region) = Context.dispersedTrace context} {interface : SFT.Chemistry.ChemicalPhase.Interface (Context.geometry context) (SFT.Chemistry.ChemicalPhase.Record.root region)} {outsideInMedium : SFT.Chemistry.ChemicalPhase.InPhase (Context.geometry context) (SFT.Chemistry.ChemicalPhase.Record.root (Context.continuous context)) (SFT.Chemistry.ChemicalPhase.Interface.outside interface)} {position : HeldLabel} {size : PositiveCount} {completeSize : List.length (SFT.Chemistry.ChemicalPhase.Record.members region) = SFT.Physics.CapabilityValues.PositiveCount.value size} {lowerBound : SFT.Physics.CapabilityValues.PositiveCount.value (Context.lowerSize context) ≤ SFT.Physics.CapabilityValues.PositiveCount.value size} {upperBound : SFT.Physics.CapabilityValues.PositiveCount.value size ≤ SFT.Physics.CapabilityValues.PositiveCount.value (Context.upperSize context)} {sourceRecord : SFT.Host.Canonical.Value} {region_1 : SFT.Chemistry.ChemicalPhase.Record} {sameGeometry_1 : SFT.Chemistry.ChemicalPhase.Record.boundary region_1 = Context.geometry context} {phaseIdentity_1 : SFT.Chemistry.ChemicalPhase.Raw.identity (SFT.Chemistry.ChemicalPhase.Record.raw region_1) = SFT.Physics.CapabilityValues.HeldLabel.label (SFT.Chemistry.SurfaceAdsorption.Raw.firstPhase (Context.raw context))} {sameTrace_1 : SFT.Chemistry.ChemicalPhase.Boundary.trace (Context.geometry context) (SFT.Chemistry.ChemicalPhase.Record.root region_1) = Context.dispersedTrace context} {interface_1 : SFT.Chemistry.ChemicalPhase.Interface (Context.geometry context) (SFT.Chemistry.ChemicalPhase.Record.root region_1)} {outsideInMedium_1 : SFT.Chemistry.ChemicalPhase.InPhase (Context.geometry context) (SFT.Chemistry.ChemicalPhase.Record.root (Context.continuous context)) (SFT.Chemistry.ChemicalPhase.Interface.outside interface_1)} {position_1 : HeldLabel} {size_1 : PositiveCount} {completeSize_1 : List.length (SFT.Chemistry.ChemicalPhase.Record.members region_1) = SFT.Physics.CapabilityValues.PositiveCount.value size_1} {lowerBound_1 : SFT.Physics.CapabilityValues.PositiveCount.value (Context.lowerSize context) ≤ SFT.Physics.CapabilityValues.PositiveCount.value size_1} {upperBound_1 : SFT.Physics.CapabilityValues.PositiveCount.value size_1 ≤ SFT.Physics.CapabilityValues.PositiveCount.value (Context.upperSize context)} {sourceRecord_1 : SFT.Host.Canonical.Value} (h : Particle.mk region sameGeometry phaseIdentity sameTrace interface outsideInMedium position size completeSize lowerBound upperBound sourceRecord = Particle.mk region_1 sameGeometry_1 phaseIdentity_1 sameTrace_1 interface_1 outsideInMedium_1 position_1 size_1 completeSize_1 lowerBound_1 upperBound_1 sourceRecord_1) :
    region = region_1 ∧ interface ≍ interface_1 ∧ position = position_1 ∧ size = size_1 ∧ sourceRecord = sourceRecord_1 := by
  cases h
  exact ⟨rfl, HEq.rfl, rfl, rfl, rfl⟩

theorem Particle.mk.inj_iff {context : Context} {region : SFT.Chemistry.ChemicalPhase.Record} {sameGeometry : SFT.Chemistry.ChemicalPhase.Record.boundary region = Context.geometry context} {phaseIdentity : SFT.Chemistry.ChemicalPhase.Raw.identity (SFT.Chemistry.ChemicalPhase.Record.raw region) = SFT.Physics.CapabilityValues.HeldLabel.label (SFT.Chemistry.SurfaceAdsorption.Raw.firstPhase (Context.raw context))} {sameTrace : SFT.Chemistry.ChemicalPhase.Boundary.trace (Context.geometry context) (SFT.Chemistry.ChemicalPhase.Record.root region) = Context.dispersedTrace context} {interface : SFT.Chemistry.ChemicalPhase.Interface (Context.geometry context) (SFT.Chemistry.ChemicalPhase.Record.root region)} {outsideInMedium : SFT.Chemistry.ChemicalPhase.InPhase (Context.geometry context) (SFT.Chemistry.ChemicalPhase.Record.root (Context.continuous context)) (SFT.Chemistry.ChemicalPhase.Interface.outside interface)} {position : HeldLabel} {size : PositiveCount} {completeSize : List.length (SFT.Chemistry.ChemicalPhase.Record.members region) = SFT.Physics.CapabilityValues.PositiveCount.value size} {lowerBound : SFT.Physics.CapabilityValues.PositiveCount.value (Context.lowerSize context) ≤ SFT.Physics.CapabilityValues.PositiveCount.value size} {upperBound : SFT.Physics.CapabilityValues.PositiveCount.value size ≤ SFT.Physics.CapabilityValues.PositiveCount.value (Context.upperSize context)} {sourceRecord : SFT.Host.Canonical.Value} {region_1 : SFT.Chemistry.ChemicalPhase.Record} {sameGeometry_1 : SFT.Chemistry.ChemicalPhase.Record.boundary region_1 = Context.geometry context} {phaseIdentity_1 : SFT.Chemistry.ChemicalPhase.Raw.identity (SFT.Chemistry.ChemicalPhase.Record.raw region_1) = SFT.Physics.CapabilityValues.HeldLabel.label (SFT.Chemistry.SurfaceAdsorption.Raw.firstPhase (Context.raw context))} {sameTrace_1 : SFT.Chemistry.ChemicalPhase.Boundary.trace (Context.geometry context) (SFT.Chemistry.ChemicalPhase.Record.root region_1) = Context.dispersedTrace context} {interface_1 : SFT.Chemistry.ChemicalPhase.Interface (Context.geometry context) (SFT.Chemistry.ChemicalPhase.Record.root region_1)} {outsideInMedium_1 : SFT.Chemistry.ChemicalPhase.InPhase (Context.geometry context) (SFT.Chemistry.ChemicalPhase.Record.root (Context.continuous context)) (SFT.Chemistry.ChemicalPhase.Interface.outside interface_1)} {position_1 : HeldLabel} {size_1 : PositiveCount} {completeSize_1 : List.length (SFT.Chemistry.ChemicalPhase.Record.members region_1) = SFT.Physics.CapabilityValues.PositiveCount.value size_1} {lowerBound_1 : SFT.Physics.CapabilityValues.PositiveCount.value (Context.lowerSize context) ≤ SFT.Physics.CapabilityValues.PositiveCount.value size_1} {upperBound_1 : SFT.Physics.CapabilityValues.PositiveCount.value size_1 ≤ SFT.Physics.CapabilityValues.PositiveCount.value (Context.upperSize context)} {sourceRecord_1 : SFT.Host.Canonical.Value} :
    Particle.mk region sameGeometry phaseIdentity sameTrace interface outsideInMedium position size completeSize lowerBound upperBound sourceRecord = Particle.mk region_1 sameGeometry_1 phaseIdentity_1 sameTrace_1 interface_1 outsideInMedium_1 position_1 size_1 completeSize_1 lowerBound_1 upperBound_1 sourceRecord_1 ↔ region = region_1 ∧ interface ≍ interface_1 ∧ position = position_1 ∧ size = size_1 ∧ sourceRecord = sourceRecord_1 := by
  constructor
  · exact Particle.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl


theorem everyRegionCellSamePhase {c : Context} (p : Particle c) (cell : String) (held : cell∈p.region.members) :
 c.geometry.trace cell=c.dispersedTrace := by
 have h := ChemicalPhase.completeIntensiveHomogeneity p.region cell held
 unfold ChemicalPhase.intensiveIdentity at h
 rw [p.sameGeometry] at h
 exact h.trans p.sameTrace

theorem dispersedCellOutsideContinuous {c : Context} (p : Particle c) (cell : String) (held : cell∈p.region.members) :
 ¬ChemicalPhase.InPhase c.geometry c.continuous.root cell := by
 apply ChemicalPhase.differentTraceExcluded
 intro same
 exact c.distinctTrace ((everyRegionCellSamePhase p cell held).symm.trans same)

theorem completeInterfaceRetained {c : Context} (p : Particle c) :
 ChemicalPhase.InPhase c.geometry p.region.root p.interface.inside ∧
 ¬ChemicalPhase.InPhase c.geometry p.region.root p.interface.outside :=
 ChemicalPhase.interfaceSeparates _ _ _

theorem interfaceBordersMedium {c : Context} (p : Particle c) :
 ChemicalPhase.InPhase c.geometry c.continuous.root p.interface.outside := p.outsideInMedium

theorem sourceSizeBounds {c : Context} (p : Particle c) :
 c.lowerSize.value≤p.region.members.length ∧ p.region.members.length≤c.upperSize.value := by
 rw [p.completeSize]
 exact ⟨p.lowerBound,p.upperBound⟩

def disjoint {c : Context} (p q : Particle c) : Prop :=
 p.position≠q.position ∧ ∀ cell∈p.region.members, cell∉q.region.members

inductive Separated {c : Context} : List (Particle c) → Prop where
 | empty : Separated []
 | next (p : Particle c) (rest : List (Particle c))
   (apart : ∀ q∈rest, disjoint p q) (tail : Separated rest) : Separated (p::rest)

set_option genInjectivity false in
structure Population where
 context : Context
 first : Particle context
 rest : List (Particle context)
 separated : Separated (first::rest)
 completeCount : context.raw.carriers.value=(first::rest).length

theorem Population.mk.inj {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} (h : Population.mk x0 x1 x2 x3 x4 = Population.mk y0 y1 y2 y3 y4) : x0 = y0 ∧ HEq x1 y1 ∧ HEq x2 y2 ∧ HEq x3 y3 ∧ HEq x4 y4 := by
  cases h
  exact ⟨rfl, HEq.rfl, HEq.rfl, HEq.rfl, HEq.rfl⟩

theorem Population.mk.inj_iff {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} : Population.mk x0 x1 x2 x3 x4 = Population.mk y0 y1 y2 y3 y4 ↔ x0 = y0 ∧ HEq x1 y1 ∧ HEq x2 y2 ∧ HEq x3 y3 ∧ HEq x4 y4 := by
  constructor
  · exact Population.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl


def particles (p : Population) := p.first::p.rest

def distribution {c : Context} (ps : List (Particle c)) := ps.map fun p =>
 (p.region.raw.identity,p.region.members,p.position,p.size,p.interface.inside,p.interface.outside,p.sourceRecord)

theorem completePopulationPositive (p : Population) : 0<(particles p).length := Nat.zero_lt_succ _

theorem allParticleIdentities (p : Population) (q : Particle p.context) (held : q∈particles p) :
 q.region.raw.identity=p.context.raw.firstPhase.label := q.phaseIdentity

theorem everyParticleBounded (p : Population) (q : Particle p.context) (held : q∈particles p) :
 p.context.lowerSize.value≤q.region.members.length ∧ q.region.members.length≤p.context.upperSize.value :=
 sourceSizeBounds q

theorem distributionCount {c : Context} (ps : List (Particle c)) : (distribution ps).length=ps.length :=
 SFT.Foundation.CommonRefinement.mapLength _ _

theorem registeredPopulationCount (p : Population) : (distribution (particles p)).length=p.context.raw.carriers.value :=
 (distributionCount _).trans p.completeCount.symm

theorem singleRegionBase {c : Context} (q : Particle c) : Separated [q] :=
 .next q [] (fun other h => by cases h) .empty

theorem separatedAppend {c : Context} (ps : List (Particle c)) (fresh : Particle c)
 (prior : Separated ps) (apart : ∀ old∈ps, disjoint old fresh) : Separated (ps++[fresh]) := by
 induction prior with
 | empty => exact singleRegionBase fresh
 | next first rest separated tail ih =>
   apply Separated.next
   · intro other member
     cases memAppendCases other rest [fresh] member with
     | inl held => exact separated other held
     | inr held =>
       cases held with
       | head => exact apart first (.head _)
       | tail _ impossible => cases impossible
   · exact ih (fun old held => apart old (.tail _ held))

-- The fixed observation context is retained; the population count is read
-- from the complete occurrence word after extension.
set_option genInjectivity false in
structure Extension (p : Population) where
 fresh : Particle p.context
 apart : ∀ old∈particles p, disjoint old fresh

theorem Extension.mk.inj {p : Population} {fresh : Particle (Population.context p)} {apart : ∀ (old : Particle (Population.context p)), old ∈ particles p → disjoint old fresh} {fresh_1 : Particle (Population.context p)} {apart_1 : ∀ (old : Particle (Population.context p)), old ∈ particles p → disjoint old fresh_1} (h : Extension.mk fresh apart = Extension.mk fresh_1 apart_1) :
    fresh = fresh_1 := by
  cases h
  exact rfl

theorem Extension.mk.inj_iff {p : Population} {fresh : Particle (Population.context p)} {apart : ∀ (old : Particle (Population.context p)), old ∈ particles p → disjoint old fresh} {fresh_1 : Particle (Population.context p)} {apart_1 : ∀ (old : Particle (Population.context p)), old ∈ particles p → disjoint old fresh_1} :
    Extension.mk fresh apart = Extension.mk fresh_1 apart_1 ↔ fresh = fresh_1 := by
  constructor
  · exact Extension.mk.inj
  · rintro h0
    cases h0
    rfl


def extendedParticles {p : Population} (e : Extension p) := particles p++[e.fresh]

theorem extendedSeparated {p : Population} (e : Extension p) : Separated (extendedParticles e) :=
 separatedAppend _ _ p.separated e.apart

theorem priorParticleRetained {p : Population} (e : Extension p) (old : Particle p.context)
 (held : old∈particles p) : old∈extendedParticles e := memAppendLeft _ _ _ held

theorem exactPopulationSuccessor {p : Population} (e : Extension p) :
 (extendedParticles e).length=p.context.raw.carriers.value+1 := by
 change ((p.first::p.rest)++[e.fresh]).length=p.context.raw.carriers.value+1
 rw [SFT.Foundation.CommonRefinement.appendLength,← p.completeCount]
 rfl

theorem completeDistributionSuccessor {p : Population} (e : Extension p) :
 distribution (extendedParticles e)=distribution (particles p)++distribution [e.fresh] :=
 SFT.Mathematics.ExactTraceArithmetic.mapAppend _ _ _

theorem newRegionHasSamePhase {p : Population} (e : Extension p) :
 e.fresh.region.raw.identity=p.context.raw.firstPhase.label := e.fresh.phaseIdentity

theorem newRegionRemainsBounded {p : Population} (e : Extension p) :
 p.context.lowerSize.value≤e.fresh.region.members.length ∧ e.fresh.region.members.length≤p.context.upperSize.value :=
 sourceSizeBounds _

def sourceTrace (p : Population) :=
 (p.context.raw,p.context.geometry.resolution,p.context.observationInterval,p.context.conditions,
 p.context.continuous.raw,p.context.sourceRecord,distribution (particles p))

def extensionTrace {p : Population} (e : Extension p) :=
 (p.context.geometry.resolution,p.context.observationInterval,p.context.conditions,
 p.context.continuous.raw,distribution (extendedParticles e))
end SFT.Chemistry.ColloidalDispersion
