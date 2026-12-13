import SFT.Chemistry.Retrosynthesis
namespace SFT.Chemistry.Retrosynthesis
theorem exhaustiveResultPreserved (xs : List SFT.Physics.CapabilityValues.HeldLabel)
 (trees : List SynthesisTree) (h : exhaustiveReconstruction xs = .ok trees) :
 (trees.isEmpty || trees.any (fun t => !ProtectingGroup.sameCarrier (forwardReconstruction t) xs)) = false := by
 unfold exhaustiveReconstruction at h
 cases hg : generateAllTrees xs with
 | error e =>
  rw [hg] at h
  change Except.error e = Except.ok trees at h
  cases h
 | ok ts =>
  rw [hg] at h
  change (if (ts.isEmpty || ts.any (fun t => !ProtectingGroup.sameCarrier (forwardReconstruction t) xs)) = true then Except.error "not every decomposition forward-reconstructs the target" else Except.ok ts) = Except.ok trees at h
  cases hb : (ts.isEmpty || ts.any (fun t => !ProtectingGroup.sameCarrier (forwardReconstruction t) xs)) with
  | false =>
   rw [hb] at h
   change Except.ok ts = Except.ok trees at h
   cases h
   exact hb
  | true =>
   rw [hb] at h
   change Except.error "not every decomposition forward-reconstructs the target" = Except.ok trees at h
   cases h
#print axioms exhaustiveResultPreserved
end SFT.Chemistry.Retrosynthesis
