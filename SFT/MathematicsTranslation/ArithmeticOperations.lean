import SFT.MathematicsTranslation.GeneratedLaw

namespace SFT.MathematicsTranslation.Arithmetic

def interval (a b : Nat) := List.range' a (b+1-a)
def divisors (n : Nat) := (interval 1 n).filter fun d => n % d == 0
def primes (b : Nat) := (interval 2 b).filter fun n => divisors n == [1,n]
def phi (n : Nat) := ((interval 1 n).filter fun k => Nat.gcd k n == 1).length

-- The search starts at two. For n > 1 it cannot pass n, since n divides itself.
def trial (n d : Nat) (hd : 2 ≤ d) : List Nat :=
  if hn : 1 < n then
    if hb : d ≤ n then
      if n % d == 0 then d :: trial (n/d) d hd
      else trial n (d+1) (by omega)
    else []
  else []
termination_by (n,n+1-d)
decreasing_by
  · exact Prod.Lex.left _ _ (Nat.div_lt_self (by omega) (by omega))
  · exact Prod.Lex.right _ (by omega)

def factors (n : Nat) := trial n 2 (by decide)

-- Defined on the positive inputs and bases > 1 used by the law.
def valuation (n p : Nat) (hn : 0 < n) (hp : 1 < p) : Nat :=
  if h : n % p = 0 then
    1 + valuation (n/p) p (by
      have hd : p ∣ n := Nat.dvd_of_mod_eq_zero h
      exact Nat.div_pos (Nat.le_of_dvd hn hd) (by omega)) hp
  else 0
termination_by n
decreasing_by exact Nat.div_lt_self hn hp

def partitions (n least : Nat) : List (List Nat) :=
  if hn : n = 0 then [[]]
  else (interval least n).attach.flatMap fun first =>
    if h : 0 < first.val then
      (partitions (n-first.val) first.val).map (first.val :: ·)
    else []
termination_by n
decreasing_by omega

def continuedFraction (a b : Nat) : List Nat :=
  if h : b = 0 then []
  else a/b :: continuedFraction b (a%b)
termination_by b
decreasing_by exact Nat.mod_lt _ (by omega)

def sequence : List Nat :=
  (List.range 8).foldl (fun xs _ =>
    xs ++ [xs.reverse[0]! + xs.reverse[1]!]) [1,1]

def pairs (m n : Nat) := (List.range m).flatMap fun a => (List.range n).map fun b => (a,b)

-- The initial 009 expression returns an empty list, distinct from None.
-- The initial 014 expression compares a function object itself with None.
inductive InitialObject where
  | listValue (xs : List Nat)
  | functionValue (f : Unit → Option Unit)
  | noneValue

def present : InitialObject → Bool
  | .noneValue => false
  | _ => true

def initial009 := present (.listValue [])
def initial014 := present (.functionValue fun _ => none)

-- The two later assignments replace the initial predicates before LawSpec construction.
def observation001 : Bool := interval 1 8 == [1,2,3,4,5,6,7,8]
def observation002 : Bool := (List.range 3 ++ List.range 5).length == 8
def observation003 : Bool := (pairs 3 4).length == 12
def observation004 : Bool := ((divisors 18).filter fun d => 24 % d == 0).getLast? == some 6 && Nat.lcm 18 24 == 72 && Nat.gcd 18 24 * Nat.lcm 18 24 == 18*24
def observation005 : Bool := 17 == 3*5+2 && decide (2 < 5)
def observation006 : Bool := primes 30 == [2,3,5,7,11,13,17,19,23,29]
def observation007 : Bool := (interval 2 100).all (fun n => (factors n).prod == n && (factors n).all fun p => (primes p).contains p)
def observation008 : Bool := (6:Rat)/8 == 3/4 && (1:Rat)/3 + 1/4 == 7/12
def observation009 : Bool := continuedFraction 355 113 == [3,7,16]
def observation010 : Bool := 17%5 == 2%5 && 18%5 != 2%5
def observation011 : Bool := ((interval 1 105).filter fun x => x%3 == 2 && x%5 == 3 && x%7 == 2) == [23]
def observation012 : Bool := valuation 40 2 (by decide) (by decide) == 3 && valuation 81 3 (by decide) (by decide) == 4
def observation013 : Bool := ((interval 1 7).map fun x => (x,8-x)).length == 7 && 3*3+4*4 == 5*5
def observation014 : Bool := sequence == [1,1,2,3,5,8,13,21,34,55]
def observation015 : Bool := (List.range 8).all (fun n => ((pairs (n+1) (n+1)).filter fun p => p.1+p.2 == n).length == n+1)
def observation016 : Bool := (partitions 8 1).length == 22 && 2^7 == 128
def observation017 : Bool := (divisors 12).length == 6 && (divisors 12).sum == 28 && phi 12 == 4
def observation018 : Bool := (primes 100).length == 25 && (interval 2 50).all (fun n => (primes (2*n)).any fun p => decide (n < p ∧ p < 2*n))

end SFT.MathematicsTranslation.Arithmetic
