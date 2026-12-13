import SFT.Applications.Discovery.USDEPhysics
open SFT.Host.Binary64 (Scalar)
set_option backward.match.sparseCases false
namespace SFT.Applications.Discovery.USDEAutonomous
open SFT.Applications.Discovery
open SFT.Applications.Discovery.USDEPhysics
open SFT.Applications.Discovery.USDECore
open SFT.Applications.Discovery.USDEEigenvalues
open SFT.Applications.Discovery.USDESweep

set_option genInjectivity false in
structure DiscoveredAlignment where
 alignment : PhysicsAlignment
 provesT1T4 : Bool

theorem DiscoveredAlignment.mk.inj {x0 x1 y0 y1} (h : DiscoveredAlignment.mk x0 x1 = DiscoveredAlignment.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem DiscoveredAlignment.mk.inj_iff {x0 x1 y0 y1} : DiscoveredAlignment.mk x0 x1 = DiscoveredAlignment.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact DiscoveredAlignment.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl

set_option genInjectivity false in
structure RuntimeState where
 verifiedSectors : List (Int × List Fraction) := []
 discoveredAlignments : List DiscoveredAlignment := []

theorem RuntimeState.mk.inj {x0 x1 y0 y1} (h : RuntimeState.mk x0 x1 = RuntimeState.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem RuntimeState.mk.inj_iff {x0 x1 y0 y1} : RuntimeState.mk x0 x1 = RuntimeState.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact RuntimeState.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl

set_option genInjectivity false in
structure SectorVisit where
 sector : Int
 groupSize : Nat
 proof : AnalyticalProof
 eigenvalues : List Scalar
 physics : PhysicsResult

theorem SectorVisit.mk.inj {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} (h : SectorVisit.mk x0 x1 x2 x3 x4 = SectorVisit.mk y0 y1 y2 y3 y4) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem SectorVisit.mk.inj_iff {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} : SectorVisit.mk x0 x1 x2 x3 x4 = SectorVisit.mk y0 y1 y2 y3 y4 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  constructor
  · exact SectorVisit.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl

set_option genInjectivity false in
structure AutonomousResult where
 state : RuntimeState
 coordinatesScanned : Nat
 candidateGroups : Nat
 sectorsProven : Nat
 sectorsScanned : Nat
 visits : List SectorVisit
 skippedMixedDenominators : List (List Int)

theorem AutonomousResult.mk.inj {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} (h : AutonomousResult.mk x0 x1 x2 x3 x4 x5 x6 = AutonomousResult.mk y0 y1 y2 y3 y4 y5 y6) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem AutonomousResult.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} : AutonomousResult.mk x0 x1 x2 x3 x4 x5 x6 = AutonomousResult.mk y0 y1 y2 y3 y4 y5 y6 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  constructor
  · exact AutonomousResult.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    rfl


def registerSector (state : RuntimeState) (sector : Int) (group : List Fraction) : RuntimeState :=
 if state.verifiedSectors.any (fun pair => decide (pair.1=sector)) then
  {state with verifiedSectors := state.verifiedSectors.map (fun pair => if pair.1=sector then (sector,group) else pair)}
 else {state with verifiedSectors := state.verifiedSectors++[(sector,group)]}

def autonomousScan (particles : ParticleQueries) (scan : GroupScan) (initial : RuntimeState := {}) : Except String AutonomousResult := do
 let initialResult : AutonomousResult := {state := initial,coordinatesScanned := scan.coordinatesScanned,candidateGroups := scan.groups.length,sectorsProven := 0,sectorsScanned := scan.groups.length,visits := [],skippedMixedDenominators := []}
 scan.groups.foldlM (fun result group => do
  match group with
  | [] => return result
  | first::_ =>
   let denominators := group.foldl (fun out x => if out.any (fun d => decide (d=x.denominator)) then out else x.denominator::out) []
   if denominators.length ≠ 1 then
    return {result with skippedMixedDenominators := result.skippedMixedDenominators++[Reports.sortInts denominators]}
   let sector := first.denominator+1
   let proof := runAutoProof group sector
   let state := registerSector result.state sector group
   let eigenvalues ← solveEigenvalues sector
   let physics := crossReferencePhysics particles sector eigenvalues
   let state := {state with discoveredAlignments := state.discoveredAlignments++physics.alignments.map (fun alignment => {alignment,provesT1T4 := proof.proves})}
   return {result with state,sectorsProven := result.sectorsProven+(if proof.proves then 1 else 0),visits := result.visits++[{sector,groupSize := group.length,proof,eigenvalues,physics}]}) initialResult
def autonomousLoop (particles : ParticleQueries) (initial : RuntimeState := {}) (limit : Nat := 120) (analytical : Bool := false) : Except String AutonomousResult :=
 autonomousScan particles (candidateGroups limit analytical) initial
end SFT.Applications.Discovery.USDEAutonomous
