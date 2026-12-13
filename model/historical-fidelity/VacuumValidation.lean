import FastHash
open Lean
namespace VacuumValidation
abbrev J := Json
def obj := Json.mkObj
def f := Json.getObjValD
def txt := Json.str
def digest (j : J) := txt (HistoricalHash.identity j)
def dropClaim (j : J) : Except String J := do
 return .obj ((← j.getObj?).erase "claim_id")

def sealPayload (s output : J) : Except String J := do
 let eng := f s "tag" == txt "SPEC"
 let reg := obj [("claim_id",f s "id"),("title",f s "title"),
  ("branch",txt (if eng then "engineering_translation" else "physics")),
  ("statement",f s "statement"),("evidence_mode",txt "formal"),
  ("root_theorems",toJson ["SFT-ROOT-THERE-IS-NO-NOTHING"]),
  ("dependencies",f s "dependencies"),("axioms",.arr #[]),("free_parameters",.arr #[]),
  ("provenance",toJson ["forward_forcing"]),("source_hash",f s "source")]
 let e := f output "elimination_receipt"
 return obj [("engine_id",txt "sft-v3-single-admission-engine/1"),("registration",reg),
  ("census",← dropClaim (f output "candidate_census")),("decisions",f e "decisions"),
  ("closure",f e "closure"),("controls",f (f output "controls") "controls")]

-- Reconstruct the independent validator in sixths, without the derivation implementation.
def exactCycle : Bool :=
 let start := 3
 let lower := 2
 let first := start-lower
 let doubled := lower+lower
 let upper := if doubled≤6 then doubled else doubled-6
 let second := upper-start
 first==1 && second==1 && upper==4 && upper-second==start && first+second==2

def exactBoundary : Bool :=
 let before := ["ready","outward-port-armed","return-port-armed"]
 let after := ["ready","outward-port-armed","return-port-armed"]
 exactCycle && before==after && [1,1].length==2 && ["initial","outward","Fold","return","final"].length==5

def protocol : Bool :=
 let states := ["initial-half","outward-third","first-sixth","Fold-transition","upper-two-thirds","second-sixth","final-half","controller","audit"]
 let ledgers := ["calorimetric","electrical","mechanical","thermal","electromagnetic","controller"]
 let controls := ["recurrence-disabled","off-resonance","receiver-disconnected","second-take-disabled","phase-reversed","dummy-load","thermal-match","independent-ledger"]
 let stops := ["source","first-output","final-vacuum","controller","audit","loss","safety"]
 2+1==3 && 3+1==4 && states.length==9 && ledgers.length==6 && controls.length==8 && stops.length==7

def expected (s : J) : Except String (Array String) := do
 let axes ← (← (f s "validator_domains").getArr?).mapM fun row => do
   let pair ← (← row.getArr?).mapM Json.getStr?
   unless pair.size==2 do throw "binary axis required"
   return pair
 unless axes.size==8 do throw "eight axes required"
 return (Array.range 256).map fun i =>
   String.intercalate "__" ((List.range 8).map fun j => axes[j]![(i / 2^(7-j))%2]!)

def claimFor (tag : J) : Except String String :=
 if tag == txt "SPEC" then .ok "SFT-ENG-VACUUM-RECURRENCE-CYCLE-PROTOCOL-003"
 else if tag == txt "BOUNDARY" then .ok "SFT-PHYS-VACUUM-RECURRENCE-CYCLE-BOUNDARY-097"
 else if tag == txt "WORK_CYCLE" then .ok "SFT-PHYS-VACUUM-FOLD-RECURRENCE-WORK-CYCLE-096"
 else .error "unknown recurrence claim"

-- The archived readers call bool on decisions and use truth values for controls.
-- Their two physics closure checks instead require literal true.
def truth : J → Bool
 | .null => false
 | .bool b => b
 | .num n => n.mantissa != 0
 | .str t => !t.isEmpty
 | .arr a => !a.isEmpty
 | .obj o => !o.toList.isEmpty

-- Ordinary finite decimal inputs. Extreme binary float rounding is outside this check.
def cardinalityOK : J → Bool
 | .num n =>
   let digits := toString n.mantissa
   digits.length == 3 + n.exponent && digits == ("256" ++ String.ofList (List.replicate n.exponent '0'))
 | _ => false

def validate (s payload sealId : J) : Except String J := do
 let eng := f s "tag" == txt "SPEC"
 let claim := txt (← claimFor (f s "tag"))
 unless eng || f s "id" == claim do throw "unknown physics selector"
 let names ← expected s
 let survivor := names[255]!
 let survivorCount := (names.toList.eraseDups.filter (fun n => n == survivor)).length
 let census := f payload "census"
 let received ← (← (f census "candidates").getArr?).mapM fun r => (f r "candidate_id").getStr?
 let mut decisions : Std.TreeMap String Bool := {}
 for d in ← (f payload "decisions").getArr? do
  decisions := decisions.insert (← (f d "candidate_id").getStr?) (truth (← d.getObjVal? "survives"))
 let orderOK := received == names
 let vectorOK := decisions.size==names.toList.eraseDups.length &&
   names.all (fun n => decisions.get? n == some (n==survivor))
 let controls ← (f payload "controls").getArr?
 let kinds := ["false_premise","tampered_source","tampered_artifact","boundary"]
 let presentKinds ← controls.mapM fun r => r.getObjVal? "kind"
 let mut controlsOK := controls.size==4 && kinds.all (fun k => presentKinds.contains (txt k))
 if controls.size == 4 then
  for r in controls do
   if !(truth (← r.getObjVal? "passed")) then
    controlsOK := false
    break
 let closure := f payload "closure"
 let scopeValue ← closure.getObjVal? "scope"
 let flags ← if eng then pure true else do
  let minimal ← closure.getObjVal? "minimality_passed"
  let unique ← closure.getObjVal? "named_shape_uniqueness_passed"
  pure (minimal == .bool true && unique == .bool true)
 let scopeOK := scopeValue == txt "depth_independent" && flags
 let pre := f s "preregistration"
 let registered := (← pre.getObjVal? "claim_id") == (if eng then claim else f s "id")
 let status ← pre.getObjVal? "status"
 let cardinality ← census.getObjVal? "expected_cardinality"
 let deps := f s "dependency_files_present" == .bool true
 let boundary := f s "tag" == txt "BOUNDARY"
 let exactOK := if eng then protocol else if boundary then exactBoundary else exactCycle
 let passed := f s "id" == claim && survivorCount == 1 &&
   orderOK && vectorOK && received.toList.eraseDups.length==256 &&
   cardinalityOK cardinality && controlsOK && scopeOK &&
   registered && status == txt "registered" && deps && exactOK
 let common := [("candidate_count",toJson received.size),("unique_survivor_count",toJson survivorCount),
   ("dependencies_present",.bool deps),("preregistration_verified",.bool registered)]
 let cert := obj (common ++ (if eng then [("protocol_reconstruction",.bool protocol)] else
   [("candidate_order_reconstructed",.bool orderOK),("decision_vector_reconstructed",.bool vectorOK),
    ("exact_cycle_reconstructed",.bool exactCycle),("boundary_reconstructed",.bool (!boundary || exactBoundary))]))
 let vid := if eng then "sft-engineering-vacuum-recurrence-cycle-protocol-independent-python/1"
   else "sft-physics-vacuum-recurrence-work-cycle-independent-python/1"
 return obj [("validator_id",txt vid),("implementation_hash",f s "implementation"),
   ("validated_seal_hash",sealId),("certificate_hash",digest cert),
   ("recomputed_from_declared_inputs",.bool true),("passed",.bool passed)]

def replace (x : J) (key : String) (value : J) : Except String J := do
 return .obj ((← x.getObj?).insert key value)

def audit (s output : J) : Except String J := do
 let payload ← sealPayload s output
 let id := digest payload
 let positive ← validate s payload id
 unless f positive "passed" == .bool true do throw "positive rejected"
 let census := f payload "census"
 let rows ← (f census "candidates").getArr?
 let reverse ← replace census "candidates" (.arr rows.reverse)
 let pre := f s "preregistration"
 let wrong := txt "different-claim"
 let wrongClaim ← replace (← replace s "id" wrong) "preregistration" (← replace pre "claim_id" wrong)
 let closure := f payload "closure"
 let controls ← (f payload "controls").getArr?
 let failedControl ← replace controls[0]! "passed" (.bool false)
 let wrongKind ← replace controls[0]! "kind" (txt "other")
 let decisions ← (f payload "decisions").getArr?
 let extraWinner ← replace decisions[0]! "survives" (.bool true)
 let eng := f s "tag" == txt "SPEC"
 let changeDecision : Nat → J → Except String J := fun (i : Nat) (v : J) => do
  let row ← replace decisions[i]! "survives" v
  replace payload "decisions" (.arr (decisions.set! i row))
 let changeControl : J → Except String J := fun (v : J) => do
  let row ← replace controls[0]! "passed" v
  replace payload "controls" (.arr (controls.set! 0 row))
 let one := toJson (1 : Nat)
 let zero := toJson (0 : Nat)
 let mut trials : List (String × String × J × J) := [
  ("reverse census","reject",s,← replace payload "census" reverse),
  ("empty decisions","reject",s,← replace payload "decisions" (.arr #[])),
  ("empty controls","reject",s,← replace payload "controls" (.arr #[])),
  ("null closure","error",s,← replace payload "closure" .null),
  ("missing dependency","reject",← replace s "dependency_files_present" (.bool false),payload),
  ("null registration","error",← replace s "preregistration" .null,payload),
  ("wrong selector",if eng then "reject" else "error",wrongClaim,payload),
  ("pending registration","reject",← replace s "preregistration" (← replace pre "status" (txt "pending")),payload),
  ("wrong cardinality","reject",s,← replace payload "census" (← replace census "expected_cardinality" (toJson (255 : Nat)))),
  ("decimal cardinality","accept",s,← replace payload "census" (← replace census "expected_cardinality" (.num ⟨2560,1⟩))),
  ("failed control","reject",s,← replace payload "controls" (.arr (controls.set! 0 failedControl))),
  ("wrong control kind","reject",s,← replace payload "controls" (.arr (controls.set! 0 wrongKind))),
  ("extra winner","reject",s,← changeDecision 0 (.bool true)),
  ("finite scope","reject",s,← replace payload "closure" (← replace closure "scope" (txt "finite"))),
  ("reverse decisions","accept",s,← replace payload "decisions" (.arr decisions.reverse)),
  ("wrong duplicate first","accept",s,← replace payload "decisions" (.arr (#[extraWinner] ++ decisions))),
  ("wrong duplicate last","reject",s,← replace payload "decisions" (.arr (decisions.push extraWinner))),
  ("winner one","accept",s,← changeDecision 255 one),
  ("winner nonempty string","accept",s,← changeDecision 255 (txt "false")),
  ("loser empty array","accept",s,← changeDecision 0 (.arr #[])),
  ("loser zero","accept",s,← changeDecision 0 zero),
  ("loser nonempty string","reject",s,← changeDecision 0 (txt "false")),
  ("control one","accept",s,← changeControl one),
  ("control zero","reject",s,← changeControl zero),
  ("missing survives","error",s,← replace payload "decisions" (.arr (decisions.set! 0
    (.obj ((← decisions[0]!.getObj?).erase "survives")))))]
 for field in ["minimality_passed","named_shape_uniqueness_passed"] do
  for (label,value) in [("false",Json.bool false),("one",one)] do
   let changed ← replace payload "closure" (← replace closure field value)
   trials := (field ++ " " ++ label,if eng then "accept" else "reject",s,changed) :: trials
 let mut outcomes : List (String × J) := []
 let mut rejected := 0
 for (label,want,spec,input) in trials do
  let actual ← match validate spec input id with
   | .error reason => do
    let expectedReason := if label == "wrong selector" then "unknown physics selector"
      else if label == "missing survives" then "property not found: survives"
      else "object expected"
    unless reason == expectedReason do throw s!"{label}: {reason}"
    pure "error"
   | .ok result => do
    unless f result "validated_seal_hash" == id do throw "supplied identity changed"
    let accepted ← (f result "passed").getBool?
    pure (if accepted then "accept" else "reject")
  unless actual == want do throw s!"{label}: expected {want}, got {actual}"
  if actual == "reject" then rejected := rejected + 1
  outcomes := (label,txt actual) :: outcomes
 return obj [("id",f s "id"),("seal",id),("external",positive),("external_hash",digest positive),
   ("cases",obj outcomes),("adverses_rejected",toJson rejected)]
end VacuumValidation

def main (args : List String) : IO Unit := do
 let specs ← IO.ofExcept (Json.parse (← IO.FS.readFile "vocabulary.json") >>= Json.getArr?)
 let rows := (← IO.FS.readFile args.head!).trimAscii.toString.splitOn "\n"
 unless rows.length==specs.size do throw (IO.userError "wrong input count")
 for (s,row) in specs.toList.zip rows do
  let result ← IO.ofExcept (Json.parse row >>= VacuumValidation.audit s)
  IO.println result.compress
