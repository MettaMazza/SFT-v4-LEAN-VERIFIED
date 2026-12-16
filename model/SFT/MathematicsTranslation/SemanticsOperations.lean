import SFT.MathematicsTranslation.FormalComputationObservations
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.SemanticsOperations
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open FormalComputation
set_option genInjectivity false in
inductive T where
  | value (v : Word)
  | name (x : String)
  | join (l r : T)
  | bind (x : String) (v b : T)
  | same (l r y n : T)
  deriving DecidableEq,Inhabited
theorem T.value.inj {a0 b0 : Word} (h : T.value a0 = T.value b0) : a0 = b0 := by cases h; exact rfl
theorem T.value.inj_iff {a0 b0 : Word} : T.value a0 = T.value b0 ↔ a0 = b0 := by
  refine ⟨T.value.inj,?_⟩
  rintro h0
  cases h0
  rfl
theorem T.name.inj {a0 b0 : String} (h : T.name a0 = T.name b0) : a0 = b0 := by cases h; exact rfl
theorem T.name.inj_iff {a0 b0 : String} : T.name a0 = T.name b0 ↔ a0 = b0 := by
  refine ⟨T.name.inj,?_⟩
  rintro h0
  cases h0
  rfl
theorem T.join.inj {a0 b0 : T} {a1 b1 : T} (h : T.join a0 a1 = T.join b0 b1) : a0 = b0 ∧ a1 = b1 := by cases h; exact ⟨rfl,rfl⟩
theorem T.join.inj_iff {a0 b0 : T} {a1 b1 : T} : T.join a0 a1 = T.join b0 b1 ↔ a0 = b0 ∧ a1 = b1 := by
  refine ⟨T.join.inj,?_⟩
  rintro ⟨h0,h1⟩
  cases h0
  cases h1
  rfl
theorem T.bind.inj {a0 b0 : String} {a1 b1 : T} {a2 b2 : T} (h : T.bind a0 a1 a2 = T.bind b0 b1 b2) : a0 = b0 ∧ a1 = b1 ∧ a2 = b2 := by cases h; exact ⟨rfl,rfl,rfl⟩
theorem T.bind.inj_iff {a0 b0 : String} {a1 b1 : T} {a2 b2 : T} : T.bind a0 a1 a2 = T.bind b0 b1 b2 ↔ a0 = b0 ∧ a1 = b1 ∧ a2 = b2 := by
  refine ⟨T.bind.inj,?_⟩
  rintro ⟨h0,h1,h2⟩
  cases h0
  cases h1
  cases h2
  rfl
theorem T.same.inj {a0 b0 : T} {a1 b1 : T} {a2 b2 : T} {a3 b3 : T} (h : T.same a0 a1 a2 a3 = T.same b0 b1 b2 b3) : a0 = b0 ∧ a1 = b1 ∧ a2 = b2 ∧ a3 = b3 := by cases h; exact ⟨rfl,rfl,rfl,rfl⟩
theorem T.same.inj_iff {a0 b0 : T} {a1 b1 : T} {a2 b2 : T} {a3 b3 : T} : T.same a0 a1 a2 a3 = T.same b0 b1 b2 b3 ↔ a0 = b0 ∧ a1 = b1 ∧ a2 = b2 ∧ a3 = b3 := by
  refine ⟨T.same.inj,?_⟩
  rintro ⟨h0,h1,h2,h3⟩
  cases h0
  cases h1
  cases h2
  cases h3
  rfl
def size : T → Nat
  | .value _ | .name _ => 1
  | .join l r | .bind _ l r => 1+size l+size r
  | .same l r y n => 1+size l+size r+size y+size n
def closed (ns : Word) : T → Bool
  | .value _ => true
  | .name x => ns.contains x
  | .join l r => closed ns l && closed ns r
  | .bind x v b => closed ns v && closed (ns++[x]) b
  | .same l r y n => closed ns l && closed ns r && closed ns y && closed ns n
def free (ns : Word) : T → Word
  | .value _ => []
  | .name x => if ns.contains x then [] else [x]
  | .join l r => (free ns l++free ns r).eraseDups
  | .bind x v b => (free ns v++free (ns++[x]) b).eraseDups
  | .same l r y n => (free ns l++free ns r++free ns y++free ns n).eraseDups
-- The primary source renames matching nested binders. The validator stops at a shadowing binder.
def rename (respectShadow : Bool) (old new : String) : T → T
  | .value v => .value v
  | .name x => .name (if x==old then new else x)
  | .join l r => .join (rename respectShadow old new l) (rename respectShadow old new r)
  | .bind x v b => let rv:=rename respectShadow old new v
                   if respectShadow && x==old then .bind x rv b else
                   .bind (if !respectShadow && x==old then new else x) rv (rename respectShadow old new b)
  | .same l r y n => .same (rename respectShadow old new l) (rename respectShadow old new r) (rename respectShadow old new y) (rename respectShadow old new n)
