import SFT.MathematicsTranslation.InformationKernel
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.SemanticRecords
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
abbrev Words := List String
def glyphs := ["fibre-a","fibre-b"]
def bases := ["A","C","G","T"]
def table : List (String × Words) := [("A",["fibre-a","fibre-a"]),("C",glyphs),("G",glyphs.reverse),("T",["fibre-b","fibre-b"])]
def contexts := [("bank","river-context","river-margin"),("bank","finance-context","financial-institution")]
def interpret (s c : String) := match (contexts.filter (fun r => r.1==s && r.2.1==c)).map (fun r => r.2.2) with
 | [ref] => ref
 | _ => "empty-One"
def encode (xs : Words) := (xs.mapM (fun k => table.lookup k)).map List.flatten
def decode (xs : Words) : Option Words := do
 let inverse := table.map Prod.swap
 match xs with
 | [] => return []
 | [a] => return [← inverse.lookup [a]]
 | a::b::more => return (← inverse.lookup [a,b]) :: (← decode more)
def translations := [("red","rouge","colour-red"),("blue","bleu","colour-blue")]
def sequences := ["sequence","provenance","biology-handoff"]
def conscious := ["access-record","report-record","consciousness-handoff","red-of-red-handoff"]
def neural := ["signal-trace","report-record"] != ["cognitive-state","lived-content"]
def social := ["message","ack-a","ack-b"].length==3 && "shared-record"!="shared-lived-meaning"
def pragmatic := ["observation","action","incidence-record"] != ["purpose","value","policy"]
def owners := ["information","biology","cognition","consciousness","social","pragmatic"]
def counts := ((translations.map Prod.fst).eraseDups.length,(translations.map (fun x => x.2.1)).eraseDups.length)
def encoding := (table.map Prod.snd).eraseDups.length==4 && (encode bases).bind decode==some bases
def observation : Nat → Bool
 | 1 => glyphs.length==glyphs.reverse.length && glyphs != glyphs.reverse
 | 2 => interpret "bank" "river-context"=="river-margin" && interpret "bank" "unregistered-context"=="empty-One"
 | 3 => interpret "bank" "river-context"=="river-margin" && interpret "bank" "finance-context"=="financial-institution"
 | 4 => sequences==["sequence","provenance","biology-handoff"]
 | 5 => encoding
 | 6 => neural
 | 7 => conscious==["access-record","report-record","consciousness-handoff","red-of-red-handoff"]
 | 8 => social
 | 9 => translations.all (fun r => ((translations.map (fun x => x.2.2)).eraseDups).contains r.2.2) && counts.1==counts.2 && counts.2==2
 | 10 => pragmatic
 | 11 => owners.eraseDups.length==6
 | 12 => (List.range' 1 12).length==12 && table.length==4 && contexts.length==2 && translations.length==2
 | _ => false
end SFT.MathematicsTranslation.SemanticRecords
