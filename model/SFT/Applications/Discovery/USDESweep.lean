import SFT.Applications.Discovery.USDEMatching
open SFT.Host.Binary64 (Scalar)
set_option backward.match.sparseCases false
namespace SFT.Applications.Discovery.USDESweep
open SFT.Applications.Discovery
open SFT.Applications.Discovery.Reports
open SFT.Applications.Discovery.USDEMatching
open SFT.Applications.Discovery.USDEEigenvalues
open SFT.Host.Text

set_option genInjectivity false in
structure GroupScan where
 groups : List (List Fraction)
 coordinatesScanned : Nat

theorem GroupScan.mk.inj {x0 x1 y0 y1} (h : GroupScan.mk x0 x1 = GroupScan.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem GroupScan.mk.inj_iff {x0 x1 y0 y1} : GroupScan.mk x0 x1 = GroupScan.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact GroupScan.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl


def candidateGroups (limit : Nat) (analytical : Bool) : GroupScan :=
 if analytical then
  let groups := (List.range (limit-1)).flatMap (fun i => USDECore.resolveSectorGroupsAnalytically (Int.ofNat (i+2)))
  let sorted := sortGroups (groups.map (fun members => ({key := [],members} : OrbitGroup)))
  {groups := sorted.map OrbitGroup.members,coordinatesScanned := groups.length}
 else
  let closed := USDECore.closedSet limit
  let groups := closed.foldl (fun groups x => insertGroup x (USDECore.binaryOrbitSet x) groups) []
  {groups := (sortGroups groups).map OrbitGroup.members,coordinatesScanned := closed.length}

def sameKey (a b : Alignment) : Bool := decide (a.sector=b.sector) && SFT.Host.Text.equal a.family b.family && SFT.Host.Text.equal a.name b.name

-- Keep the first alignment for a key. Collisions only affect bucket length.
private def bucketIndex (a : Alignment) (size : Nat) : Nat :=
 let step := fun (h : Nat) (b : UInt8) => (h * 256 + b.toNat) % size
 let h := a.family.toUTF8.data.toList.foldl step a.sector.natAbs
 (a.name.toUTF8.data.toList.foldl step h) % size

def uniqueAlignments (xs : List Alignment) : List Alignment :=
 let size := xs.length + 1
 let (_,out) := xs.foldl (fun (seen,out) x =>
  let i := bucketIndex x size
  let bucket := seen.getD i []
  if bucket.any (sameKey x) then (seen,out)
  else (seen.set! i (x::bucket),x::out))
  (Array.replicate size ([] : List Alignment), ([] : List Alignment))
 out.reverse

-- Merge contiguous runs, selecting the left element on equal scores.
private def mergeRuns {α : Type} (le : α → α → Bool) :
    Nat → List α → List α → List α → List α
 | 0, xs, ys, acc => acc.reverse ++ xs ++ ys
 | _+1, [], ys, acc => acc.reverse ++ ys
 | _+1, xs, [], acc => acc.reverse ++ xs
 | n+1, x::xs, y::ys, acc =>
   if le x y then mergeRuns le n xs (y::ys) (x::acc)
   else mergeRuns le n (x::xs) ys (y::acc)

private def sortRuns {α : Type} (le : α → α → Bool) : Nat → List α → List α
 | 0, xs => xs
 | n+1, xs =>
   let len := xs.length
   if len < 2 then xs else
   let mid := (len+1)/2
   mergeRuns le len (sortRuns le n (xs.take mid)) (sortRuns le n (xs.drop mid)) []

def stableSort {α : Type} (xs : List α) (le : α → α → Bool) : List α :=
 sortRuns le xs.length xs

set_option genInjectivity false in
structure AnnotatedAlignment where
 alignment : Alignment
 expectedChanceMatches : Scalar
 globalSignificance : Scalar
 beyondChance : Bool

theorem AnnotatedAlignment.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : AnnotatedAlignment.mk x0 x1 x2 x3 = AnnotatedAlignment.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem AnnotatedAlignment.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : AnnotatedAlignment.mk x0 x1 x2 x3 = AnnotatedAlignment.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact AnnotatedAlignment.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl

set_option genInjectivity false in
structure SweepResult where
 coordinatesScanned : Nat
 candidateGroups : Nat
 comparisonsPerformed : Nat
 nullExpectedAlignments : Scalar
 alignments : List AnnotatedAlignment

theorem SweepResult.mk.inj {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} (h : SweepResult.mk x0 x1 x2 x3 x4 = SweepResult.mk y0 y1 y2 y3 y4) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem SweepResult.mk.inj_iff {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} : SweepResult.mk x0 x1 x2 x3 x4 = SweepResult.mk y0 y1 y2 y3 y4 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  constructor
  · exact SweepResult.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl


set_option genInjectivity false in
structure Accumulation where
 comparisons : Nat := 0
 chunks : List (List Alignment) := []

theorem Accumulation.mk.inj {x0 x1 y0 y1} (h : Accumulation.mk x0 x1 = Accumulation.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem Accumulation.mk.inj_iff {x0 x1 y0 y1} : Accumulation.mk x0 x1 = Accumulation.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact Accumulation.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl


def sweepGroup (db : Database) (toleranceSigmas : Scalar) (state : Accumulation) (group : List Fraction) : Except String Accumulation := do
 match group with
 | [] => return state
 | first::_ =>
  if !(group.all (fun x => decide (x.denominator=first.denominator))) then return state
  let sector := first.denominator+1
  let families ← solveEigenvaluesOpenEnded sector
  families.foldlM (fun state family => do
   let result ← crossReferenceOpenEnded db toleranceSigmas sector family.eigenvalues family.description
   return {comparisons := state.comparisons+result.comparisons,chunks := result.alignments::state.chunks}) state

def discoverySweepScan (db : Database) (scan : GroupScan) (toleranceSigmas : Scalar := 5.0) : Except String SweepResult := do
 let accumulated ← scan.groups.foldlM (sweepGroup db toleranceSigmas) {}
 let sorted := stableSort accumulated.chunks.reverse.flatten (fun a b => decide (a.significance ≥ b.significance))
 let unique := uniqueAlignments sorted
 match db.targets with
 | [] => .error "max() arg is an empty sequence"
 | first::rest =>
  let maximum := rest.foldl (fun value target => if target.value > value then target.value else value) first.value
  let minimum := rest.foldl (fun value target => if target.value < value then target.value else value) first.value
  if minimum == 0.0 then .error "float division by zero" else
  if maximum/minimum <= 0.0 then .error "math domain error" else
  let logRange := Scalar.log10 (maximum/minimum)*2.302585092994046
  let logRange := if logRange > 1e-9 then logRange else 1e-9
  let comparisons := Scalar.ofNat accumulated.comparisons
  let nullExpectedAlignments := comparisons*2.0*(2.0/100.0)/logRange
  let dbSize := Scalar.ofNat db.targets.length
  let alignments := unique.map (fun alignment =>
   let dev := alignment.deviationPct/100.0
   let expectedChanceMatches := (comparisons/dbSize)*2.0*dev/logRange
   let globalSignificance := -Scalar.log10 (if expectedChanceMatches > 1e-12 then expectedChanceMatches else 1e-12)
   {alignment,expectedChanceMatches,globalSignificance,beyondChance := decide (expectedChanceMatches < 1.0)})
  .ok {coordinatesScanned := scan.coordinatesScanned,candidateGroups := scan.groups.length,comparisonsPerformed := accumulated.comparisons,nullExpectedAlignments,alignments}
def discoverySweep (db : Database) (limit : Nat := 120) (toleranceSigmas : Scalar := 5.0) (analytical : Bool := false) : Except String SweepResult :=
 discoverySweepScan db (candidateGroups limit analytical) toleranceSigmas
end SFT.Applications.Discovery.USDESweep
