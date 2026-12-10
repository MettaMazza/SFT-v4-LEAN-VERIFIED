import SFT.Chemistry.CoordinationEntity
namespace SFT.Chemistry.CoordinationGeometry
open SFT.Host SFT.Physics.CapabilityValues
open CoordinationEntity (Entity)
open MulticentreSupport (sameLabel sameWord distinct)

-- V3 coordination_geometry_law_v1.py. EmptyOne retains its identity field.
inductive OrientationCell where
 | held (label : HeldLabel)
 | empty (identity : String := "empty-One")
 | other

def sameCell : OrientationCell → OrientationCell → Bool
 | .held a,.held b => sameLabel a b
 | .empty a,.empty b => Text.equal a b
 | .other,.other => true
 | .held _,.empty _ | .held _,.other | .empty _,.held _ | .empty _,.other |
   .other,.held _ | .other,.empty _ => false
def sameOrientation : List OrientationCell → List OrientationCell → Bool
 | [],[] => true
 | a::as,b::bs => sameCell a b && sameOrientation as bs
 | [],_::_ | _::_,[] => false
def admittedCell : OrientationCell → Bool
 | .held a => Text.equal a.family "fold-orientation-fibre"
 | .empty _ => true
 | .other => false
def emptyCell : OrientationCell → Bool
 | .empty _ => true
 | .held _ | .other => false

structure Position where
 attachmentOrdinal : PositiveCount
 ligandOccurrence : HeldLabel
 orientationWord : List OrientationCell
def position (ordinal : PositiveCount) (ligand : HeldLabel) (word : List OrientationCell) : Except String Position := do
 if !Text.equal ligand.family "coordination-ligand-occurrence" then
  throw "coordination position requires one retained ligand occurrence"
 if word.length != 3 then throw "coordination orientation requires exactly three generated axes"
 if !(word.all admittedCell) then throw "orientation cells must be held Fold fibres or structural EmptyOne"
 if word.all emptyCell then throw "a ligand occurrence cannot occupy the central EmptyOne position"
 return ⟨ordinal,ligand,word⟩
structure Adjacency where
 first : HeldLabel
 second : HeldLabel
 trace : HeldLabel
def adjacency (first second trace : HeldLabel) : Except String Adjacency := do
 if !Text.equal first.family "coordination-ligand-occurrence" ||
    !Text.equal second.family "coordination-ligand-occurrence" || sameLabel first second then
  throw "coordination adjacency requires two distinct ligand occurrences"
 if !Text.equal trace.family "coordination-boundary-adjacency" then
  throw "coordination adjacency requires a retained boundary trace"
 return ⟨first,second,trace⟩
structure Geometry where
 central : HeldLabel
 positions : List Position
 adjacencies : List Adjacency
def completeSequence : Nat → List Position → Bool
 | _,[] => true
 | n,p::ps => p.attachmentOrdinal.value==n && completeSequence (n+1) ps
def distinctOrientations (xs : List (List OrientationCell)) : Bool :=
 (xs.foldl (fun acc x => if acc.any (sameOrientation x) then acc else acc++[x]) []).length==xs.length
def construct (central : HeldLabel) (positions : List Position) (edges : List Adjacency) : Except String Geometry := do
 if !Text.equal central.family "coordination-central-occurrence" then
  throw "coordination geometry requires one retained central occurrence"
 if positions.isEmpty then throw "coordination geometry requires positive direct-position support"
 if !completeSequence 1 positions then throw "coordination positions require complete successor order"
 let ligands := positions.map Position.ligandOccurrence
 if !distinct ligands then throw "coordination position occurrences cannot collapse"
 if !distinctOrientations (positions.map Position.orientationWord) then
  throw "distinct ligand occurrences require distinct held orientations"
 if !(edges.all fun e => MulticentreSupport.contains ligands e.first && MulticentreSupport.contains ligands e.second) then
  throw "boundary adjacency cannot name an occurrence outside the geometry"
 if !MulticentreSupport.distinctEdges (edges.map fun e => ⟨e.first,e.second⟩) then
  throw "coordination boundary adjacencies cannot duplicate an edge"
 return ⟨central,positions,edges⟩

abbrev PositionSignature := Nat × HeldLabel × List OrientationCell
abbrev AdjacencySignature := HeldLabel × HeldLabel × HeldLabel
def signature (g : Geometry) : List PositionSignature × List AdjacencySignature :=
 (g.positions.map (fun p => (p.attachmentOrdinal.value,p.ligandOccurrence,p.orientationWord)),
  g.adjacencies.map (fun e => (e.first,e.second,e.trace)))
structure Record where
 central : HeldLabel
 positiveCoordinationCount : PositiveCount
 positions : List Position
 adjacencies : List Adjacency
 generatedSpaceRank : PositiveCount
 boundaryRank : PositiveCount
 exactGeometrySignature : List PositionSignature × List AdjacencySignature
def forced (entity : Entity) (geometry : Geometry) : Except String Record := do
 if !sameLabel entity.centralOccurrence geometry.central then
  throw "coordination geometry cannot change the retained centre"
 if !sameWord (geometry.positions.map Position.ligandOccurrence)
    (entity.orderedAttachments.map CoordinationEntity.Attachment.ligandOccurrence) then
  throw "coordination geometry must retain every direct ligand occurrence once"
 let number ← count geometry.positions.length
 return ⟨geometry.central,number,geometry.positions,geometry.adjacencies,
   ⟨3,by decide⟩,⟨2,by decide⟩,signature geometry⟩
