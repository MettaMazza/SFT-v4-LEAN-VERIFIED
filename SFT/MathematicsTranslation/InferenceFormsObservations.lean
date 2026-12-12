import SFT.MathematicsTranslation.RepresentationObservations
namespace SFT.MathematicsTranslation.InferenceForms
open Representation (Word Book)
def hs := ["h1","h2","h3"]
def support : Book := [("eA",["h1","h2"]),("eB",["h2"]),("eC",["h3"])]
def restrict (current : Word) (e : String) := current.filter ((support.lookup e).get!).contains
def update (es : Word) := (es.foldl (fun (state : Word × Book) e =>
 let next := restrict state.1 e
 (next,state.2++[(e,next)])) (hs,[])).2
inductive Choice where | named (s : String) | unresolved (ws : Word) deriving BEq
def choose (w : Word) := match w with | [s] => Choice.named s | xs => .unresolved xs
def confusion (ps os : Word) := (ps.zip os).map fun (p,o) => (p,o,if p=="signal" && o=="signal" then "true-positive" else if p=="signal" then "false-positive" else if o=="signal" then "false-negative" else "true-negative")
def u := update ["eA","eB"]
def detection := ["pulse","quiet","echo"].map fun x => if ["pulse","echo"].contains x then "signal" else "absence"
def transition : Book := [("h1",["h1","h2"]),("h2",["h3"])]
def ps := ["signal","signal","absence","absence"]
def os := ["signal","absence","signal","absence"]
def observation : Nat → Bool
 | 1 => restrict hs "eA"==["h1","h2"]
 | 2 => detection==["signal","absence","signal"]
 | 3 => choose ["h2"]==.named "h2" && choose ["h1","h2"]==.unresolved ["h1","h2"]
 | 4 => u==[("eA",["h1","h2"]),("eB",["h2"])]
 | 5 => u.head!.2==["h1","h2"] && u.getLast!.2==["h2"]
 | 6 => transition.lookup "h1"==some ["h1","h2"] && transition.lookup "h2"==some ["h3"]
 | 7 => u.map (fun x => x.2.length)==[2,1]
 | 8 => ["eA","eB","eC"].map (fun e => ((support.lookup e).get!).length)==[2,1,1]
 | 9 => choose (restrict hs "eA")==.unresolved ["h1","h2"] && choose (restrict hs "eB")==.named "h2"
 | 10 => (confusion ps os).map (fun x => x.2.2)==["true-positive","false-positive","false-negative","true-negative"]
 | 11 => restrict hs "eA"==["h1","h2"] && restrict (restrict hs "eA") "eB"==["h2"]
 | 12 => u.map (fun x => if x.2.length>1 then "continue" else "stop")==["continue","stop"]
 | 13 => ["h1","h2"].filter ["h2","h3"].contains==["h2"]
 | 14 => (List.range' 1 14).length==14 && u.getLast!.2==["h2"]
 | _ => false
end SFT.MathematicsTranslation.InferenceForms
