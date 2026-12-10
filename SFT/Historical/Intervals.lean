import SFT.Historical.Derivation
namespace HistoricalIntervals
abbrev Q := Nat × Nat
def lt (x y : Q) := decide (x.1*y.2 < y.1*x.2)
def mid (x y : Q) : Q := (x.1+y.1,x.2+y.2)
def search (lo hi : Q) : Nat → Q → Q → Option Q
 | 0,_,_ => none
 | n+1,l,r =>
   let m := mid l r
   if !(lt lo m) then search lo hi n m r
   else if lt m hi then some m
   else search lo hi n l m

def interval (lo hi : Q) : Option Q :=
 if lo.1 == 0 || lo.2 == 0 || hi.2 == 0 || hi.1 > hi.2 || !(lt lo hi) then none
 else search lo hi (lo.2+hi.2) (0,1) (1,1)

def examples : List (Q × Q) :=
 [((3,4),(4,5)),((7,9),(4,5)),((7,9),(11,14)),((11,14),(4,5))]

def smaller (lo hi : Q) (bound : Nat) : Bool :=
 (List.range bound).any fun q =>
   (List.range (q+1)).any fun p => lt lo (p,q) && lt (p,q) hi

theorem selections : examples.map (fun (l,h) => interval l h) =
 [some (7,9),some (11,14),some (18,23),some (15,19)] := rfl

theorem minimal : examples.all (fun (l,h) =>
 match interval l h with
 | none => false
 | some x => lt l x && lt x h && !(smaller l h x.2)) = true := rfl

theorem invalid : interval (0,1) (1,1)=none ∧ interval (1,2) (1,2)=none ∧
 interval (1,2) (3,2)=none ∧ interval (1,1) (1,2)=none := ⟨rfl,rfl,rfl,rfl⟩

def tree : Nat → Q → Q → List Q
 | 0,_,_ => []
 | n+1,l,r => let m := mid l r
              tree n l m ++ m :: tree n m r
end HistoricalIntervals
