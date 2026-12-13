import SFT.Chemistry.StateSymmetrySource
namespace SFT.Chemistry.StateTransitionSurface
abbrev Event := ElectronSpinHtml.Event
set_option genInjectivity false in
structure Parser where
 depth : Nat := 0
 inRow : Bool := false
 inCell : Bool := false
 parts : List String := []
 row : List String := []
 rows : List (List String) := []

theorem Parser.mk.inj {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} (h : Parser.mk x0 x1 x2 x3 x4 x5 = Parser.mk y0 y1 y2 y3 y4 y5) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Parser.mk.inj_iff {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} : Parser.mk x0 x1 x2 x3 x4 x5 = Parser.mk y0 y1 y2 y3 y4 y5 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  constructor
  · exact Parser.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    rfl

-- Both original parsers use the same depth/row/cell transition operations.
-- Reuse the verified implementation and retain this source's field names.
def parseEvents (events : List Event) : Parser :=
 let p := StateSymmetrySource.parseEvents events
 ⟨p.tableDepth,p.inRow,p.inCell,p.cellParts,p.currentRow,p.rows⟩
end SFT.Chemistry.StateTransitionSurface
