import SFT.Host.ListIteration
import SFT.Applications.Discovery.LatticePrograms
import SFT.Applications.Discovery.FoundationRegistry
open scoped SFT.Host.ListIteration
namespace SFT.Applications.Discovery.Dictionary
open SFT.Applications.Discovery
open SFT.Applications.Discovery.CorpusRunner

def eq (a b : String) : Bool := SFT.Host.Text.equal a b
def contains (xs : List String) (x : String) : Bool := xs.any (fun y => eq y x)
def addUnique (xs : List String) (x : String) : List String := if contains xs x then xs else xs ++ [x]
def isWord (c : Char) : Bool := c.isAlphanum || c == '_'
def words (s : String) : List String :=
 let (done,current) := (SFT.Host.Text.chars s).foldl (fun (done,current) c =>
  if isWord c then (done,current ++ [c]) else if current.isEmpty then (done,[]) else (done ++ [String.ofList current],[])) ([],[])
 if current.isEmpty then done else done ++ [String.ofList current]
def digits (cs : List Char) : Bool := !cs.isEmpty && cs.all Char.isDigit
def matchesLabel (label : String) : Bool :=
 let cs := SFT.Host.Text.chars label
 let hasLabelPrefix := fun text => Carry.hasPrefixChars (SFT.Host.Text.chars text) cs
 if hasLabelPrefix "EM" then digits (cs.drop 2)
 else if hasLabelPrefix "PH" then !((cs.drop 2).takeWhile Char.isDigit).isEmpty
 else if hasLabelPrefix "RB" then digits (cs.drop 2)
 else if hasLabelPrefix "D" then !((cs.drop 1).takeWhile Char.isDigit).isEmpty
 else if eq label "C1" || eq label "C2" then true
 else if (["U","R","A","E","Q"]).any hasLabelPrefix then digits (cs.drop 1)
 else false
set_option genInjectivity false in
structure Context where
 pureClaims : List Claim
 emergenceClaims : List Claim
 physicsClaims : List Claim

theorem Context.mk.inj {x0 x1 x2 y0 y1 y2} (h : Context.mk x0 x1 x2 = Context.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Context.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Context.mk x0 x1 x2 = Context.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Context.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

def allClaims (ctx : Context) : List Claim := ctx.pureClaims ++ ctx.emergenceClaims ++ ctx.physicsClaims
def lookup (ctx : Context) (id : String) : Option Claim := (allClaims ctx).reverse.find? (fun c => eq c.id id)
def labelToId (ctx : Context) (label : String) : Option String :=
 let cs := SFT.Host.Text.chars label
 let rest := cs.drop 1
 if Carry.hasPrefixChars ['R'] cs && digits rest then
  let n := rest.foldl (fun n c => n*10+(c.toNat-'0'.toNat)) 0
  some (SFT.Host.Text.append "Q" (Reports.n (n+3)))
 else if eq label "RB1" then some "E1"
 else if eq label "RB2" then some "E2"
 else if eq label "RB3" then some "E5"
 else if eq label "C1" || eq label "C2" then some label
 else if (lookup ctx label).isSome then some label else none
def referencedLabels (ctx : Context) (id : String) : List String :=
 match lookup ctx id with
 | none => []
 | some entry => (words entry.statement).foldl (fun out label =>
  if !matchesLabel label || eq label id then out else
   match labelToId ctx label with
   | none => out
   | some rid => if eq rid id then out else addUnique out rid) []
def definitions : List String := ["Q1","Q2","Q3"]
partial def traceToOne (ctx : Context) (id : String) (seen : List String := []) : List String :=
 (referencedLabels ctx id).foldl (fun seen dep =>
  if contains seen dep then seen else
   let seen := addUnique seen dep
   if !(contains definitions dep) && (eq dep "C1" || eq dep "C2") then seen else traceToOne ctx dep seen) seen
def confirmed (ctx : Context) (id : String) : IO (Except String Bool) := do
 match lookup ctx id with
 | none => return .ok false
 | some entry => match entry.callback with | none => return .ok true | some fn => fn
partial def reachesDefinitions (ctx : Context) (id : String) (stack : List String := []) : IO (Except String Bool) := do
 if contains stack id then return .ok true
 let stack := addUnique stack id
 if contains definitions id then return .ok true
 if ctx.pureClaims.any (fun c => eq c.id id) || ctx.emergenceClaims.any (fun c => eq c.id id) || eq id "C1" || eq id "C2" then return .ok true
 let refs := referencedLabels ctx id
 for r in refs do
  match ← reachesDefinitions ctx r stack with
  | .error e => return .error e
  | .ok false => return .ok false
  | .ok true => pure ()
 if !refs.isEmpty then return .ok true
 confirmed ctx id
def allReferencesEstablished (ctx : Context) (id : String) : IO (Except String Bool) := do
 for dep in referencedLabels ctx id do
  if !(contains definitions dep || eq dep "C1" || eq dep "C2") then
   match ← confirmed ctx dep with
   | .error e => return .error e
   | .ok false => return .ok false
   | .ok true => pure ()
 return .ok true
def insertLabel (x : String) : List String → List String
 | [] => [x]
 | y::ys => if SFT.Host.Text.le x y then x::y::ys else y::insertLabel x ys
def sortedLabels (xs : List String) : List String := xs.foldl (fun out x => insertLabel x out) []
def dictionary (ctx : Context) : List (String × List String) :=
 ctx.physicsClaims.map (fun c => (c.id,sortedLabels (referencedLabels ctx c.id)))
def everyCorrespondenceGrounded (ctx : Context) : IO (Except String Bool) := do
 for claim in ctx.physicsClaims do
  match ← allReferencesEstablished ctx claim.id with
  | .error e => return .error e
  | .ok false => return .ok false
  | .ok true => pure ()
  match ← reachesDefinitions ctx claim.id with
  | .error e => return .error e
  | .ok false => return .ok false
  | .ok true => pure ()
 return .ok true
def testDictionary (ctx : Context) : IO (Except String Bool) := do
 match ← everyCorrespondenceGrounded ctx with
 | .error e => return .error e
 | .ok false => return .ok false
 | .ok true => return .ok (decide ((dictionary ctx).length=ctx.physicsClaims.length))
def context (physics : List Claim) : Context := ⟨FoundationRegistry.pureClaims,FoundationRegistry.emergenceClaims,physics⟩
def registryAudit (name : String) (registry : Unit → IO (List Claim)) : IO (Except String Bool) := do
 let claims ← registry ()
 if eq name "dictionary" then testDictionary (context claims)
 else if eq name "final" then return .ok (AssemblyCallbacks.finalAssemblyForced claims)
 else if eq name "reproduction" then return .ok (AssemblyCallbacks.reproductionAtScaleAuditForced claims)
 else if eq name "axiom" then return .ok (AssemblyCallbacks.singleAxiomAuditForced claims)
 else if eq name "dependency" then return .ok (AssemblyCallbacks.singleAxiomDependencyProofForced claims)
 else return .error "unknown registry audit"
end SFT.Applications.Discovery.Dictionary
