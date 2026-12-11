import Std

namespace SFT.MathematicsTranslation

structure Choice where
  name : String
  admitted : Bool
  reason : String
deriving Repr, BEq

structure Dimension where
  key : String
  question : String
  choices : List Choice
deriving Repr, BEq

structure Witness where
  name : String
  statement : String
  passed : Bool
deriving Repr, BEq

structure LawSpec where
  claimId : String
  title : String
  statement : String
  dependencies : List String
  generationRule : String
  grammarBoundary : String
  dimensions : List Dimension
  exactResult : String
  laws : List String
  inductionBase : String
  inductionStep : String
  boundaryExclusions : List String
  witnesses : List Witness
  why : String
  derivation : String
  check : String
  limitations : String
  correspondenceTerms : List String
deriving Repr, BEq

def binaryDimension (key question rejectedName rejectedReason admittedName admittedReason : String) : Dimension :=
  ⟨key, question, [⟨rejectedName,false,rejectedReason⟩,⟨admittedName,true,admittedReason⟩]⟩

def Dimension.admittedChoice (d : Dimension) : Except String Choice :=
  match d.choices.filter Choice.admitted with
  | [c] => .ok c
  | _ => .error s!"dimension {d.key} must have exactly one admitted choice"

def LawSpec.validate (s : LawSpec) : Except String Unit := do
  unless s.claimId.startsWith "SFT-MATH-" do throw "mathematics claim identity is invalid"
  if s.dependencies.isEmpty || s.dimensions.isEmpty || s.witnesses.isEmpty then
    throw "mathematics law lacks dependencies, dimensions or witnesses"
  let keys := s.dimensions.map Dimension.key
  unless keys.eraseDups.length == keys.length do throw "mathematics law contains duplicate dimensions"
  for d in s.dimensions do
    if d.choices.length < 2 then throw s!"dimension {d.key} has no generated alternative"
    let _ ← d.admittedChoice
  let failed := s.witnesses.filter fun w => !w.passed
  unless failed.isEmpty do
    throw ("mathematics operational witness failed: " ++ String.intercalate ", " (failed.map Witness.name))

abbrev Coordinates := List (String × String)

def product : List Dimension → List Coordinates
  | [] => [[]]
  | d :: ds =>
    let rest := product ds
    d.choices.flatMap fun c => rest.map fun cs => (d.key,c.name) :: cs

def identityOf (cs : Coordinates) := String.intercalate "__" (cs.map Prod.snd)

structure Candidate where
  candidateId : String
  coordinates : Coordinates
  exactForm : String
deriving Repr, BEq

def candidateOf (cs : Coordinates) : Candidate :=
  ⟨identityOf cs, cs, String.intercalate "; " (cs.map fun p => p.1 ++ "=" ++ p.2)⟩

def candidateRecords (s : LawSpec) : Except String (List Candidate) := do
  s.validate
  return (product s.dimensions).map candidateOf

def admittedCoordinates (ds : List Dimension) : Except String Coordinates :=
  ds.mapM fun d => do return (d.key,(← d.admittedChoice).name)

def survivorId (s : LawSpec) : Except String String := do
  return identityOf (← admittedCoordinates s.dimensions)

def decisionReason (s : LawSpec) (r : Candidate) : Except String String := do
  for d in s.dimensions do
    let some (_,selected) := r.coordinates.reverse.find? (fun p => p.1 == d.key)
      | throw ("missing coordinate " ++ d.key)
    if selected != (← d.admittedChoice).name then
      let some c := d.choices.find? (fun c => c.name == selected)
        | throw ("unknown choice " ++ selected)
      return c.reason
  return s.exactResult

-- Exhaustion concerns coordinates. Joined identifiers require their own collision test.
theorem product_cons_mem (d : Dimension) (ds : List Dimension) (xs : Coordinates) :
    xs ∈ product (d :: ds) ↔
      ∃ c ∈ d.choices, ∃ ys ∈ product ds, (d.key,c.name) :: ys = xs := by
  simp only [product, List.mem_flatMap, List.mem_map]

def collisionFree (rs : List Candidate) : Bool :=
  (rs.map Candidate.candidateId).eraseDups.length == rs.length

def artifactPass (rs : List Candidate) (id : String) : Bool :=
  (rs.filter fun r => r.candidateId == id).length == 1 && collisionFree rs

def boundaryPass (s : LawSpec) : Bool :=
  !s.boundaryExclusions.isEmpty && s.witnesses.all Witness.passed

end SFT.MathematicsTranslation