def samePosition (a b : Position) : Bool :=
 a.attachmentOrdinal.value==b.attachmentOrdinal.value && sameLabel a.ligandOccurrence b.ligandOccurrence &&
 sameOrientation a.orientationWord b.orientationWord
def samePositions : List Position → List Position → Bool
 | [],[] => true
 | a::as,b::bs => samePosition a b && samePositions as bs
 | [],_::_ | _::_,[] => false
def sameAdjacency (a b : Adjacency) : Bool :=
 sameLabel a.first b.first && sameLabel a.second b.second && sameLabel a.trace b.trace
def sameAdjacencies : List Adjacency → List Adjacency → Bool
 | [],[] => true
 | a::as,b::bs => sameAdjacency a b && sameAdjacencies as bs
 | [],_::_ | _::_,[] => false
def appendPreserves (entityAfter : Entity) (beforeGeometry : Geometry) (next : Position)
 (newEdges : List Adjacency) : Except String Bool := do
 let width := beforeGeometry.positions.length
 let entityBefore ← CoordinationEntity.construct entityAfter.entityIdentity entityAfter.centralElementIdentity
   entityAfter.centralOccurrence (entityAfter.orderedAttachments.take width)
 let before ← forced entityBefore beforeGeometry
 let extended ← construct beforeGeometry.central (beforeGeometry.positions++[next])
   (beforeGeometry.adjacencies++newEdges)
 let after ← forced entityAfter extended
 return sameLabel after.central before.central &&
  after.positiveCoordinationCount.value==before.positiveCoordinationCount.value+1 &&
  samePositions (after.positions.take width) before.positions &&
  sameAdjacencies (after.adjacencies.take before.adjacencies.length) before.adjacencies &&
  after.generatedSpaceRank.value==before.generatedSpaceRank.value && before.generatedSpaceRank.value==3 &&
  after.boundaryRank.value==before.boundaryRank.value && before.boundaryRank.value==2

def entity (width : Nat) : Except String Entity := do
 let central ← heldLabel "coordination-central-occurrence" "centre-one"
 let rows ← (List.range width).mapM fun i => do
  let n := i+1
  CoordinationEntity.attachment (← count n) central
   (← heldLabel "coordination-ligand-occurrence" (Text.append "ligand-" (toString n)))
   (← heldLabel "coordination-ligand-group" "ligand-group")
   (← heldLabel "positive-coordination-incidence" (Text.append "centre-ligand-" (toString n)))
 CoordinationEntity.construct
  (← heldLabel "coordination-entity" (Text.append "geometry-entity-" (toString width)))
  (← heldLabel "coordination-central-element" "central-element") central rows
def word (first : String) (second : Option String := none) (third : Option String := none) : Except String (List OrientationCell) := do
 let a ← heldLabel "fold-orientation-fibre" first
 let b : OrientationCell ← match second with
  | none => pure (.empty "empty-One")
  | some s => do
   let held ← heldLabel "fold-orientation-fibre" s
   pure (OrientationCell.held held)
 let c : OrientationCell ← match third with
  | none => pure (.empty "empty-One")
  | some s => do
   let held ← heldLabel "fold-orientation-fibre" s
   pure (OrientationCell.held held)
 return [.held a,b,c]
def generatedPosition (n : Nat) (w : List OrientationCell) : Except String Position := do
 position (← count n) (← heldLabel "coordination-ligand-occurrence" (Text.append "ligand-" (toString n))) w
def generatedAdjacency (a b : Nat) (label : String) : Except String Adjacency := do
 adjacency (← heldLabel "coordination-ligand-occurrence" (Text.append "ligand-" (toString a)))
  (← heldLabel "coordination-ligand-occurrence" (Text.append "ligand-" (toString b)))
  (← heldLabel "coordination-boundary-adjacency" label)
def geometryTwo : Except String Geometry := do
 let e ← entity 2
 construct e.centralOccurrence [← generatedPosition 1 (← word "fibre-one"),← generatedPosition 2 (← word "fibre-two")]
  [← generatedAdjacency 1 2 "edge-one-two"]
def recordTwo : Except String Record := do forced (← entity 2) (← geometryTwo)
def countWitness : Bool := match recordTwo with | .error _ => false | .ok r => r.positiveCoordinationCount.value==2
def spaceWitness : Bool := match recordTwo with | .error _ => false | .ok r => r.generatedSpaceRank.value==3
def boundaryWitness : Bool := match recordTwo with | .error _ => false | .ok r => r.boundaryRank.value==2
def signatureWitness : Bool := match recordTwo with | .error _ => false | .ok r => !r.adjacencies.isEmpty
def successorWitness : Bool := match (do
 appendPreserves (← entity 3) (← geometryTwo) (← generatedPosition 3 (← word "fibre-one" (some "fibre-two")))
  [← generatedAdjacency 2 3 "edge-two-three",← generatedAdjacency 3 1 "edge-three-one"]) with
 | .error _ => false
 | .ok result => result
set_option maxRecDepth 10000
set_option maxHeartbeats 20000000
theorem countWitnessPassed : countWitness = true := rfl
theorem spaceWitnessPassed : spaceWitness = true := rfl
theorem boundaryWitnessPassed : boundaryWitness = true := rfl
theorem signatureWitnessPassed : signatureWitness = true := rfl
theorem successorWitnessPassed : successorWitness = true := rfl
end SFT.Chemistry.CoordinationGeometry
