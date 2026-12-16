import SFT.Chemistry.InorganicNetwork
namespace SFT.Chemistry.InorganicNetworkBoundary
open SFT.Host SFT.Physics.CapabilityValues InorganicNetwork
open InorganicColour (distinctLabels)
set_option genInjectivity false in
inductive StepValue where
 | lewis : Lewis → StepValue
 | redox : Redox → StepValue
 | other : Value → StepValue

theorem StepValue.lewis.inj {a0 b0 : Lewis} (h : StepValue.lewis a0 = StepValue.lewis b0) : a0 = b0 := by cases h; exact rfl
theorem StepValue.lewis.inj_iff {a0 b0 : Lewis} : StepValue.lewis a0 = StepValue.lewis b0 ↔ a0 = b0 := by
  refine ⟨StepValue.lewis.inj,?_⟩
  rintro h0
  cases h0
  rfl
theorem StepValue.redox.inj {a0 b0 : Redox} (h : StepValue.redox a0 = StepValue.redox b0) : a0 = b0 := by cases h; exact rfl
theorem StepValue.redox.inj_iff {a0 b0 : Redox} : StepValue.redox a0 = StepValue.redox b0 ↔ a0 = b0 := by
  refine ⟨StepValue.redox.inj,?_⟩
  rintro h0
  cases h0
  rfl
theorem StepValue.other.inj {a0 b0 : Value} (h : StepValue.other a0 = StepValue.other b0) : a0 = b0 := by cases h; exact rfl
theorem StepValue.other.inj_iff {a0 b0 : Value} : StepValue.other a0 = StepValue.other b0 ↔ a0 = b0 := by
  refine ⟨StepValue.other.inj,?_⟩
  rintro h0
  cases h0
  rfl
def acidRow : StepValue → Except String Lewis
 | .lewis s => .ok s
 | .redox _ | .other _ => .error "acid/base transition support is invalid"
def redoxRow : StepValue → Except String Redox
 | .redox s => .ok s
 | .lewis _ | .other _ => .error "redox transition support is invalid"
def mapSupport {α β : Type} (f : α → Except String β) : Support α → Except String (Support β)
 | .emptyOne s => .ok (.emptyOne s)
 | .rows xs => do return .rows (← xs.mapM f)

def networkInput (identity : HeldLabel) (species : List HeldLabel) (acid redox : Support StepValue) (path : List HeldLabel) : Except String Network :=
 if !Text.equal identity.family "inorganic-reaction-network" then .error "reaction network identity is invalid"
 else if species.isEmpty || !distinctLabels species then .error "reaction network requires positive complete species support"
 else if !(species.all (fun x => Text.equal x.family "chemical-species")) then .error "network species identity is invalid"
 else if (values acid).isEmpty && (values redox).isEmpty then .error "a reaction network requires positive transition support"
 else do
  let a ← mapSupport acidRow acid
  let r ← mapSupport redoxRow redox
  network identity species a r path
end SFT.Chemistry.InorganicNetworkBoundary
