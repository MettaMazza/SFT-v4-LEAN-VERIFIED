import SFT.Applications.FoldProse.Values

/-!
# FoldProse Layer 2: SFT-Native Type System & Program Schemas

Grounded in `SFT.Computation.TypeInterfaces` (exact product and sum forms):
- Primitive SFT types: `Count`, `Part`, `Ratio`, `Scalar`, `Bool`, `Text`.
- Compound types: `List of T`, named `Record` (product), named `Choice` (tagged sum).
- Explicit constructor matches and manual injectivity lemmas for strictly 0 axioms.
-/

namespace SFT.Applications.FoldProse.Types

open SFT.Applications.FoldProse.Values

set_option genInjectivity false in
inductive FType where
  | tCount : FType
  | tPart : FType
  | tRatio : FType
  | tScalar : FType
  | tBool : FType
  | tText : FType
  | tList : FType → FType
  | tRecord : String → FType
  | tChoice : String → FType

theorem FType.tList.inj {a b : FType} (h : FType.tList a = FType.tList b) : a = b := by
  cases h; rfl

theorem FType.tRecord.inj {a b : String} (h : FType.tRecord a = FType.tRecord b) : a = b := by
  cases h; rfl

theorem FType.tChoice.inj {a b : String} (h : FType.tChoice a = FType.tChoice b) : a = b := by
  cases h; rfl

def ftypeBeq : FType → FType → Bool
  | .tCount, .tCount => true
  | .tPart, .tPart => true
  | .tRatio, .tRatio => true
  | .tScalar, .tScalar => true
  | .tBool, .tBool => true
  | .tText, .tText => true
  | .tList a, .tList b => ftypeBeq a b
  | .tRecord a, .tRecord b => strEq a b
  | .tChoice a, .tChoice b => strEq a b
  | .tCount, .tPart => false
  | .tCount, .tRatio => false
  | .tCount, .tScalar => false
  | .tCount, .tBool => false
  | .tCount, .tText => false
  | .tCount, .tList _ => false
  | .tCount, .tRecord _ => false
  | .tCount, .tChoice _ => false
  | .tPart, .tCount => false
  | .tPart, .tRatio => false
  | .tPart, .tScalar => false
  | .tPart, .tBool => false
  | .tPart, .tText => false
  | .tPart, .tList _ => false
  | .tPart, .tRecord _ => false
  | .tPart, .tChoice _ => false
  | .tRatio, .tCount => false
  | .tRatio, .tPart => false
  | .tRatio, .tScalar => false
  | .tRatio, .tBool => false
  | .tRatio, .tText => false
  | .tRatio, .tList _ => false
  | .tRatio, .tRecord _ => false
  | .tRatio, .tChoice _ => false
  | .tScalar, .tCount => false
  | .tScalar, .tPart => false
  | .tScalar, .tRatio => false
  | .tScalar, .tBool => false
  | .tScalar, .tText => false
  | .tScalar, .tList _ => false
  | .tScalar, .tRecord _ => false
  | .tScalar, .tChoice _ => false
  | .tBool, .tCount => false
  | .tBool, .tPart => false
  | .tBool, .tRatio => false
  | .tBool, .tScalar => false
  | .tBool, .tText => false
  | .tBool, .tList _ => false
  | .tBool, .tRecord _ => false
  | .tBool, .tChoice _ => false
  | .tText, .tCount => false
  | .tText, .tPart => false
  | .tText, .tRatio => false
  | .tText, .tScalar => false
  | .tText, .tBool => false
  | .tText, .tList _ => false
  | .tText, .tRecord _ => false
  | .tText, .tChoice _ => false
  | .tList _, .tCount => false
  | .tList _, .tPart => false
  | .tList _, .tRatio => false
  | .tList _, .tScalar => false
  | .tList _, .tBool => false
  | .tList _, .tText => false
  | .tList _, .tRecord _ => false
  | .tList _, .tChoice _ => false
  | .tRecord _, .tCount => false
  | .tRecord _, .tPart => false
  | .tRecord _, .tRatio => false
  | .tRecord _, .tScalar => false
  | .tRecord _, .tBool => false
  | .tRecord _, .tText => false
  | .tRecord _, .tList _ => false
  | .tRecord _, .tChoice _ => false
  | .tChoice _, .tCount => false
  | .tChoice _, .tPart => false
  | .tChoice _, .tRatio => false
  | .tChoice _, .tScalar => false
  | .tChoice _, .tBool => false
  | .tChoice _, .tText => false
  | .tChoice _, .tList _ => false
  | .tChoice _, .tRecord _ => false

