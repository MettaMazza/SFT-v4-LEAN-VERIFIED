# GRAPH-003 audit addendum to the frozen 1,750 edition

**Disposition.** I withdraw my adverse classification of entry 1,733. The four-out, one-in calculation is correct. I introduced gross boundary traversals as an additional test and attached its result to a source observation that measures maximum integral flow and minimum cut capacity.

The pinned V3 registration uses the words “exactly once.” Its primary computation enforces flow balance at both intermediate vertices, maximizes the source outflow, enumerates the capacities of all four cuts and takes the minimum. The independent validator enumerates the same feasible values and checks that both extrema equal three. Neither program compares an individual path’s gross traversal count with one. The GRAPH-003 observation is identical in graph vector versions 1 and 2. The graph-family predecessor correction concerns GRAPH-014. The entry lineage has inherited V1/V2 links and supplies no direct earlier definition choosing a counting convention.

| Source side | Cut capacity | Outward flow | Inward flow | Net flow |
|---|---:|---:|---:|---:|
| {s} | 3 | 3 | 0 | 3 |
| {s,a} | 3 | 3 | 0 | 3 |
| {s,b} | 4 | 4 | 1 | 3 |
| {s,a,b} | 3 | 3 | 0 | 3 |

The maximizing arc assignment decomposes into the unit paths s→a→t, s→b→t and s→a→b→t. On the third path the side sequence for {s,b} is inside, outside, inside, outside. That unit traverses the boundary three times and contributes one net crossing. The other two units each cross outward once. For any finite path, the excess of outward over inward changes equals the indicator of the initial side minus the indicator of the final side. Thus every source-to-sink unit contributes one net crossing for every separating cut. Literal single traversal fails for the named path and nonminimum cut. The qualification applies only if that literal interpretation is asserted. The registered numerical observation passes under its original criterion.

## Evidence

- [Registration](../milestone1500/pinned/claims/SFT-MATH-GRAPH-CONNECTIVITY-CUT-FLOW-003/registration.json), [primary flow_cut](../milestone1500/pinned/sft/mathematics/graph_001_014_laws_v1.py), [independent maxflowcut](../milestone1500/pinned/generated/mathematics/graph_001_014_validator_v1.py) and [recorded observation](../milestone1500/pinned/claims/SFT-MATH-GRAPH-CONNECTIVITY-CUT-FLOW-003/empirical_validation.json).
- [Dependency lineage](review/1733-lineage.json) and [graph successor comparison](review/graph-predecessor.json).
- [fourCuts and uniqueMaximumFlow](../SFT/MathematicsTranslation/Graph003Execution.lean) and [directedTraffic](../SFT/MathematicsTranslation/GraphWitnessSupport.lean).
- [New balance, unitNetCrossing and middlePath proofs](../SFT/MathematicsTranslation/GraphCutAccountingAudit.lean) and [Lean receipt](../milestone1500/checks/GraphCutAccountingAudit.json).

The original 1,750 manuscript and ZIP predate this correction. The corrected edition incorporates it directly and includes this audit and its Lean receipt.
