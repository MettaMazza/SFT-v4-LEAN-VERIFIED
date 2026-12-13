import SFT.Host.Text
namespace SFT.Host
namespace Utf8Append

private theorem assoc {α : Type} (a b c : List α) : (a ++ b) ++ c = a ++ (b ++ c) := by
 induction a with
 | nil => rfl
 | cons x _ ih => exact congrArg (x :: ·) ih

private theorem encodeAppend (a b : List Char) :
    (a ++ b).flatMap String.utf8EncodeChar =
      a.flatMap String.utf8EncodeChar ++ b.flatMap String.utf8EncodeChar := by
 induction a with
 | nil => rfl
 | cons x _ ih =>
   exact (congrArg (String.utf8EncodeChar x ++ ·) ih).trans (assoc _ _ _).symm

private theorem bytesLoop (bs : List UInt8) (acc : ByteArray) :
    (List.toByteArray.loop bs acc).data.toList = acc.data.toList ++ bs := by
 have appendNil (a : List UInt8) : a = a ++ [] := by
  induction a with
  | nil => rfl
  | cons x _ ih => exact congrArg (x :: ·) ih
 have concatAppend (a : List UInt8) (x : UInt8) (xs : List UInt8) :
     a.concat x ++ xs = a ++ x :: xs := by
  induction a with
  | nil => rfl
  | cons y _ ih => exact congrArg (y :: ·) ih
 induction bs generalizing acc with
 | nil => exact appendNil _
 | cons x xs ih => exact (ih (acc.push x)).trans (concatAppend _ x xs)

private theorem validAppend (a b : String) : (a.toByteArray ++ b.toByteArray).IsValidUTF8 := by
 obtain ⟨xs,hx⟩ := a.isValidUTF8
 obtain ⟨ys,hy⟩ := b.isValidUTF8
 refine .intro (xs ++ ys) ?_
 rw [hx,hy]
 apply congrArg (fun bs : List UInt8 => ByteArray.mk (Array.mk bs))
 change (xs.utf8Encode.data.toList ++ ys.utf8Encode.data.toList) = (xs ++ ys).utf8Encode.data.toList
 rw [show xs.utf8Encode.data.toList = xs.flatMap String.utf8EncodeChar from bytesLoop _ ByteArray.empty,
     show ys.utf8Encode.data.toList = ys.flatMap String.utf8EncodeChar from bytesLoop _ ByteArray.empty]
 exact (encodeAppend xs ys).symm.trans (bytesLoop _ ByteArray.empty).symm

def append (a b : String) : String := .ofByteArray (a.toByteArray ++ b.toByteArray) (validAppend a b)

open Text
set_option maxRecDepth 4096
private theorem octetBelow (k : Nat) (hk : k < 256) : (UInt8.ofNat k).toNat = k := by
 change k%256 = k
 cases k with
 | zero => rfl
 | succ k =>
   change (if 256 ≤ k+1 then _ else k+1) = k+1
   exact ite_eq_right (Nat.not_le_of_gt hk)
private theorem lowerBound (k base : Nat) : base ≤ k+base := Nat.le_add_left _ _
private def unit (c : Char) := (decode 1 (String.utf8EncodeChar c)).headD default
private theorem prefixHead {p : List UInt8} {v : Char}
    (h : ∀ (bs : List UInt8) (fuel : Nat), decode (fuel+1) (p ++ bs) = v :: decode fuel bs)
    (h0 : decode 1 p = v :: decode 0 []) (bs : List UInt8) (fuel : Nat) :
    decode (fuel+1) (p ++ bs) = (decode 1 p).headD default :: decode fuel bs := by
  have first : (decode 1 p).headD default = v := congrArg (fun l : List Char => l.headD default) h0
  exact (h bs fuel).trans (congrArg (· :: decode fuel bs) first.symm)

private theorem step1 (x : UInt8) (h0 : x.toNat < 128) (bs : List UInt8) (fuel : Nat) :
    decode (fuel+1) (x :: bs) = Char.ofNat x.toNat :: decode fuel bs := by
  exact ((congrFun (decode.eq_2 fuel) (x :: bs)).trans (ite_eq_left h0))
private theorem prefix1 (x : UInt8) (h0 : x.toNat < 128) (bs : List UInt8) (fuel : Nat) :
    decode (fuel+1) ([x] ++ bs) = (decode 1 [x]).headD default :: decode fuel bs := by
  exact prefixHead (step1 x h0) (step1 x h0 [] 0) bs fuel
