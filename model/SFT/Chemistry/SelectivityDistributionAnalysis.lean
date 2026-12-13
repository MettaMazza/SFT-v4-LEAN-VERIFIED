import SFT.Chemistry.SelectivityDistributionObservation
import SFT.Chemistry.SelectivityDistributionSource
namespace SFT.Chemistry.SelectivityDistributionAnalysis
open SFT.Host
open SelectivityDistributionObservation
local infixr:65 " +++ " => Text.append
-- The parser supplies unique JSON object keys and exact host numeric values.
def numeric : Value → Option (Int × Nat)
 | .number _ n d => some (n,d)
 | .boolean b => some (if b then 1 else 0,1)
 | .null | .text _ | .array _ | .object _ => none
def negative : Int → Bool
 | .ofNat _ => false
 | .negSucc _ => true
def numericEqual (n : Int) (d : Nat) (m : Int) (e : Nat) : Bool :=
 let left := n.natAbs * e
 let right := m.natAbs * d
 left == right && (left == 0 || negative n == negative m)
def equal : Nat → Value → Value → Bool
 | 0,_,_ => false
 | fuel+1,a,b =>
  match a with
  | .number _ n d => match numeric b with
    | some (m,e) => numericEqual n d m e
    | none => false
  | .boolean flag => match numeric b with
    | some (m,e) => numericEqual (if flag then 1 else 0) 1 m e
    | none => false
  | .null => match b with
    | .null => true
    | .number _ _ _ | .boolean _ | .text _ | .array _ | .object _ => false
  | .text x => match b with
    | .text y => Text.equal x y
    | .number _ _ _ | .boolean _ | .null | .array _ | .object _ => false
  | .array xs => match b with
    | .array ys => xs.length == ys.length && (xs.zip ys).all (fun (x,y) => equal fuel x y)
    | .number _ _ _ | .boolean _ | .null | .text _ | .object _ => false
  | .object xs => match b with
    | .object ys => xs.length == ys.length && xs.all (fun (key,value) =>
      match ys.find? (fun pair => Text.equal pair.1 key) with
      | none => false
      | some pair => equal fuel value pair.2)
    | .number _ _ _ | .boolean _ | .null | .text _ | .array _ => false
def truthy : Value → Bool
 | .text s => !s.isEmpty
 | .number _ (.ofNat n) _ => !(n==0)
 | .number _ (.negSucc _) _ => true
 | .boolean b => b
 | .null => false
 | .array xs => !xs.isEmpty
 | .object xs => !xs.isEmpty
def removeHash (analysis : Value) : Value := match analysis with
 | .object fs => .object (fs.filter (fun p => !Text.equal p.1 "complete_result_vector_sha256"))
 | .null | .boolean _ | .number _ _ _ | .text _ | .array _ => .object []
def checks (rows : List Value) (chemo regio stereo : String) : List (String × Bool) :=
 [("SFT-CHEM-ORG-014-IUPAC-CHEMO",["preferential reaction","two or more different functional groups"].all (Text.contains chemo)),
  ("SFT-CHEM-ORG-014-IUPAC-REGIO",["direction of bond making or breaking","all other possible directions"].all (Text.contains regio)),
  ("SFT-CHEM-ORG-014-IUPAC-STEREO",["preferential formation","one stereoisomer over another"].all (Text.contains stereo))] ++
 rows.map (fun row =>
  let ordinal := match get row "row_ordinal" with | .number _ n _ => n.toNat | .null | .boolean _ | .text _ | .array _ | .object _ => 0
  ("SFT-CHEM-ORG-014-ORD-ROW-" +++ SelectivityDistributionSource.paddedOrdinal ordinal,
   truthy (get row "reaction_id") && equal 2 (integer (sequenceLength (get row "outcomes_in_source_order"))) (get row "outcome_count")))
def exactAnalysis (fuel : Nat) (analysis : Value) (reconstructed : List Value)
 (chemo regio stereo : String) (overrideRows : Option (List Value) := none) : Except String (Value × List (String × Bool)) := do
 let recordedHash := get analysis "complete_result_vector_sha256"
 if !equal fuel recordedHash (.text (digest (removeHash analysis))) then throw "ORG-014 result vector changed"
 let recorded := overrideRows.getD (array (get analysis "reaction_rows_in_preregistered_order"))
 if !equal fuel (.array reconstructed) (.array recorded) || recorded.length != 130 then
  throw "ORG-014 complete ORD reconstruction changed"
 let result := checks reconstructed chemo regio stereo
 if !((result.zip SelectivityDistributionSource.targetReferences).all (fun (a,b) => Text.equal a.1 b.targetId)) || result.length != SelectivityDistributionSource.targetReferences.length ||
  !(result.all Prod.snd) then throw "ORG-014 target comparison changed"
 let keys := ["complete_registered_reaction_row_count","complete_outcome_count","complete_product_count",
  "complete_product_identifier_count","complete_product_measurement_count","rows_with_multiple_reported_products"]
 if !equal fuel (.array (keys.map (get analysis))) (.array ([130,130,152,302,195,19].map integer)) then
  throw "ORG-014 distribution completeness changed"
 match get analysis "major_product_filter_applied" with
 | .boolean false => pure ()
 | .boolean true | .null | .text _ | .number _ _ _ | .array _ | .object _ => throw "ORG-014 distribution completeness changed"
 return (.object [
  ("complete_reaction_rows",integer 130),("complete_outcomes",integer 130),("complete_products",integer 152),
  ("complete_product_identifiers",integer 302),("complete_product_measurements",integer 195),
  ("multi_product_rows",integer 19),("numeric_measurement_inscriptions_by_sign",get analysis "numeric_measurement_inscriptions_by_sign"),
  ("complete_result_vector_sha256",recordedHash)],result)
end SFT.Chemistry.SelectivityDistributionAnalysis
