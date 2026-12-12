import SFT.MathematicsTranslation.SemanticRecordsObservations
namespace SFT.MathematicsTranslation.SemanticRecordsReconstruction
open SemanticRecords
def dictionary := contexts.map fun (a,b,c) => ((a,b),c)
def componentAt : Nat → Bool
 | 1 => ["a","b"].length==["b","a"].length && ["a","b"]!=["b","a"]
 | 2 => dictionary.lookup ("bank","river-context")==some "river-margin" && (dictionary.lookup ("bank","missing")).isNone
 | 3 => [dictionary.lookup ("bank","river-context"),dictionary.lookup ("bank","finance-context")].eraseDups.length==2
 | 4 => sequences==["sequence","provenance","biology-handoff"]
 | 5 => encoding
 | 6 => neural
 | 7 => conscious.length==4
 | 8 => social
 | 9 => counts.1==counts.2 && counts.2==2
 | 10 => pragmatic
 | 11 => owners.eraseDups.length==6
 | _ => false
def component (i : Nat) := if i==12 then (List.range' 1 11).all componentAt else componentAt i
end SFT.MathematicsTranslation.SemanticRecordsReconstruction
