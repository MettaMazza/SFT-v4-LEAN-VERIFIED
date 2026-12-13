import SFT.Chemistry.Pericyclic
namespace SFT.Chemistry.PericyclicWitnesses
open SFT.Host SFT.Physics.CapabilityValues AdditionCarrier Pericyclic
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def sourceExample : Except String Result := do
 let a ← atom "peri-a"
 let b ← atom "peri-b"
 let c ← atom "peri-c"
 let d ← atom "peri-d"
 let e ← atom "peri-e"
 let f ← atom "peri-f"
 let baseAB ← support "peri-base-ab"
 let baseBC ← support "peri-base-bc"
 let baseCD ← support "peri-base-cd"
 let baseEF ← support "peri-base-ef"
 let layerAB ← support "peri-layer-ab"
 let layerCD ← support "peri-layer-cd"
 let layerEF ← support "peri-layer-ef"
 let source ← state (← heldLabel "addition-state" "peri-source") [a,b,c,d,e,f]
  [← bond a b baseAB,← bond a b layerAB,← bond b c baseBC,
   ← bond c d baseCD,← bond c d layerCD,← bond e f baseEF,← bond e f layerEF] []
 let terminal ← state (← heldLabel "addition-state" "peri-terminal") source.atoms
  [← bond a b baseAB,← bond b c baseBC,← bond b c layerAB,
   ← bond c d baseCD,← bond e f baseEF,← bond a e layerCD,← bond d f layerEF] []
 transform (← heldLabel "registered-reaction" "generated-six-occurrence-cycle") source terminal [a,b,c,d,f,e]
def witnesses : Except String (List Bool) := do
 let result ← sourceExample
 let incompleteRejected := match transform result.reactionIdentity result.source result.terminal
   (result.cycleAtoms.take (result.cycleAtoms.length-1)) with
  | .error _ => true
  | .ok _ => false
 let anchor ← match MolecularGraphEnumeration.atIndex result.source.atoms 1 with
  | some b => pure b
  | none => throw "tuple index out of range"
 let successor ← extendUnchanged result anchor (← atom "peri-successor") (← support "peri-successor")
 return [AdditionTransform.sameLabels result.source.atoms result.terminal.atoms,
  AdditionTransform.sameSupport (supports result.source) (supports result.terminal),
  result.cycleEdges.length == 6,result.participatingSupportCount.value == 3,
  result.faceAssignments.length == 4,result.relativeOrientationClasses.length == 2,
  result.complementPairs.length == 2,← exactReverse result,incompleteRejected,successor]
theorem completeFaceCount : (do let rows ← completeFaceAssignments; pure rows.length) = (.ok 4 : Except String Nat) := rfl
theorem relativeClassCount : (do let rows ← completeFaceAssignments; pure (relativeClasses rows).length) = (.ok 2 : Except String Nat) := rfl
theorem originalTenWitnesses : witnesses = .ok [true,true,true,true,true,true,true,true,true,true] := by rfl
#print axioms completeFaceCount
#print axioms relativeClassCount
#print axioms originalTenWitnesses
end SFT.Chemistry.PericyclicWitnesses