private theorem step2 (x y : UInt8) (h0 : ¬ x.toNat < 128) (h1 : x.toNat < 224) (bs : List UInt8) (fuel : Nat) :
    decode (fuel+1) (x :: y :: bs) = Char.ofNat ((x.toNat-192)*64 + (y.toNat-128)) :: decode fuel bs := by
  exact (((congrFun (decode.eq_2 fuel) (x :: y :: bs)).trans (ite_eq_right h0)).trans (ite_eq_left h1))
private theorem prefix2 (x y : UInt8) (h0 : ¬ x.toNat < 128) (h1 : x.toNat < 224) (bs : List UInt8) (fuel : Nat) :
    decode (fuel+1) ([x, y] ++ bs) = (decode 1 [x, y]).headD default :: decode fuel bs := by
  exact prefixHead (step2 x y h0 h1) (step2 x y h0 h1 [] 0) bs fuel
private theorem step3 (x y z : UInt8) (h0 : ¬ x.toNat < 128) (h1 : ¬ x.toNat < 224) (h2 : x.toNat < 240) (bs : List UInt8) (fuel : Nat) :
    decode (fuel+1) (x :: y :: z :: bs) = Char.ofNat ((x.toNat-224)*4096 + (y.toNat-128)*64 + (z.toNat-128)) :: decode fuel bs := by
  exact ((((congrFun (decode.eq_2 fuel) (x :: y :: z :: bs)).trans (ite_eq_right h0)).trans (ite_eq_right h1)).trans (ite_eq_left h2))
private theorem prefix3 (x y z : UInt8) (h0 : ¬ x.toNat < 128) (h1 : ¬ x.toNat < 224) (h2 : x.toNat < 240) (bs : List UInt8) (fuel : Nat) :
    decode (fuel+1) ([x, y, z] ++ bs) = (decode 1 [x, y, z]).headD default :: decode fuel bs := by
  exact prefixHead (step3 x y z h0 h1 h2) (step3 x y z h0 h1 h2 [] 0) bs fuel
private theorem step4 (x y z w : UInt8) (h0 : ¬ x.toNat < 128) (h1 : ¬ x.toNat < 224) (h2 : ¬ x.toNat < 240) (bs : List UInt8) (fuel : Nat) :
    decode (fuel+1) (x :: y :: z :: w :: bs) = Char.ofNat ((x.toNat-240)*262144 + (y.toNat-128)*4096 + (z.toNat-128)*64 + (w.toNat-128)) :: decode fuel bs := by
  exact ((((congrFun (decode.eq_2 fuel) (x :: y :: z :: w :: bs)).trans (ite_eq_right h0)).trans (ite_eq_right h1)).trans (ite_eq_right h2))
private theorem prefix4 (x y z w : UInt8) (h0 : ¬ x.toNat < 128) (h1 : ¬ x.toNat < 224) (h2 : ¬ x.toNat < 240) (bs : List UInt8) (fuel : Nat) :
    decode (fuel+1) ([x, y, z, w] ++ bs) = (decode 1 [x, y, z, w]).headD default :: decode fuel bs := by
  exact prefixHead (step4 x y z w h0 h1 h2) (step4 x y z w h0 h1 h2 [] 0) bs fuel
private theorem byteStep (c : Char) (bs : List UInt8) (fuel : Nat) :
 decode (fuel+1) (String.utf8EncodeChar c ++ bs) = unit c :: decode fuel bs := by
 let n := c.val.toNat
 unfold unit String.utf8EncodeChar
 change decode _ ((if n ≤ 127 then _ else if n ≤ 2047 then _ else if n ≤ 65535 then _ else _) ++ bs) = (decode 1 (if n ≤ 127 then _ else if n ≤ 2047 then _ else if n ≤ 65535 then _ else _)).headD default :: decode fuel bs
 by_cases a : n ≤ 127
 · rw [ite_eq_left a]
   apply prefix1
   rw [octetBelow n (Nat.lt_trans (Nat.lt_succ_of_le a) (by decide : 128 < 256))]
   exact Nat.lt_succ_of_le a
 · by_cases b : n ≤ 2047
   · rw [ite_eq_right a, ite_eq_left b]
     apply prefix2
     all_goals rw [octetBelow _ (Nat.lt_trans (Nat.add_lt_add_right (Nat.mod_lt _ (by decide : 0 < 32)) 192) (by decide : 224 < 256))]
     · exact Nat.not_lt_of_ge (Nat.le_trans (by decide : 128 ≤ 192) (lowerBound _ _))
     · exact Nat.add_lt_add_right (Nat.mod_lt _ (by decide)) _
   · by_cases d : n ≤ 65535
     · rw [ite_eq_right a, ite_eq_right b, ite_eq_left d]
       apply prefix3
       all_goals rw [octetBelow _ (Nat.lt_trans (Nat.add_lt_add_right (Nat.mod_lt _ (by decide : 0 < 16)) 224) (by decide : 240 < 256))]
       · exact Nat.not_lt_of_ge (Nat.le_trans (by decide : 128 ≤ 224) (lowerBound _ _))
       · exact Nat.not_lt_of_ge (lowerBound _ _)
       · exact Nat.add_lt_add_right (Nat.mod_lt _ (by decide)) _
     · rw [ite_eq_right a, ite_eq_right b, ite_eq_right d]
       apply prefix4
       all_goals rw [octetBelow _ (Nat.lt_trans (Nat.add_lt_add_right (Nat.mod_lt _ (by decide : 0 < 8)) 240) (by decide : 248 < 256))]
       · exact Nat.not_lt_of_ge (Nat.le_trans (by decide : 128 ≤ 240) (lowerBound _ _))
       · exact Nat.not_lt_of_ge (Nat.le_trans (by decide : 224 ≤ 240) (lowerBound _ _))
       · exact Nat.not_lt_of_ge (lowerBound _ _)
