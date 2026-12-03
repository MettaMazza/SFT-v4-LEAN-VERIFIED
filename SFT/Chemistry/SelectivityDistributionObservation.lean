import SFT.Host.Canonical
/-! External JSON observation adapter for ORG-014. Number inscriptions and their
exact rational values are decoded at the existing host-library boundary. They
remain downstream observations; none enters candidate generation. -/
namespace SFT.Chemistry.SelectivityDistributionObservation
open SFT.Host
local infixr:65 " +++ " => Text.append
inductive Value where
 | text : String → Value
 | boolean : Bool → Value
 | number : String → Int → Nat → Value
 | null : Value
 | array : List Value → Value
 | object : List (String × Value) → Value
 deriving Repr

def integer (n : Int) : Value := .number (Canonical.render (.integer n)) n 1
mutual
 def render : Value → String
  | .text s => Canonical.quote s
  | .boolean b => if b then "true" else "false"
  | .number inscription _ _ => inscription
  | .null => "null"
  | .array xs => "[" +++ Text.intercalate "," (renderValues xs) +++ "]"
  | .object xs => "{" +++ Text.intercalate "," ((Canonical.sortFields (renderFields xs)).map Prod.snd) +++ "}"
 def renderValues : List Value → List String
  | [] => []
  | x::xs => render x :: renderValues xs
 def renderFields : List (String × Value) → List (String × String)
  | [] => []
  | (k,v)::xs => (k,Canonical.quote k +++ ":" +++ render v) :: renderFields xs
end

def digest (value : Value) : String := "sha256:" +++ SHA256.digest (render value).toUTF8
def get (value : Value) (key : String) : Value :=
 match value with
 | .object fields => ((fields.reverse.find? (fun row => Text.equal row.1 key)).map Prod.snd).getD .null
 | .text _ | .boolean _ | .number _ _ _ | .null | .array _ => .null
def array (value : Value) : List Value := match value with | .array xs => xs | .text _ | .boolean _ | .number _ _ _ | .null | .object _ => []
def sequenceLength (value : Value) : Nat := match value with
 | .array xs => xs.length
 | .object xs => xs.length
 | .text s => (Text.chars s).length
 | .boolean _ | .number _ _ _ | .null => 0
structure Product where
 record : Value
 identifierCount : Nat
 measurementCount : Nat
structure Outcome where
 record : Value
 products : List Product
structure ReactionRow where
 reactionId : Value
 payload : ByteArray
 outcomes : List Outcome

def productValue (ordinal : Nat) (product : Product) : Value := .object [
 ("product_ordinal",integer ordinal),
 ("complete_product_record",product.record),
 ("complete_product_record_sha256",.text (digest product.record)),
 ("identifier_count",integer product.identifierCount),
 ("measurement_count",integer product.measurementCount)]
def outcomeValue (ordinal : Nat) (outcome : Outcome) : Value := .object [
 ("outcome_ordinal",integer ordinal),
 ("complete_outcome_record",outcome.record),
 ("complete_outcome_record_sha256",.text (digest outcome.record)),
 ("products_in_source_order",.array (outcome.products.zipIdx |>.map (fun (p,i) => productValue (i+1) p)))]
def rowValue (ordinal : Nat) (row : ReactionRow) : Value := .object [
 ("row_ordinal",integer ordinal),
 ("reaction_id",row.reactionId),
 ("raw_reaction_payload_sha256",.text ("sha256:" +++ SHA256.digest row.payload)),
 ("outcomes_in_source_order",.array (row.outcomes.zipIdx |>.map (fun (o,i) => outcomeValue (i+1) o))),
 ("outcome_count",integer row.outcomes.length),
 ("product_count",integer (Int.ofNat ((row.outcomes.map (fun o => o.products.length)).foldl (·+·) 0)))]
def reconstructRows (rows : List ReactionRow) : List Value :=
 rows.zipIdx |>.map (fun (row,i) => rowValue (i+1) row)
end SFT.Chemistry.SelectivityDistributionObservation
