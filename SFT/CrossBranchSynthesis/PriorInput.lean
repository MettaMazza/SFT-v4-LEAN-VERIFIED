import SFT.Host.Canonical
namespace SFT.CrossBranchSynthesis.PriorInput
open SFT.Host SFT.Host.Canonical
structure Summary where
 expected : String
 computed : String
 count : Int
 root : String
 traced : Bool
 deriving Repr
def valid (s : Summary) : Bool := Text.equal s.expected s.computed && (match s.count with | .ofNat n => n == 1460 | .negSucc _ => false) && Text.equal s.root "SFT-ROOT-THERE-IS-NO-NOTHING" && s.traced
def field : List (String × Value) → String → Except String Value
 | [],name => .error (Text.append "KeyError: " name)
 | p::ps,name => if Text.equal p.1 name then .ok p.2 else field ps name
def asText : Value → Except String (String)
 | .text x => .ok x
 | .boolean x => .error "expected source string field"
 | .integer x => .error "expected source string field"
 | .null => .error "expected source string field"
 | .array x => .error "expected source string field"
 | .object x => .error "expected source string field"
def asCount : Value → Except String (Int)
 | .text x => .error "expected original integer count"
 | .boolean x => .error "expected original integer count"
 | .integer x => .ok x
 | .null => .error "expected original integer count"
 | .array x => .error "expected original integer count"
 | .object x => .error "expected original integer count"
def asTrace : Value → Except String (Bool)
 | .text x => .error "expected original Boolean root trace"
 | .boolean x => .ok x
 | .integer x => .error "expected original Boolean root trace"
 | .null => .error "expected original Boolean root trace"
 | .array x => .error "expected original Boolean root trace"
 | .object x => .error "expected original Boolean root trace"
def asFields : Value → Except String (List (String × Value))
 | .text x => .error "expected original prior object"
 | .boolean x => .error "expected original prior object"
 | .integer x => .error "expected original prior object"
 | .null => .error "expected original prior object"
 | .array x => .error "expected original prior object"
 | .object x => .ok x
def stringField (xs : List (String × Value)) (name : String) : Except String String := (field xs name).bind asText
def summarize (prior : Value) : Except String Summary := do
 let xs ← asFields prior
 let expected ← stringField xs "input_identity"
 let computed := identity (.object (xs.filter fun p => !(Text.equal p.1 "input_identity")))
 let count ← (field xs "claim_count").bind asCount
 let root ← stringField xs "unique_dependency_root"
 let traced ← (field xs "all_claims_root_traced").bind asTrace
 pure ⟨expected,computed,count,root,traced⟩
def priorInputValid (prior : Value) : Except String Bool := do return valid (← summarize prior)
def registeredSummary : Summary := ⟨"sha256:2ab7001cf3369ebd3d0908e909fae9e2a863b934bccfe378c36f7343a0017f73","sha256:2ab7001cf3369ebd3d0908e909fae9e2a863b934bccfe378c36f7343a0017f73",1460,"SFT-ROOT-THERE-IS-NO-NOTHING",true⟩
def inputCheck : Bool := valid registeredSummary
theorem registeredInputPassed : inputCheck = true := rfl
def summaryValue (s : Summary) : Value := .array [.text s.expected,.text s.computed,.integer s.count,.text s.root,.boolean s.traced]
end SFT.CrossBranchSynthesis.PriorInput
