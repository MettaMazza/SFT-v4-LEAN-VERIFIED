import SFT.Chemistry.ElectronSpinHtml
namespace SFT.Chemistry.MulticentreSurface
open SFT.Host
abbrev Event := ElectronSpinHtml.Event
set_option genInjectivity false in
structure Parser where
 inCell : Bool := false
 inRow : Bool := false
 cell : List String := []
 row : List String := []
 rows : List (List String) := []
 allParts : List String := []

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

def normalize (parts : List String) : String := ElectronSpinHtml.normalizeSpace (ElectronSpinHtml.unescape (Text.join parts))
def startTag (p : Parser) (tag : String) : Parser :=
 if Text.equal tag "tr" then {p with inRow:=true,row:=[]}
 else if p.inRow && (Text.equal tag "td" || Text.equal tag "th") then {p with inCell:=true,cell:=[]}
 else if Text.equal tag "sub" then
  {p with allParts:=p.allParts++["_"],cell:=if p.inCell then p.cell++["_"] else p.cell}
 else p
def endTag (p : Parser) (tag : String) : Parser :=
 if p.inCell && (Text.equal tag "td" || Text.equal tag "th") then {p with row:=p.row++[normalize p.cell],inCell:=false}
 else if p.inRow && Text.equal tag "tr" then {p with rows:=if p.row.isEmpty then p.rows else p.rows++[p.row],inRow:=false}
 else p
def handle (p : Parser) : Event → Parser
 | .startTag tag _ => startTag p tag
 | .endTag tag => endTag p tag
 | .data value => {p with allParts:=p.allParts++[value],cell:=if p.inCell then p.cell++[value] else p.cell}
def parseEvents (events : List Event) : Parser := events.foldl handle {}
def text (p : Parser) : String := normalize p.allParts
end SFT.Chemistry.MulticentreSurface
