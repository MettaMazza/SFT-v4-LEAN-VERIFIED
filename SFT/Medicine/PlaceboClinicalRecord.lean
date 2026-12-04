import SFT.Host.Canonical
namespace SFT.Medicine.PlaceboClinicalRecord
open SFT.Host
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000

def fields : List String := ["measured-expectation","assigned-intervention","comparator","allocation-and-blinding","patient-report","objective-biomarker","adverse-event-and-absence-rows","bounded-follow-up"]
def fieldPairs : List String → List (String × String)
 | [] => []
 | first::rest => rest.map (fun second => (first,second)) ++ fieldPairs rest
def pairs := fieldPairs fields
def objectiveRequires : List String := ["objective-biomarker","comparator"]
def reportOnlyIsObjective : Bool := false
def adverseAbsentUnresolvedRetained : Bool := true
def distinctFields : List String → Bool
 | [] => true
 | first::rest => !(rest.any (Text.equal first)) && distinctFields rest
def record : Canonical.Value := .object [
 ("fields",.array (fields.map Canonical.Value.text)),
 ("pairwise_distinctions",.array (pairs.map (fun (a,b) => .array [.text a,.text b]))),
 ("objective_effect_requires",.array (objectiveRequires.map Canonical.Value.text)),
 ("report_only_is_objective",.boolean reportOnlyIsObjective),
 ("adverse_absent_unresolved_retained",.boolean adverseAbsentUnresolvedRetained)]

theorem eightFields : fields.length=8 := rfl
theorem eightDistinctFields : distinctFields fields=true := rfl
theorem allTwentyEightPairs : pairs.length=28 := rfl
theorem everyPairDistinct : pairs.all (fun (a,b) => !Text.equal a b)=true := rfl
theorem completePairEnumeration : pairs =
 (fields.drop 1).map (fun b => ("measured-expectation",b)) ++
 (fields.drop 2).map (fun b => ("assigned-intervention",b)) ++
 (fields.drop 3).map (fun b => ("comparator",b)) ++
 (fields.drop 4).map (fun b => ("allocation-and-blinding",b)) ++
 (fields.drop 5).map (fun b => ("patient-report",b)) ++
 (fields.drop 6).map (fun b => ("objective-biomarker",b)) ++
 (fields.drop 7).map (fun b => ("adverse-event-and-absence-rows",b)) := rfl
theorem objectiveNeedsBiomarkerAndComparator : objectiveRequires=["objective-biomarker","comparator"] := rfl
theorem reportAloneNotObjective : reportOnlyIsObjective=false := rfl
theorem allOutcomeClassesRetained : adverseAbsentUnresolvedRetained=true := rfl
end SFT.Medicine.PlaceboClinicalRecord
