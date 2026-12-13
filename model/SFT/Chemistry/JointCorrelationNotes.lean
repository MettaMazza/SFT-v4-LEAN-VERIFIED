import SFT.Chemistry.ElectronSpinHtml
namespace SFT.Chemistry.JointCorrelationNotes
open SFT.Host
abbrev Event := ElectronSpinHtml.Event
set_option genInjectivity false in
structure Parser where
 inRow : Bool := false
 noteId : Option String := none
 parts : List String := []
 notes : List (String × String) := []

theorem Parser.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : Parser.mk x0 x1 x2 x3 = Parser.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Parser.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : Parser.mk x0 x1 x2 x3 = Parser.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact Parser.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl


def storeNote (notes : List (String × String)) (key value : String) : List (String × String) :=
 if notes.any (fun row => Text.equal row.1 key) then notes.map (fun row => if Text.equal row.1 key then (key,value) else row)
 else notes++[(key,value)]
def startTag (p : Parser) (tag : String) (attrs : List (String × Option String)) : Parser :=
 let id := (ElectronSpinHtml.lookupAttribute attrs "id").getD ""
 if Text.equal tag "tr" then {p with inRow:=true,noteId:=none,parts:=[]}
 else if p.inRow && Text.equal tag "a" && (Text.chars "Dia").isPrefixOf (Text.chars id) then {p with noteId:=some id}
 else if p.inRow && Text.equal tag "sup" then {p with parts:=p.parts++["^"]}
 else if p.inRow && Text.equal tag "sub" then {p with parts:=p.parts++["_"]}
 else p
def endTag (p : Parser) (tag : String) : Parser :=
 if Text.equal tag "tr" && p.inRow then
  let notes := match p.noteId with
   | none => p.notes
   | some id => storeNote p.notes id (ElectronSpinHtml.normalizeSpace (ElectronSpinHtml.unescape (Text.join p.parts)))
  {p with inRow:=false,notes:=notes}
 else p
def handle (p : Parser) : Event → Parser
 | .startTag tag attrs => startTag p tag attrs
 | .endTag tag => endTag p tag
 | .data value => if p.inRow then {p with parts:=p.parts++[value]} else p
def parseEvents (events : List Event) : Parser := events.foldl handle {}
end SFT.Chemistry.JointCorrelationNotes
