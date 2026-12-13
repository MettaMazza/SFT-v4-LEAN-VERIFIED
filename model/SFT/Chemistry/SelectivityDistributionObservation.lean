import SFT.Host.Canonical
import SFT.Host.KernelRepr
open scoped SFT.Host.KernelRepr
/-! External JSON observation adapter for ORG-014. Number inscriptions and their
exact rational values are decoded at the existing host-library boundary. They
remain downstream observations; none enters candidate generation. -/
namespace SFT.Chemistry.SelectivityDistributionObservation
open SFT.Host
local infixr:65 " +++ " => Text.append
set_option genInjectivity false in
inductive Value where
 | text : String → Value
 | boolean : Bool → Value
 | number : String → Int → Nat → Value
 | null : Value
 | array : List Value → Value
 | object : List (String × Value) → Value
 deriving Repr

theorem _root_.SFT.Chemistry.SelectivityDistributionObservation.Value.text.inj : ∀ {a a_1 : String},
  SFT.Chemistry.SelectivityDistributionObservation.Value.text a =
      SFT.Chemistry.SelectivityDistributionObservation.Value.text a_1 →
    a = a_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.SelectivityDistributionObservation.Value.text.inj_iff : ∀ (a a_1 : String),
  SFT.Chemistry.SelectivityDistributionObservation.Value.text a =
      SFT.Chemistry.SelectivityDistributionObservation.Value.text a_1 ↔
    a = a_1 := by
  intros
  constructor
  · exact SFT.Chemistry.SelectivityDistributionObservation.Value.text.inj
  · rintro rfl
    rfl

theorem _root_.SFT.Chemistry.SelectivityDistributionObservation.Value.boolean.inj : ∀ {a a_1 : Bool},
  SFT.Chemistry.SelectivityDistributionObservation.Value.boolean a =
      SFT.Chemistry.SelectivityDistributionObservation.Value.boolean a_1 →
    a = a_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.SelectivityDistributionObservation.Value.boolean.inj_iff : ∀ (a a_1 : Bool),
  SFT.Chemistry.SelectivityDistributionObservation.Value.boolean a =
      SFT.Chemistry.SelectivityDistributionObservation.Value.boolean a_1 ↔
    a = a_1 := by
  intros
  constructor
  · exact SFT.Chemistry.SelectivityDistributionObservation.Value.boolean.inj
  · rintro rfl
    rfl

theorem _root_.SFT.Chemistry.SelectivityDistributionObservation.Value.number.inj : ∀ {a : String} {a_1 : Int} {a_2 : Nat} {a_3 : String} {a_4 : Int} {a_5 : Nat},
  SFT.Chemistry.SelectivityDistributionObservation.Value.number a a_1 a_2 =
      SFT.Chemistry.SelectivityDistributionObservation.Value.number a_3 a_4 a_5 →
    a = a_3 ∧ a_1 = a_4 ∧ a_2 = a_5 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.SelectivityDistributionObservation.Value.number.inj_iff : ∀ (a : String) (a_1 : Int) (a_2 : Nat) (a_3 : String) (a_4 : Int) (a_5 : Nat),
  SFT.Chemistry.SelectivityDistributionObservation.Value.number a a_1 a_2 =
      SFT.Chemistry.SelectivityDistributionObservation.Value.number a_3 a_4 a_5 ↔
    a = a_3 ∧ a_1 = a_4 ∧ a_2 = a_5 := by
  intros
  constructor
  · exact SFT.Chemistry.SelectivityDistributionObservation.Value.number.inj
  · rintro ⟨rfl, rfl, rfl⟩
    rfl

theorem _root_.SFT.Chemistry.SelectivityDistributionObservation.Value.array.inj : ∀ {a a_1 : List SFT.Chemistry.SelectivityDistributionObservation.Value},
  SFT.Chemistry.SelectivityDistributionObservation.Value.array a =
      SFT.Chemistry.SelectivityDistributionObservation.Value.array a_1 →
    a = a_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.SelectivityDistributionObservation.Value.array.inj_iff : ∀ (a a_1 : List SFT.Chemistry.SelectivityDistributionObservation.Value),
  SFT.Chemistry.SelectivityDistributionObservation.Value.array a =
      SFT.Chemistry.SelectivityDistributionObservation.Value.array a_1 ↔
    a = a_1 := by
  intros
  constructor
  · exact SFT.Chemistry.SelectivityDistributionObservation.Value.array.inj
  · rintro rfl
    rfl

theorem _root_.SFT.Chemistry.SelectivityDistributionObservation.Value.object.inj : ∀ {a a_1 : List (String × SFT.Chemistry.SelectivityDistributionObservation.Value)},
  SFT.Chemistry.SelectivityDistributionObservation.Value.object a =
      SFT.Chemistry.SelectivityDistributionObservation.Value.object a_1 →
    a = a_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.SelectivityDistributionObservation.Value.object.inj_iff : ∀ (a a_1 : List (String × SFT.Chemistry.SelectivityDistributionObservation.Value)),
  SFT.Chemistry.SelectivityDistributionObservation.Value.object a =
      SFT.Chemistry.SelectivityDistributionObservation.Value.object a_1 ↔
    a = a_1 := by
  intros
  constructor
  · exact SFT.Chemistry.SelectivityDistributionObservation.Value.object.inj
  · rintro rfl
    rfl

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
set_option genInjectivity false in
structure Product where
 record : Value
 identifierCount : Nat
 measurementCount : Nat

theorem Product.mk.inj {x0 x1 x2 y0 y1 y2} (h : Product.mk x0 x1 x2 = Product.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Product.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Product.mk x0 x1 x2 = Product.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Product.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

set_option genInjectivity false in
structure Outcome where
 record : Value
 products : List Product

theorem Outcome.mk.inj {x0 x1 y0 y1} (h : Outcome.mk x0 x1 = Outcome.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem Outcome.mk.inj_iff {x0 x1 y0 y1} : Outcome.mk x0 x1 = Outcome.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact Outcome.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl

set_option genInjectivity false in
structure ReactionRow where
 reactionId : Value
 payload : ByteArray
 outcomes : List Outcome

theorem ReactionRow.mk.inj {x0 x1 x2 y0 y1 y2} (h : ReactionRow.mk x0 x1 x2 = ReactionRow.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem ReactionRow.mk.inj_iff {x0 x1 x2 y0 y1 y2} : ReactionRow.mk x0 x1 x2 = ReactionRow.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact ReactionRow.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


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
