import SFT.Chemistry.HandoffSource
namespace SFT.Chemistry.HandoffGraph
open SFT.Host.Canonical ValidationVectorV2Source HandoffSource
set_option genInjectivity false in
structure Row where
 id : String
 owner : String
 deps : List String

theorem Row.mk.inj {x0 x1 x2 y0 y1 y2} (h : Row.mk x0 x1 x2 = Row.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Row.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Row.mk x0 x1 x2 = Row.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Row.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


def root := "SFT-ROOT-THERE-IS-NO-NOTHING"
inductive Traced (graph : List Row) : String → Prop where
 | base : Traced graph root
 | edge (r : Row) (d : String) : r ∈ graph → d ∈ r.deps → Traced graph d → Traced graph r.id

inductive Ordered (graph : List Row) : List String → Prop where
 | start : Ordered graph [root]
 | add (r : Row) (d : String) (seen : List String) : Ordered graph seen →
    r ∈ graph → d ∈ r.deps → d ∈ seen → Ordered graph (r.id :: seen)

theorem orderedTraced {g : List Row} {seen : List String} (h : Ordered g seen) :
    ∀ x, x ∈ seen → Traced g x := by
 induction h with
 | start =>
   intro x hx
   cases hx with
   | head => exact .base
   | tail _ h => cases h
 | add r d seen _ hr hd hs ih =>
   intro x hx
   cases hx with
   | head => exact .edge r d hr hd (ih d hs)
   | tail _ h => exact ih x h

def bindRow (row registration : Value) : Except String Row := do
 let cid ← str row "claim_id"
 let owner ← str row "owner"
 let deps ← strings (← field row "dependencies")
 unless cid == (← str registration "claim_id") && owner == (← str registration "branch") &&
     !owner.isEmpty && sameValue (← field row "dependencies") (← field registration "dependencies") do
  throw "registration differs from graph"
 pure ⟨cid,owner,deps⟩

def step (seen : List (String × String) × Nat) (r : Row) :
    Except String (List (String × String) × Nat) := do
 if seen.1.any (fun p => p.1 == r.id) then throw "duplicate owner"
 unless (r.id == root) == r.deps.isEmpty do throw "unexpected root"
 let owners ← r.deps.mapM fun d => do
  match seen.1.find? (fun p => p.1 == d) with
  | none => throw "missing or unordered dependency"
  | some pair => pure pair.2
 pure ((r.id,r.owner)::seen.1,seen.2+(owners.filter (· != r.owner)).length)

def verify (registry : Value) (graph : List Row) : Except String Nat := do
 let (seen,cross) ← graph.foldlM step ([],0)
 unless (← countEq registry "base_claim_count" seen.length) &&
    (← countEq registry "cross_branch_dependency_edge_count" cross) &&
    (seen.any (fun p => p.1 == root)) do throw "graph count mismatch"
 pure cross
end SFT.Chemistry.HandoffGraph