theorem strEq_refl (s : String) : strEq s s = true :=
  strEq_refl_val s

theorem ftypeBeq_refl (t : FType) : ftypeBeq t t = true := by
  induction t with
  | tCount => rfl
  | tPart => rfl
  | tRatio => rfl
  | tScalar => rfl
  | tBool => rfl
  | tText => rfl
  | tList inner ih => exact ih
  | tRecord name => exact strEq_refl name
  | tChoice name => exact strEq_refl name

def ftypeToProse : FType → String
  | .tCount => "Count"
  | .tPart => "Part"
  | .tRatio => "Ratio"
  | .tScalar => "Scalar"
  | .tBool => "Bool"
  | .tText => "Text"
  | .tList inner => strApp "List of " (ftypeToProse inner)
  | .tRecord name => name
  | .tChoice name => name

set_option genInjectivity false in
structure RecordDef where
  name : String
  fields : List (String × FType)

theorem RecordDef.mk.inj {n1 n2 : String} {f1 f2 : List (String × FType)}
    (h : RecordDef.mk n1 f1 = RecordDef.mk n2 f2) : n1 = n2 ∧ f1 = f2 := by
  cases h; exact ⟨rfl, rfl⟩

set_option genInjectivity false in
structure VariantDef where
  name : String
  payload : List (String × FType)

theorem VariantDef.mk.inj {n1 n2 : String} {p1 p2 : List (String × FType)}
    (h : VariantDef.mk n1 p1 = VariantDef.mk n2 p2) : n1 = n2 ∧ p1 = p2 := by
  cases h; exact ⟨rfl, rfl⟩

set_option genInjectivity false in
structure ChoiceDef where
  name : String
  variants : List VariantDef

theorem ChoiceDef.mk.inj {n1 n2 : String} {v1 v2 : List VariantDef}
    (h : ChoiceDef.mk n1 v1 = ChoiceDef.mk n2 v2) : n1 = n2 ∧ v1 = v2 := by
  cases h; exact ⟨rfl, rfl⟩

set_option genInjectivity false in
structure FnSig where
  name : String
  params : List (String × FType)
  retType : FType

theorem FnSig.mk.inj {n1 n2 : String} {p1 p2 : List (String × FType)} {r1 r2 : FType}
    (h : FnSig.mk n1 p1 r1 = FnSig.mk n2 p2 r2) : n1 = n2 ∧ p1 = p2 ∧ r1 = r2 := by
  cases h; exact ⟨rfl, rfl, rfl⟩

def lookupRecord : List RecordDef → String → Option RecordDef
  | [], _ => none
  | r :: rs, name => if strEq r.name name then some r else lookupRecord rs name

def lookupChoice : List ChoiceDef → String → Option ChoiceDef
  | [], _ => none
  | c :: cs, name => if strEq c.name name then some c else lookupChoice cs name

def lookupVariant : List VariantDef → String → Option VariantDef
  | [], _ => none
  | v :: vs, name => if strEq v.name name then some v else lookupVariant vs name

def lookupFieldType : List (String × FType) → String → Option FType
  | [], _ => none
  | (k, t) :: rest, name => if strEq k name then some t else lookupFieldType rest name

def lookupFnSig : List FnSig → String → Option FnSig
  | [], _ => none
  | f :: fs, name => if strEq f.name name then some f else lookupFnSig fs name

end SFT.Applications.FoldProse.Types
