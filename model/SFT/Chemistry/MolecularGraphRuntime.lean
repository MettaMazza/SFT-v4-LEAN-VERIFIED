import SFT.Chemistry.MolecularGraphCanonical
namespace SFT.Chemistry.MolecularGraphRuntime
open MolecularGraphCarrier MolecularGraphEnumeration MolecularGraphCanonical
-- Executable transcription of the source's unbounded while loop.
-- Kernel-visible finite traces and their preservation laws are in
-- MolecularGraphCanonical; this partial definition is an executable, not a
-- replacement for those proofs or a theorem of termination.
partial def refinementLoop (graph : Graph) (state : State) : List (List Nat) :=
 match state with
 | .finished partition => partition
 | .initial | .refining _ => refinementLoop graph (step graph state)
def refinedCells (graph : Graph) : List (List Nat) := refinementLoop graph .initial
def canonicalGraphCode (graph : Graph)
 (limit : SFT.Physics.CapabilityValues.PositiveCount := defaultEnumerationLimit) : Except String Code :=
 enumerateCode graph (refinedCells graph) limit
def graphIsomorphic (left right : Graph) : Except String Bool := do
 let a ← canonicalGraphCode left
 let b ← canonicalGraphCode right
 pure (codeLE a b && codeLE b a)
end SFT.Chemistry.MolecularGraphRuntime