theorem size_rename (scp : Bool) (old new : String) (t : T) : size (rename scp old new t)=size t := by
  induction t with
  | value => rfl
  | name => rfl
  | join l r a b => rw [rename,size,size,a,b]
  | same l r y n a b c d => rw [rename,size,size,a,b,c,d]
  | bind x v b a k =>
    rw [rename]
    cases h : scp && x==old
    · change 1+size (rename scp old new v)+size (rename scp old new b) = 1+size v+size b
      rw [a,k]
    · change 1+size (rename scp old new v)+size b = 1+size v+size b
      rw [a]

def alpha (t : T) (new : String) := do
  let .bind x v b := t | none
  if (free [] t).contains new then none else some (T.bind new v (rename true x new b))
private theorem leftSize {a b k : Nat} (h : a+b ≤ k) : a ≤ k :=
  Nat.le_trans (Nat.le_add_right _ _) h
private theorem rightSize {a b k : Nat} (h : a+b ≤ k) : b ≤ k :=
  Nat.le_trans (Nat.le_add_left _ _) h
private def substSize (respectShadow : Bool) (name : String) (repl : T) :
    (k : Nat) → (t : T) → size t ≤ k → Option T
  | 0, t, h => by
    have pos : 0 < size t := by
      cases t <;> rw [size] <;> repeat first | exact Nat.zero_lt_succ _ | apply Nat.lt_of_lt_of_le _ (Nat.le_add_right _ _)
    exact (Nat.not_lt_of_ge h pos).elim
  | _+1, .value v, _ => some (.value v)
  | _+1, .name x, _ => some (if x==name then repl else .name x)
  | k+1, .join l r, h => do
    have a : size l + size r ≤ k := by
      rw [size,Nat.add_assoc,Nat.one_add] at h
      exact Nat.le_of_succ_le_succ h
    return .join (← substSize respectShadow name repl k l (leftSize a)) (← substSize respectShadow name repl k r (rightSize a))
  | k+1, .same l r y n, h => do
    have a : size l + (size r + (size y + size n)) ≤ k := by
      rw [size,Nat.add_assoc,Nat.add_assoc,Nat.add_assoc,Nat.one_add] at h
      exact Nat.le_of_succ_le_succ h
    return .same (← substSize respectShadow name repl k l (leftSize a))
      (← substSize respectShadow name repl k r (leftSize (rightSize a)))
      (← substSize respectShadow name repl k y (leftSize (rightSize (rightSize a))))
      (← substSize respectShadow name repl k n (rightSize (rightSize (rightSize a))))
  | k+1, .bind x v b, h => do
    have a : size v + size b ≤ k := by
      rw [size,Nat.add_assoc,Nat.one_add] at h
      exact Nat.le_of_succ_le_succ h
    let v' ← substSize respectShadow name repl k v (leftSize a)
    if x==name then return .bind x v' b
    if (free [] repl).contains x then
      let used:=free [] b++free [] repl++[name]
      let y ← ["u","v","w","z"].find? (fun c => !used.contains c)
      return .bind y v' (← substSize respectShadow name repl k (rename respectShadow x y b)
        (by rw [size_rename]; exact rightSize a))
    return .bind x v' (← substSize respectShadow name repl k b (rightSize a))

def substitute (respectShadow : Bool) (name : String) (repl : T) (t : T) : Option T :=
  substSize respectShadow name repl (size t) t (Nat.le_refl _)

def value? : T → Option Word | .value v => some v | _ => none
def step (respectShadow : Bool) : T → Option T
  | .join l r => do
    let some a:=value? l | return .join (← step respectShadow l) r
    let some b:=value? r | return .join l (← step respectShadow r)
    return .value (a++b)
  | .bind x v b => do
    let some _:=value? v | return .bind x (← step respectShadow v) b
    substitute respectShadow x v b
  | .same l r y n => do
    let some a:=value? l | return .same (← step respectShadow l) r y n
    let some b:=value? r | return .same l (← step respectShadow r) y n
    return if a==b then y else n
  | _ => none
def evaluate (respectShadow : Bool) (t : T) := do
  let mut cur:=t
  let mut trace:=[t]
  for _ in List.range (size t) do
    if (value? cur).isSome then return (cur,trace)
    cur ← step respectShadow cur
    trace:=trace++[cur]
  none
def direct (env : List (String × Word)) : T → Option Word
  | .value v => some v
  | .name x => env.lookup x
  | .join l r => return (← direct env l)++(← direct env r)
  | .bind x v b => do direct ((x,← direct env v)::env) b
  | .same l r y n => do if (← direct env l)==(← direct env r) then direct env y else direct env n
