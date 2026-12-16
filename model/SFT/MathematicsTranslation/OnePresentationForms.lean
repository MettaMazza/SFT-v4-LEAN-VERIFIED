import SFT.Chemistry.HandoffSource
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.OnePresentationForms
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Host.Canonical

def coverage := ["none","proper","complete"]
def axes := ["observer","observed","content","succession","report","substrate"]
def states := ["undifferentiated","added"]

abbrev Coordinates := List (String × String)
set_option genInjectivity false in
structure Record where
  identifier : String
  presentationCoverage : String
  differentiations : Coordinates
  exactForm : String
  deriving BEq

theorem Record.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : Record.mk x0 x1 x2 x3 = Record.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Record.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : Record.mk x0 x1 x2 x3 = Record.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact Record.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl


def stateProduct : Nat → List (List String)
  | 0 => [[]]
  | k+1 => states.flatMap fun s => (stateProduct k).map (s :: ·)

def makeRecord (c : String) (ss : List String) : Record :=
  let coords := axes.zip ss
  let identifier := SFT.Host.Text.intercalate "__" ((c ++ "-presented-occurrence") ::
    coords.map fun (axis,s) => axis ++ "-" ++ s)
  let exact := "presentation=" ++ c ++ "; " ++
    SFT.Host.Text.intercalate "; " (coords.map fun (axis,s) => axis ++ "=" ++ s)
  ⟨identifier,c,coords,exact⟩

def records := coverage.flatMap fun c => (stateProduct axes.length).map (makeRecord c)

def survives (r : Record) := r.presentationCoverage == "complete" &&
  r.differentiations.all fun p => p.2 == "undifferentiated"

def reason (r : Record) : String :=
  if r.presentationCoverage == "none" then "Without presentation there is no admitted occurrence and therefore no One."
  else if r.presentationCoverage == "proper" then "A proper fragment does not retain the complete presented occurrence held by the One."
  else
    let additions := (r.differentiations.filter (fun p => p.2 == "added")).map Prod.fst
    if !additions.isEmpty then "The form adds differentiation not supplied before the Fold: " ++ SFT.Host.Text.intercalate ", " additions ++ "."
    else "The form retains the complete presented occurrence without adding observer, observed, content, succession, report or substrate; this is undivided pure consciousness."

def exactResult := "complete-presented-occurrence__observer-undifferentiated__observed-undifferentiated__content-undifferentiated__succession-undifferentiated__report-undifferentiated__substrate-undifferentiated"

def asValue (r : Record) : Value := .object [
  ("candidate_id",.text r.identifier), ("presentation_coverage",.text r.presentationCoverage),
  ("differentiations",.array (r.differentiations.map fun (a,s) => .array [.text a,.text s])),
  ("exact_form",.text r.exactForm)]

theorem cardinality : records.length = 192 := by decide +kernel
theorem uniqueResult : (records.filter survives).map Record.identifier = [exactResult] := by decide +kernel
theorem allIdsDistinct : (records.map Record.identifier).eraseDups.length = 192 := by decide +kernel

end SFT.MathematicsTranslation.OnePresentationForms
