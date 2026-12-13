import SFT.Host.ListIteration
import SFT.Applications.Discovery.PhysicsRegistry
open scoped SFT.Host.ListIteration
namespace SFT.Applications.Discovery.MaxDashboard
open SFT.Applications.Discovery CorpusRunner Reports Display
open SFT.Host.Text

def begins (s head : String) : Bool := Carry.hasPrefixChars (chars head) (chars s)
def charAt (s : String) (i : Nat) : Char := ((chars s).drop i).headD ' '
def digitAt (s : String) (i : Nat) : Bool := (charAt s i).isDigit
def rangeAt (s : String) (i : Nat) (lo hi : Nat) : Bool :=
 let c := (charAt s i).toNat
 decide (lo ≤ c ∧ c ≤ hi)
def domain (tag : String) : String :=
 if begins tag "PH" then "Thermodynamics"
 else if begins tag "D9" then "Gravity"
 else if begins tag "EM" then "Electromagnetism"
 else if SFT.Host.Text.equal tag "D4" || SFT.Host.Text.equal tag "D5" then "Spacetime"
 else if begins tag "D6" || begins tag "D7" || begins tag "D8" then "Particles"
 else if begins tag "D10" then "Strong Force"
 else if begins tag "D11" then "Weak Force"
 else if (begins tag "U" && rangeAt tag 1 49 55) || begins tag "T1" || begins tag "T2" then "Unification"
 else if begins tag "B" && ((decide ((chars tag).length=2) && rangeAt tag 1 49 57) || ((begins tag "B1" || begins tag "B2") && digitAt tag 2)) then "Precision EW"
 else if (begins tag "N" && rangeAt tag 1 49 57) || begins tag "VIII" then "Cosmology"
 else if begins tag "M" && digitAt tag 1 then "Mass Sector"
 else if begins tag "B-" && digitAt tag 2 && decide (charAt tag 3='N') then "Sector Structure"
 else if begins tag "C" && rangeAt tag 1 49 57 && decide (charAt tag 2='s') then "Self-Observation"
 else if begins tag "G" && digitAt tag 1 then "Forward Pred."
 else if begins tag "C10s" then "Consciousness"
 else if begins tag "II" then "Condensed Matter"
 else if begins tag "III" || begins tag "IV" then "Atomic/Molecular"
 else if begins tag "V" && decide ((chars tag).length=2) && rangeAt tag 1 49 56 then "Nuclear"
 else if begins tag "XVIII" then "Anomalies"
 else if begins tag "XII" then "Open Questions"
 else if (["XV","XVII","XIX","A-","C-"]).any (begins tag) then "Meta/Closure"
 else "Other"

def trimChars (cs : List Char) : List Char := (cs.dropWhile Char.isWhitespace).reverse.dropWhile Char.isWhitespace |>.reverse
def stopCondition (cs : List Char) : Bool :=
 if Carry.hasPrefixChars ['.','"','"'] cs then true
 else if Carry.hasPrefixChars ['.'] cs then
  let tail := cs.drop 1
  if !(tail.headD 'x').isWhitespace then false else
   let rest := tail.dropWhile Char.isWhitespace
   Carry.hasPrefixChars (chars "External") rest || Carry.hasPrefixChars (chars "Verified") rest
 else false
def beforeStop : List Char → List Char
 | [] => []
 | c::cs => if stopCondition (c::cs) then [] else c::beforeStop cs
-- The source regex permits arbitrary non-colon text after its label.
def conditionTail : List Char → Option (List Char)
 | [] => none
 | c::cs =>
  let rest := c::cs
  if Carry.hasPrefixChars (chars "Falsification condition") rest || Carry.hasPrefixChars (chars "falsification condition") rest then
   let afterLabel := rest.drop 23
   let colon := afterLabel.dropWhile (fun x => !(x == ':'))
   if colon.isEmpty then none else some ((colon.drop 1).dropWhile Char.isWhitespace)
  else conditionTail cs
