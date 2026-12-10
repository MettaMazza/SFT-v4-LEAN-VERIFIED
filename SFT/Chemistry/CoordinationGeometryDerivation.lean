import SFT.Chemistry.CoordinationGeometry
namespace SFT.Chemistry.CoordinationGeometryDerivation
open SFT.Chemistry.CoordinationGeometry
open SFT.Physics.CapabilityValues

theorem constructedExact (central : HeldLabel) (positions : List Position) (edges : List Adjacency) (out : Geometry)
 (accepted : construct central positions edges = .ok out) : out = ⟨central,positions,edges⟩ := by
 unfold construct at accepted
 dsimp only at accepted
 cases guard0 : (!SFT.Host.Text.equal central.family "coordination-central-occurrence") with
 | true => rw [guard0] at accepted; cases accepted
 | false =>
  rw [guard0] at accepted
  cases guard1 : (positions.isEmpty) with
  | true => rw [guard1] at accepted; cases accepted
  | false =>
   rw [guard1] at accepted
   cases guard2 : (!completeSequence 1 positions) with
   | true => rw [guard2] at accepted; cases accepted
   | false =>
    rw [guard2] at accepted
    cases guard3 : (!MulticentreSupport.distinct (positions.map Position.ligandOccurrence)) with
    | true => rw [guard3] at accepted; cases accepted
    | false =>
     rw [guard3] at accepted
     cases guard4 : (!distinctOrientations (positions.map Position.orientationWord)) with
     | true => rw [guard4] at accepted; cases accepted
     | false =>
      rw [guard4] at accepted
      cases guard5 : (!(edges.all fun e => MulticentreSupport.contains (positions.map Position.ligandOccurrence) e.first && MulticentreSupport.contains (positions.map Position.ligandOccurrence) e.second)) with
      | true => rw [guard5] at accepted; cases accepted
      | false =>
       rw [guard5] at accepted
       cases guard6 : (!MulticentreSupport.distinctEdges (edges.map fun e => ⟨e.first,e.second⟩)) with
       | true => rw [guard6] at accepted; cases accepted
       | false =>
        rw [guard6] at accepted
        exact (Except.ok.inj accepted).symm

theorem forcedExact (entity : CoordinationEntity.Entity) (geometry : Geometry) (out : Record)
 (accepted : forced entity geometry = .ok out) :
 out.central = geometry.central ∧ out.positiveCoordinationCount.value = geometry.positions.length ∧
 out.positions = geometry.positions ∧ out.adjacencies = geometry.adjacencies ∧
 out.generatedSpaceRank.value = 3 ∧ out.boundaryRank.value = 2 ∧
 out.exactGeometrySignature = signature geometry := by
 unfold forced at accepted
 cases centre : (!MulticentreSupport.sameLabel entity.centralOccurrence geometry.central) with
 | true => rw [centre] at accepted; cases accepted
 | false =>
  rw [centre] at accepted
  cases ligands : (!MulticentreSupport.sameWord (geometry.positions.map Position.ligandOccurrence)
   (entity.orderedAttachments.map CoordinationEntity.Attachment.ligandOccurrence)) with
  | true => rw [ligands] at accepted; cases accepted
  | false =>
   rw [ligands] at accepted
   cases width : geometry.positions.length with
   | zero => rw [width] at accepted; cases accepted
   | succ n =>
    rw [width] at accepted
    cases accepted
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩

theorem appendedGeometryPreserves (entityBefore entityAfter : CoordinationEntity.Entity)
 (prior extended : Geometry) (next : Position) (newEdges : List Adjacency) (before after : Record)
 (built : construct prior.central (prior.positions++[next]) (prior.adjacencies++newEdges) = .ok extended)
 (beforeAccepted : forced entityBefore prior = .ok before)
 (afterAccepted : forced entityAfter extended = .ok after) :
 after.central = before.central ∧
 after.positiveCoordinationCount.value = before.positiveCoordinationCount.value+1 ∧
 after.positions.take before.positions.length = before.positions ∧
 after.adjacencies.take before.adjacencies.length = before.adjacencies ∧
 (after.generatedSpaceRank.value = 3 ∧ before.generatedSpaceRank.value = 3) ∧
 (after.boundaryRank.value = 2 ∧ before.boundaryRank.value = 2) := by
 have exactExtended := constructedExact _ _ _ _ built
 have priorExact := forcedExact _ _ _ beforeAccepted
 have nextExact := forcedExact _ _ _ afterAccepted
 rw [exactExtended] at nextExact
 rcases priorExact with ⟨bc,bn,bp,be,bs,bb,_⟩
 rcases nextExact with ⟨ac,an,ap,ae,ast,ab,_⟩
 have retainedPrefix {α : Type} (xs ys : List α) : (xs++ys).take xs.length = xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
   change x :: (xs++ys).take xs.length = x::xs
   exact congrArg (List.cons x) ih
 refine ⟨?_,?_,?_,?_,⟨ast,bs⟩,⟨ab,bb⟩⟩
 · rw [ac,bc]
 · rw [an,bn]
   change (prior.positions++[next]).length = prior.positions.length+1
   generalize prior.positions = ps
   induction ps with
   | nil => rfl
   | cons p ps ih => exact congrArg Nat.succ ih
 · rw [ap,bp]
   exact retainedPrefix prior.positions [next]
 · rw [ae,be]
   exact retainedPrefix prior.adjacencies newEdges
end SFT.Chemistry.CoordinationGeometryDerivation
