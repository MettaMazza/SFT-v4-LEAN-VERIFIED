import SFT.Materials.CrystalSystems
namespace SFT.Materials.BravaisClasses
open SFT.Host CrystalSystems

def centeringClasses : List String := ["primitive","base","body","face","rhombohedral"]
def canonical : List (String × List String) :=
 [("triclinic",["primitive"]),("monoclinic",["primitive","base"]),
  ("orthorhombic",["primitive","base","body","face"]),
  ("tetragonal",["primitive","body"]),("trigonal",["rhombohedral"]),
  ("hexagonal",["primitive"]),("cubic",["primitive","body","face"])]

section

private def leanQuoted (s : String) : Std.Format :=
  let digit := fun n : Nat => Char.ofNat (if n < 10 then n + 48 else n + 87)
  let escape := fun c : Char =>
    if c == '\n' then ['\\','n'] else if c == '\t' then ['\\','t']
    else if c == '\\' || c == '"' then ['\\',c]
    else if c.toNat <= 31 || c.toNat == 127 then ['\\','x',digit (c.toNat / 16),digit (c.toNat % 16)]
    else [c]
  .text (String.ofList ('"' :: ((SFT.Host.Text.chars s).flatMap escape ++ ['"'])))

local instance : Repr String := ⟨fun x _ => leanQuoted x⟩

set_option genInjectivity false in
inductive CensusError where
 | keyError (key : String)
 | runtimeError (message : String)
 deriving Repr

theorem CensusError.keyError.inj {key key_1 : String} (h : CensusError.keyError key = CensusError.keyError key_1) :
    key = key_1 := by
  cases h
  exact rfl

theorem CensusError.keyError.inj_iff {key key_1 : String} :
    CensusError.keyError key = CensusError.keyError key_1 ↔ key = key_1 := by
  constructor
  · exact CensusError.keyError.inj
  · rintro h0
    cases h0
    rfl

theorem CensusError.runtimeError.inj {message message_1 : String} (h : CensusError.runtimeError message = CensusError.runtimeError message_1) :
    message = message_1 := by
  cases h
  exact rfl

theorem CensusError.runtimeError.inj_iff {message message_1 : String} :
    CensusError.runtimeError message = CensusError.runtimeError message_1 ↔ message = message_1 := by
  constructor
  · exact CensusError.runtimeError.inj
  · rintro h0
    cases h0
    rfl


set_option genInjectivity false in
structure BravaisClass where
 crystalSystem : String
 centering : String
 deriving Repr
end

theorem BravaisClass.mk.inj {x0 x1 y0 y1} (h : BravaisClass.mk x0 x1 = BravaisClass.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem BravaisClass.mk.inj_iff {x0 x1 y0 y1} : BravaisClass.mk x0 x1 = BravaisClass.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact BravaisClass.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl


def lookupCenterings (system : String) : List (String × List String) → Except CensusError (List String)
 | [] => .error (.keyError system)
 | (name,rows)::rest => if Text.equal name system then .ok rows else lookupCenterings system rest

def centeringPreservesSystem (system centering : String) : Except CensusError Bool := do
 let allowed ← lookupCenterings system canonical
 return allowed.any (fun c => Text.equal c centering)

def forms (systems : List CrystalSystem) : List (String × String) :=
 systems.flatMap (fun system => centeringClasses.map (fun centering => (system.name,centering)))

def collect : List (String × String) → Except CensusError (List BravaisClass)
 | [] => .ok []
 | (system,centering)::rest => do
   let keep ← centeringPreservesSystem system centering
   let tail ← collect rest
   return if keep then ⟨system,centering⟩::tail else tail

def equalRow (a b : BravaisClass) : Bool :=
 Text.equal a.crystalSystem b.crystalSystem && Text.equal a.centering b.centering

def uniqueRows : List BravaisClass → Bool
 | [] => true
 | row::rest => !(rest.any (equalRow row)) && uniqueRows rest

def bravaisCensus : Except CensusError (List BravaisClass) := do
 let systems ← match crystalSystemCensus with
   | .ok rows => .ok rows
   | .error message => .error (.runtimeError message)
 let survivors ← collect (forms systems)
 if survivors.length == 14 && uniqueRows survivors then .ok survivors
 else .error (.runtimeError "Bravais system/centering quotient did not close to fourteen classes")

def expected : List BravaisClass :=
 [⟨"cubic","primitive"⟩,⟨"cubic","body"⟩,⟨"cubic","face"⟩,
  ⟨"trigonal","rhombohedral"⟩,⟨"tetragonal","primitive"⟩,⟨"tetragonal","body"⟩,
  ⟨"hexagonal","primitive"⟩,⟨"orthorhombic","primitive"⟩,⟨"orthorhombic","base"⟩,
  ⟨"orthorhombic","body"⟩,⟨"orthorhombic","face"⟩,
  ⟨"monoclinic","primitive"⟩,⟨"monoclinic","base"⟩,⟨"triclinic","primitive"⟩]

theorem allThirtyFiveForms : (forms retained).length = 35 := rfl
theorem sourceOrderExact : collect (forms retained) = .ok expected := rfl
theorem fourteenDistinct : expected.length = 14 ∧ uniqueRows expected = true := ⟨rfl,rfl⟩
theorem originalGuardPassed : bravaisCensus = .ok expected := rfl
end SFT.Materials.BravaisClasses
