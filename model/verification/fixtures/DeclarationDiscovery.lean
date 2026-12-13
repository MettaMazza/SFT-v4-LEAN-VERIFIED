namespace Outer
abbrev shorthand : Nat := 7
namespace Nested
class Label where
 value : Nat
instance : Label := ⟨7⟩
opaque sealed : Nat := 7
private def hidden : Nat := 9
axiom deliberatelyUntrusted : False
def usesUntrusted : False := deliberatelyUntrusted
end Nested
end Outer