private theorem flatCons {α β : Type} (c : α) (cs : List α) (f : α → List β) : (c :: cs).flatMap f = f c ++ cs.flatMap f := rfl
private theorem decodeUnits (cs : List Char) (fuel : Nat) (h : cs.length ≤ fuel) :
    decode fuel (cs.flatMap String.utf8EncodeChar) = cs.map unit := by
 induction cs generalizing fuel with
 | nil => cases fuel <;> rfl
 | cons c cs ih =>
   cases fuel with
   | zero => exact False.elim (Nat.not_succ_le_zero _ h)
   | succ fuel =>
     rw [flatCons, byteStep, ih fuel (Nat.le_of_succ_le_succ h)]
     rfl

private theorem lengthAppend {α : Type} (xs ys : List α) :
    (xs ++ ys).length = xs.length + ys.length := by
 induction xs with
 | nil => exact (Nat.zero_add _).symm
 | cons _ xs ih => exact (congrArg Nat.succ ih).trans (Nat.succ_add _ _).symm

private theorem byteCount (cs : List Char) :
 cs.length ≤ (cs.flatMap String.utf8EncodeChar).length := by
 induction cs with
 | nil => exact Nat.le_refl _
 | cons c cs ih =>
   rw [flatCons, lengthAppend]
   have hn : 1 ≤ (String.utf8EncodeChar c).length := by
     unfold String.utf8EncodeChar
     dsimp only
     split <;> (try split) <;> (try split) <;> exact Nat.succ_le_succ (Nat.zero_le _)
   have h := Nat.add_le_add hn ih
   rw [Nat.succ_add, Nat.zero_add] at h
   exact h

private theorem fromEncoded (s : String) (cs : List Char)
 (h : s.toUTF8.data.toList = cs.flatMap String.utf8EncodeChar) :
 chars s = cs.map unit := by
 change decode s.toUTF8.data.toList.length s.toUTF8.data.toList = _
 rw [h]
 exact decodeUnits _ _ (byteCount _)

theorem charsAppend (a b : String) :
    Text.chars (append a b) = Text.chars a ++ Text.chars b := by
 obtain ⟨xs,hx⟩ := a.isValidUTF8
 obtain ⟨ys,hy⟩ := b.isValidUTF8
 have asBytes (s : String) (cs : List Char) (h : s.toByteArray = cs.utf8Encode) :
     s.toUTF8.data.toList = cs.flatMap String.utf8EncodeChar :=
   (congrArg (fun bs : ByteArray => bs.data.toList) h).trans (bytesLoop _ ByteArray.empty)
 have ax := asBytes a xs hx
 have bys := asBytes b ys hy
 have ab : (append a b).toUTF8.data.toList = (xs ++ ys).flatMap String.utf8EncodeChar := by
   change a.toUTF8.data.toList ++ b.toUTF8.data.toList = _
   rw [ax,bys,encodeAppend]
 rw [fromEncoded _ _ ab,fromEncoded _ _ ax,fromEncoded _ _ bys]
 have mapApp (us vs : List Char) : (us ++ vs).map unit = us.map unit ++ vs.map unit := by
   induction us with
   | nil => rfl
   | cons c _ ih => exact congrArg (_ :: ·) ih
 exact mapApp xs ys

#print axioms charsAppend
end Utf8Append
end SFT.Host
#print axioms SFT.Host.Utf8Append.append
