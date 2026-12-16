import SFT.Chemistry.GBlockWitnesses
namespace SFT.Chemistry.Smithium
open GBlockOperations SFT.Physics
set_option maxRecDepth 20000
set_option maxHeartbeats 100000000

section
set_option backward.match.sparseCases false
private def separated : List Std.Format → Std.Format
  | [] => .nil
  | a::as => as.foldl (fun x y => x ++ Std.Format.text "," ++ Std.Format.line ++ y) a

private def atomList {α : Type} [Repr α] : List α → Std.Format
  | [] => "[]"
  | xs => Std.Format.bracketFill "[" (separated (xs.map repr)) "]"

local instance : Repr (List Nat) := ⟨fun xs _ => atomList xs⟩
private def triple (v : Nat × Nat × Nat) : Std.Format :=
  Std.Format.bracket "(" (separated [repr v.1, repr v.2.1, repr v.2.2]) ")"

local instance : Repr (List (Nat × Nat × Nat)) where
  reprPrec xs _ := match xs with
    | [] => "[]"
    | _ => Std.Format.bracket "[" (separated (xs.map triple)) "]"

set_option genInjectivity false in
structure Record where
 proton : Nat
 neutron : Nat
 mass : Nat
 configuration : List (Nat × Nat × Nat)
 valence : Nat
 predictedPositiveOxidationCounts : List Nat
 deriving Repr
end

theorem Record.mk.inj {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} (h : Record.mk x0 x1 x2 x3 x4 x5 = Record.mk y0 y1 y2 y3 y4 y5) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Record.mk.inj_iff {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} : Record.mk x0 x1 x2 x3 x4 x5 = Record.mk y0 y1 y2 y3 y4 y5 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  constructor
  · exact Record.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    rfl


def atIndex : List Nat → Nat → Except String Nat
 | [], _ => .error "IndexError: tuple index out of range"
 | x::_, 0 => .ok x
 | _::xs, n+1 => atIndex xs n

-- Exact six-field assembly in gblock_predictions.py::smithium_record.
def smithiumRecord : Except String Record := do
 let closures ← NuclearClosure.closurePrefix (.integer 8)
 let proton ← atIndex closures 6
 let neutron ← atIndex closures 7
 let s ← subshellOccupation (.integer (.ofNat proton)) (.integer 8) (.integer 1)
 let g ← subshellOccupation (.integer (.ofNat proton)) (.integer 5) (.integer 5)
 if !(s.length == 1) || !(g.length == 1) then .error "ValueError: Smithium electronic support did not close"
 else
  let valence := s.headD 0 + g.headD 0
  .ok ⟨proton,neutron,proton+neutron,[(8,1,s.headD 0),(5,5,g.headD 0)],valence,
   (List.range (valence-1)).map (fun n => n+2)⟩

theorem nuclearProton : (do let xs ← NuclearClosure.closurePrefix (.integer 8); atIndex xs 6) = .ok 126 := rfl

theorem nuclearNeutron : (do let xs ← NuclearClosure.closurePrefix (.integer 8); atIndex xs 7) = .ok 184 := rfl

theorem retainedEightSPair : subshellOccupation (.integer 126) (.integer 8) (.integer 1) = .ok [2] := rfl

theorem fiveGSix : subshellOccupation (.integer 126) (.integer 5) (.integer 5) = .ok [6] := rfl

theorem exactRecord : smithiumRecord = .ok ⟨126,184,310,[(8,1,2),(5,5,6)],8,[2,3,4,5,6,7,8]⟩ := rfl
end SFT.Chemistry.Smithium