def collapseWhitespace (cs : List Char) : List Char :=
 let (_,out) := cs.foldl (fun (space,out) c =>
  if c.isWhitespace then if space then (true,out) else (true,out++[' '])
  else (false,out++[c])) (false,[])
 out
def falsification (statement : String) : String :=
 match conditionTail (chars statement) with
 | none => ""
 | some tail =>
  let clean := collapseWhitespace (trimChars (beforeStop tail))
  String.ofList (if clean.length>200 then clean.take 200++['.','.','.'] else clean)

set_option genInjectivity false in
structure Result where
 claim : Claim
 status : String

theorem Result.mk.inj {x0 x1 y0 y1} (h : Result.mk x0 x1 = Result.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem Result.mk.inj_iff {x0 x1 y0 y1} : Result.mk x0 x1 = Result.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact Result.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl


def runClaim (c : Claim) : IO Result := do
 let status ← try
  match c.callback with
  | none => pure "ERROR: 'NoneType' object is not callable"
  | some run => match ← run with
    | .ok ok => pure (if ok then "PASS" else "FAIL")
    | .error e => pure (append "ERROR: " e)
  catch e => pure (append "ERROR: " (CorpusRunner.ErrorText.render e))
 return ⟨c,status⟩
def runEstablished (claims : List Claim) : IO (List Result) := do
 let mut result := []
 for c in claims do
  if SFT.Host.Text.equal c.kind "E" then result := result++[← runClaim c]
 return result
def groupResult (row : Result) : List (String × List Result) → List (String × List Result)
 | [] => [(domain row.claim.id,[row])]
 | (name,rows)::rest => if SFT.Host.Text.equal name (domain row.claim.id) then (name,rows++[row])::rest else (name,rows)::groupResult row rest
def grouped (rows : List Result) : List (String × List Result) := rows.foldl (fun out row => groupResult row out) []
def countStatus (rows : List Result) (status : String) : Nat := (rows.filter (fun r => SFT.Host.Text.equal r.status status)).length
def predictionsMarkdown (rows : List Result) : String :=
 let passed := countStatus rows "PASS"
 let failed := countStatus rows "FAIL"
 let errored := rows.length-passed-failed
 let headings := [join ["# Prediction Dashboard — ",n rows.length," Established Results\n"],"| Domain | Count | Pass | Fail |","|--------|-------|------|------|"]
 let domains := (grouped rows).map fun (name,items) =>
  let p := countStatus items "PASS"
  join ["| ",name," | ",n items.length," | ",n p," | ",n (items.length-p)," |"]
 let summary := [join ["\n**Total: ",n passed," PASS / ",n failed," FAIL / ",n errored," ERROR**\n"],"\n## Detailed Results\n","| # | Claim | Status |","|---|-------|--------|"]
 let details := rows.zipIdx.map fun (row,i) => join ["| ",n (i+1)," | ",row.claim.id," | ",row.status," |"]
 intercalate "\n" (headings++domains++summary++details)
def falsificationMarkdown (rows : List Result) : String :=
 let count := (rows.filter (fun r => !(falsification r.claim.statement).isEmpty)).length
 let heading := ["# Falsification Register — Smithian Fold Theory\n","Every established result with its falsification condition extracted from the claim text.\n","| # | Claim | Falsification Condition | Status |","|---|-------|------------------------|--------|"]
 let body := rows.zipIdx.map fun (r,i) =>
  let f := falsification r.claim.statement
  let status := if begins r.status "ERROR" then "ERROR" else r.status
  join ["| ",n (i+1)," | ",r.claim.id," | ",if f.isEmpty then "(structural — see claim text)" else f," | ",status," |"]
 intercalate "\n" (heading++body++[join ["\n---\n**Total: ",n rows.length," results, ",n count," with explicit falsification conditions**"]])
end SFT.Applications.Discovery.MaxDashboard