set_option genInjectivity false in
inductive Context where | hole | join (inner : Context) (r : T)
theorem Context.join.inj {a0 b0 : Context} {a1 b1 : T} (h : Context.join a0 a1 = Context.join b0 b1) : a0 = b0 ∧ a1 = b1 := by cases h; exact ⟨rfl,rfl⟩
theorem Context.join.inj_iff {a0 b0 : Context} {a1 b1 : T} : Context.join a0 a1 = Context.join b0 b1 ↔ a0 = b0 ∧ a1 = b1 := by
  refine ⟨Context.join.inj,?_⟩
  rintro ⟨h0,h1⟩
  cases h0
  cases h1
  rfl
def plug (t : T) : Context → T
  | .hole => t
  | .join inner r => .join (plug t inner) r
def nf (respectShadow : Bool) (t : T) := (evaluate respectShadow t).map Prod.fst
def equiv (s : Bool) (l r : T) (cs : List Context) := cs.all fun c =>
  (nf s (plug l c)).any fun a => nf s (plug r c)==some a
def inferType (env : List (String × String)) : T → Option String
  | .value _ => some "word"
  | .name x => env.lookup x
  | .join l r => do
    if (← inferType env l)=="word" && (← inferType env r)=="word" then some "word" else none
  | .bind x v b => do inferType ((x,← inferType env v)::env) b
  | .same l r y n => do
    if (← inferType env l)!=(← inferType env r) || (← inferType env y)!=(← inferType env n) then none else inferType env y
def optimize : T → T
  | .join l r => let a:=optimize l; let b:=optimize r
                 match a,b with
                 | .value x,.value y => .value (x++y)
                 | _,_ => .join a b
  | t => t
abbrev Code := List (String × Word)
def emit : T → Option Code
  | .value w => some [("push",w)]
  | .join l r => return (← emit l)++(← emit r)++[("join",[])]
  | _ => none
def machine (code : Code) := do
  let mut stack : Language := []
  let mut trace : List Language := []
  for (op,v) in code do
    if op=="push" then stack:=stack++[v] else
      let right ← stack.getLast?
      let left ← stack.dropLast.getLast?
      stack:=stack.dropLast.dropLast++[left++right]
    trace:=trace++[stack]
  return (T.value (← stack.getLast?),trace)
set_option genInjectivity false in
inductive Cmd where | set (k : String) (v : T) | get (k : String) | raise (err : String)
  deriving DecidableEq
theorem Cmd.set.inj {a0 b0 : String} {a1 b1 : T} (h : Cmd.set a0 a1 = Cmd.set b0 b1) : a0 = b0 ∧ a1 = b1 := by cases h; exact ⟨rfl,rfl⟩
theorem Cmd.set.inj_iff {a0 b0 : String} {a1 b1 : T} : Cmd.set a0 a1 = Cmd.set b0 b1 ↔ a0 = b0 ∧ a1 = b1 := by
  refine ⟨Cmd.set.inj,?_⟩
  rintro ⟨h0,h1⟩
  cases h0
  cases h1
  rfl
theorem Cmd.get.inj {a0 b0 : String} (h : Cmd.get a0 = Cmd.get b0) : a0 = b0 := by cases h; exact rfl
theorem Cmd.get.inj_iff {a0 b0 : String} : Cmd.get a0 = Cmd.get b0 ↔ a0 = b0 := by
  refine ⟨Cmd.get.inj,?_⟩
  rintro h0
  cases h0
  rfl
theorem Cmd.raise.inj {a0 b0 : String} (h : Cmd.raise a0 = Cmd.raise b0) : a0 = b0 := by cases h; exact rfl
theorem Cmd.raise.inj_iff {a0 b0 : String} : Cmd.raise a0 = Cmd.raise b0 ↔ a0 = b0 := by
  refine ⟨Cmd.raise.inj,?_⟩
  rintro h0
  cases h0
  rfl
def effects (commands : List Cmd) (initial : T) : Option (Except String T × List (Cmd × List (String × T) × Except String T)) := do
  let mut store : List (String × T) := []
  let mut result : Except String T := .ok initial
  let mut trace : List (Cmd × List (String × T) × Except String T) := []
  for c in commands do
    match c with
    | .set k v => store:=(k,v)::store.filter (·.1 != k); result:=.ok v
    | .get k => result:=.ok (← store.lookup k)
    | .raise err => result:=.error err
    trace:=trace++[(c,store,result)]
    if result.isOk==false then break
  return (result,trace)
end SFT.MathematicsTranslation.SemanticsOperations
