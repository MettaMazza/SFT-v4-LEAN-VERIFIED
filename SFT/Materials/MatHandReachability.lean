import SFT.Chemistry.HandoffGraph
import SFT.Materials.MatHandSource

namespace SFT.Materials.MatHandReachability
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource

-- The archived registry is in claim order. Preserve it and derive a separate dependency order.
def orderRows (pending done : List HandoffGraph.Row) : Nat → Except String (List HandoffGraph.Row)
 | 0 => if pending.isEmpty then .ok done else .error "unresolved ownership graph"
 | n+1 =>
   if pending.isEmpty then .ok done else
   let known := done.map HandoffGraph.Row.id
   let groups := pending.partition fun row => row.deps.all known.contains
   if groups.1.isEmpty then .error "cycle or missing dependency in ownership graph"
   else orderRows groups.2 (done ++ groups.1) n

def reconstruct (decode : ByteArray → Except String Value) (files : List File) : Except String Value := do
 let registry ← decode (← fileBytes files "census/materials_hand_001_006_dependency_registry_v1.json")
 let raw ← rows registry "complete_owner_dependency_graph"
 let graph ← raw.mapM fun row => do
   MatHandSource.verifyFile files row "registration" "ownership registration bytes changed"
   let registration ← decode (← fileBytes files (← str row "registration_path"))
   HandoffGraph.bindRow row registration
 let ordered ← orderRows graph [] graph.length
 let cross ← HandoffGraph.verify registry ordered
 let edges := (ordered.map fun row => row.deps.length).sum
 unless (← countEq registry "dependency_edge_count" edges) &&
    (← countEq registry "unique_owner_count" ordered.length) &&
    (← countEq registry "root_reachable_claim_count" ordered.length) do
   throw "ownership totals differ from the bound graph"
 return .object [("root",.text HandoffGraph.root),
   ("ordered_claims",.array (ordered.map fun row => .text row.id)),
   ("root_reachable_claim_count",.integer (.ofNat ordered.length)),
   ("dependency_edge_count",.integer (.ofNat edges)),
   ("cross_branch_dependency_edge_count",.integer (.ofNat cross))]

def report (decode : ByteArray → Except String Value) (files : List File) : Value :=
 match reconstruct decode files with
 | .ok evidence => .object [("passed",.boolean true),("evidence",evidence)]
 | .error reason => .object [("passed",.boolean false),("reason",.text reason)]
end SFT.Materials.MatHandReachability
