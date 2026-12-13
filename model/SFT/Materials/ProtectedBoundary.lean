import SFT.Physics.CollectiveTopological
namespace SFT.Materials.ProtectedBoundary
open SFT.Physics.CollectiveTopological SFT.Mathematics.GraphOperations

-- The original carrier is joint: the boundary representative retains its
-- actual generated connection to the bulk, rather than an independent label.
set_option genInjectivity false in
structure Joint where
 complex : Complex
 origin : String
 bulkPath : List String
 boundaryPath : List String
 bulkEndpoints : endpoints bulkPath = (some origin,some origin)
 jointHistory : Trace complex bulkPath boundaryPath
 nontrivial : ¬ sameClass complex bulkPath [origin]
 gapFaces : List GeneratedGraph
 facesHeld : ∀ face, face ∈ gapFaces → face ∈ complex.faces
 conditions : SFT.Host.Canonical.Value

theorem Joint.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9} (h : Joint.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 = Joint.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ HEq x4 y4 ∧ HEq x5 y5 ∧ HEq x6 y6 ∧ x7 = y7 ∧ HEq x8 y8 ∧ x9 = y9 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, HEq.rfl, HEq.rfl, HEq.rfl, rfl, HEq.rfl, rfl⟩

theorem Joint.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9} : Joint.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 = Joint.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ HEq x4 y4 ∧ HEq x5 y5 ∧ HEq x6 y6 ∧ x7 = y7 ∧ HEq x8 y8 ∧ x9 = y9 := by
  constructor
  · exact Joint.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9⟩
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
    rfl


def gapComplex (j : Joint) : Complex where
 cells := j.complex.cells
 faces := j.gapFaces
 boundaryRecords := j.complex.boundaryRecords
 faceContained := fun face held => j.complex.faceContained face (j.facesHeld face held)

theorem gapStepIsJointStep (j : Joint) {a b : List String}
 (step : Elementary (gapComplex j) a b) : Elementary j.complex a b := by
 cases step with
 | face face held left right before after ls rs boundary source target =>
  exact .face face (j.facesHeld face held) left right before after ls rs boundary source target

theorem gapHistoryIsJointHistory (j : Joint) {a b : List String}
 (history : Trace (gapComplex j) a b) : Trace j.complex a b := by
 induction history with
 | identity valid => exact .identity _ valid
 | append prior step ih => exact .append ih (gapStepIsJointStep j step)

theorem boundaryClassForced (j : Joint) (path : List String) :
 sameClass j.complex j.bulkPath path ↔ sameClass j.complex j.boundaryPath path :=
 completeClassInvariant j.jointHistory path

theorem boundaryReturn (j : Joint) :
 endpoints j.boundaryPath = (some j.origin,some j.origin) :=
 (traceBoundary j.jointHistory).symm.trans j.bulkEndpoints

theorem boundarySupported (j : Joint) :
 pathIsValid j.complex.cells.graph j.boundaryPath = true := traceTargetValid j.jointHistory

theorem boundaryCannotContract (j : Joint) :
 ¬ sameClass j.complex j.boundaryPath [j.origin] :=
 differentClassRetained j.jointHistory [j.origin] j.nontrivial

theorem boundaryNontrivial (j : Joint) : j.boundaryPath ≠ [j.origin] := by
 intro same
 have valid := boundarySupported j
 rw [same] at valid
 have identity : Trace j.complex j.boundaryPath [j.origin] := by
  rw [same]
  exact .identity _ valid
 exact boundaryCannotContract j identity

theorem compatibleBackscatterAbsent (j : Joint) :
 ¬ Trace (gapComplex j) j.boundaryPath [j.origin] :=
 fun removal => boundaryCannotContract j (gapHistoryIsJointHistory j removal)

theorem removalClosesBulkDistinction (j : Joint)
 (removal : Trace (gapComplex j) j.boundaryPath [j.origin]) :
 sameClass j.complex j.bulkPath [j.origin] :=
 traceCompose j.jointHistory (gapHistoryIsJointHistory j removal)

theorem protectionAfterEveryAllowedHistory (j : Joint) {next : List String}
 (history : Trace (gapComplex j) j.boundaryPath next) :
 endpoints next = (some j.origin,some j.origin) ∧
 ¬ sameClass j.complex next [j.origin] :=
 ⟨(traceBoundary (gapHistoryIsJointHistory j history)).symm.trans (boundaryReturn j),
 differentClassRetained (gapHistoryIsJointHistory j history) [j.origin] (boundaryCannotContract j)⟩

def records (joints : List Joint) := joints.map (fun j => (j,j.boundaryPath))

theorem base (j : Joint) : records [j] = [(j,j.boundaryPath)] := rfl

theorem successor (joints : List Joint) (next : Joint) :
 records (joints ++ [next]) = records joints ++ [(next,next.boundaryPath)] := by
 induction joints with
 | nil => rfl
 | cons head rest ih => exact congrArg (List.cons (head,head.boundaryPath)) ih

end SFT.Materials.ProtectedBoundary
