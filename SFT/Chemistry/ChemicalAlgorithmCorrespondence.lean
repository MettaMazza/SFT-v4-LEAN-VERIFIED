import SFT.Chemistry.MolecularGraphRuntime
import SFT.Chemistry.MolecularGraphRelabelling
namespace SFT.Chemistry.ChemicalAlgorithmCorrespondence
open MolecularGraphCarrier MolecularGraphEnumeration MolecularGraphRefinement
open SFT.Physics.CapabilityValues
-- The source accepts exactly a positive one-based permutation of the held atoms.
def naturalListEqual : List Nat → List Nat → Bool
 | [],[]=>true
 | a::xs,b::ys=>(a==b)&&naturalListEqual xs ys
 | [],_::_=>false
 | _::_,[]=>false
def permutationAdmitted (graph : Graph) (permutation : List PositiveCount) : Bool :=
 naturalListEqual (sortedRows (fun a b=>a≤b) (permutation.map PositiveCount.value))
  ((List.range graph.atoms.length).map (fun n=>n+1))
def atomAt (graph : Graph) (old : PositiveCount) : Except String Atom :=
 match atIndex graph.atoms (old.value-1) with
 | some atom=>.ok atom
 | none=>.error "tuple index out of range"
def inversePosition (order : List Nat) (old : PositiveCount) : Except String PositiveCount :=
 let n:=newPosition old.value order
 if h:0<n then .ok ⟨n,h⟩ else .error "missing permutation endpoint"
def transformed (graph : Graph) (permutation : List PositiveCount) : Except String Graph := do
 if !permutationAdmitted graph permutation then throw "reversible chemical permutation is incomplete"
 let order:=permutation.map PositiveCount.value
 let atoms ← permutation.mapM (atomAt graph)
 let bonds ← graph.bonds.mapM fun bond=>do
  constructBond (← inversePosition order bond.left) (← inversePosition order bond.right) bond.order bond.orientation
 constructGraph atoms bonds
def pairedCanonical (graph : Graph) : Except String (Code × Code) := do
 let classical ← MolecularGraphRuntime.canonicalGraphCode graph
 let reversibleBranch ← MolecularGraphRuntime.canonicalGraphCode graph
 return (classical,reversibleBranch)
def classicalQuantumCorrespondence (graph : Graph) (permutation : List PositiveCount) : Except String (Code × Code) := do
 pairedCanonical (← transformed graph permutation)
theorem incompletePermutationRejected (graph : Graph) (permutation : List PositiveCount)
 (rejected : permutationAdmitted graph permutation=false) :
 transformed graph permutation=.error "reversible chemical permutation is incomplete" := by
 unfold transformed; rw [rejected]; rfl
theorem pairedCanonicalExact (graph : Graph) (classical reversibleBranch : Code)
 (success : pairedCanonical graph=.ok (classical,reversibleBranch)) : classical=reversibleBranch := by
 unfold pairedCanonical at success
 cases result:MolecularGraphRuntime.canonicalGraphCode graph with
 | error message=>rw [result] at success; cases success
 | ok code=>
  rw [result] at success
  have pair:=Except.ok.inj success
  exact Eq.trans (congrArg Prod.fst pair).symm (congrArg Prod.snd pair)
theorem correspondenceExact (graph : Graph) (permutation : List PositiveCount) (classical reversibleBranch : Code)
 (success : classicalQuantumCorrespondence graph permutation=.ok (classical,reversibleBranch)) : classical=reversibleBranch := by
 unfold classicalQuantumCorrespondence at success
 cases result:transformed graph permutation with
 | error message=>rw [result] at success; cases success
 | ok carried=>rw [result] at success; exact pairedCanonicalExact carried _ _ success
end SFT.Chemistry.ChemicalAlgorithmCorrespondence
