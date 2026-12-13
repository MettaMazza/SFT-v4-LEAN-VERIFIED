import SFT.MathematicsTranslation.InformationMeasuresObservations
namespace SFT.MathematicsTranslation.CoarseObservation
open Representation (Word)
abbrev Mapping := List (String × String)
def u := ["a","b","c","d"]
def target := [("a","L"),("b","L"),("c","R"),("d","R")]
def pairMap := [("a","x"),("b","x"),("c","y"),("d","y")]
def fine := u.map fun x => (x,x)
def one := u.map fun x => (x,"One")
def lookup (m : Mapping) (x : String) := (m.lookup x).get!
def sorted (xs : Word) := (Representation.sortWords (xs.map ([·]))).map List.head!
def classes (m : Mapping) := (sorted (m.map Prod.snd).eraseDups).map fun v => (v,u.filter (fun x => lookup m x==v))
def sufficient (s t : Mapping) := (classes s).all fun (_,f) => (f.map (lookup t)).eraseDups.length==1
def refines (f c : Mapping) := u.all fun a => u.all fun b => lookup f a != lookup f b || lookup c a==lookup c b
def lost (m : Mapping) := (InformationMeasures.pairs u).filter fun (a,b) => lookup m a==lookup m b
def compose (f g : Mapping) := u.map fun x => (x,lookup g (lookup f x))
def stepM := [("a","b"),("b","a"),("c","d"),("d","c")]
def transition := u.all fun x => lookup pairMap (lookup stepM x) == lookup pairMap (lookup stepM ((u.find? fun y => lookup pairMap y==lookup pairMap x).get!))
def expected := [("a","b"),("c","d")]
def observation : Nat → Bool
 | 1 => sufficient pairMap target
 | 2 => sufficient pairMap target && !sufficient one target && (classes pairMap).length==2
 | 3 => classes pairMap==[("x",["a","b"]),("y",["c","d"])] && sufficient pairMap target
 | 4 => Representation.sameSet ((classes pairMap).flatMap Prod.snd) u && (classes pairMap).length==2
 | 5 => refines fine pairMap && refines pairMap one && !refines pairMap fine
 | 6 => lost pairMap==expected
 | 7 => sufficient target target && !sufficient one target
 | 8 => transition
 | 9 => (classes pairMap).map (fun row => row.2.length)==[2,2]
 | 10 => compose pairMap [("x","One"),("y","One")]==one
 | 11 => (classes fine).all (fun p => p.2.length==1) && (classes pairMap).all (fun p => p.2.length==2)
 | 12 => (List.range' 1 12).length==12 && sufficient pairMap target && lost pairMap==expected
 | _ => false
end SFT.MathematicsTranslation.CoarseObservation
