import SFT.Host.ListIndex
import SFT.MathematicsTranslation.RepresentationObservations
import SFT.Host.RationalArithmetic
open scoped SFT.Host.RationalArithmetic

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.SignalSamples
abbrev Rows := List (Nat × Rat)
abbrev Word := List String
def signal (xs : Rows) : Except String Rows :=
 if xs.map Prod.fst != List.range' 1 xs.length then .error "signal positions must be complete successors" else .ok xs
def sample (xs : Rows) (ps : List Nat) : Except String Rows :=
 if ps.length != ps.eraseDups.length || ps.any (fun p => p<1 || p>xs.length) then .error "sample positions must be retained and in support"
 else .ok (ps.map fun p => (SFT.Host.ListIndex.get! xs (p-1)))
def alternating (seed : Word) (width : Nat) := (List.range width).map fun i => (SFT.Host.ListIndex.get! seed (i%seed.length))
def quantize (v : Rat) (cs : List (String × List Rat)) : Except String String :=
 match cs.filterMap (fun (name,vs) => if vs.contains v then some name else none) with
 | [k] => .ok k
 | _ => .error "quantizer must partition the declared support"
def errorRecord (s r : Rat) := (if s≥r then "held" else "opposed",if s≥r then s-r else r-s)
def label (b : Bool) := if b then "R" else "L"
def xorTransform (w : Word) : Except String Word :=
 match w with
 | [a,b] => if [a,b].all (["L","R"] : Word).contains then .ok [label (a=="R"),label ((a=="R")!=(b=="R"))] else .error "transform support is two labels at two positions"
 | _ => .error "transform support is two labels at two positions"
def xorInverse (w : Word) := match w with
 | [a,c] => [label (a=="R"),label ((a=="R")!=(c=="R"))]
 | _ => []
def rows : Rows := [(1,1/4),(2,2/4),(3,3/4),(4,4/4)]
def exactRows : Rows := [(1,1/4),(2,1/2),(3,3/4),(4,1)]
def oddRows : Rows := [(1,1/4),(3,3/4)]
def left : Rows := [(1,1/4),(2,1/2),(3,3/4)]
def right : Rows := [(1,1/4),(2,1),(3,3/4)]
def amplitudes : List Rat := [1/4,1/2,3/4,1]
def classes : List (String × List Rat) := [("low",[1/4,2/4]),("high",[3/4,4/4])]
def words := Representation.words ["L","R"] 2
def roundTrip (w : Word) := ((xorTransform w).toOption.map xorInverse) == some w
def joint (w : Word) := w.zipIdx.map fun (v,i) => (i+1,v,if i==0 || v==(SFT.Host.ListIndex.get! w (i-1)) then "same" else "change")
def jointExpected := [(1,"L","same"),(2,"L","same"),(3,"R","change"),(4,"L","change")]
def spatial := ([1,2] : List Nat).flatMap fun a => [1,2,3].map fun b => (a,b)
set_option genInjectivity false in
inductive Provenance where | source (name : String) | sampleAt (positions : List Nat) | labels (values : Word)

theorem _root_.SFT.MathematicsTranslation.SignalSamples.Provenance.source.inj : ∀ {name name_1 : String},
  SFT.MathematicsTranslation.SignalSamples.Provenance.source name =
      SFT.MathematicsTranslation.SignalSamples.Provenance.source name_1 →
    name = name_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.MathematicsTranslation.SignalSamples.Provenance.source.inj_iff : ∀ (name name_1 : String),
  SFT.MathematicsTranslation.SignalSamples.Provenance.source name =
      SFT.MathematicsTranslation.SignalSamples.Provenance.source name_1 ↔
    name = name_1 := by
  intros
  constructor
  · exact SFT.MathematicsTranslation.SignalSamples.Provenance.source.inj
  · rintro rfl
    rfl

theorem _root_.SFT.MathematicsTranslation.SignalSamples.Provenance.sampleAt.inj : ∀ {positions positions_1 : List Nat},
  SFT.MathematicsTranslation.SignalSamples.Provenance.sampleAt positions =
      SFT.MathematicsTranslation.SignalSamples.Provenance.sampleAt positions_1 →
    positions = positions_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.MathematicsTranslation.SignalSamples.Provenance.sampleAt.inj_iff : ∀ (positions positions_1 : List Nat),
  SFT.MathematicsTranslation.SignalSamples.Provenance.sampleAt positions =
      SFT.MathematicsTranslation.SignalSamples.Provenance.sampleAt positions_1 ↔
    positions = positions_1 := by
  intros
  constructor
  · exact SFT.MathematicsTranslation.SignalSamples.Provenance.sampleAt.inj
  · rintro rfl
    rfl

theorem _root_.SFT.MathematicsTranslation.SignalSamples.Provenance.labels.inj : ∀ {values values_1 : SFT.MathematicsTranslation.SignalSamples.Word},
  SFT.MathematicsTranslation.SignalSamples.Provenance.labels values =
      SFT.MathematicsTranslation.SignalSamples.Provenance.labels values_1 →
    values = values_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.MathematicsTranslation.SignalSamples.Provenance.labels.inj_iff : ∀ (values values_1 : SFT.MathematicsTranslation.SignalSamples.Word),
  SFT.MathematicsTranslation.SignalSamples.Provenance.labels values =
      SFT.MathematicsTranslation.SignalSamples.Provenance.labels values_1 ↔
    values = values_1 := by
  intros
  constructor
  · exact SFT.MathematicsTranslation.SignalSamples.Provenance.labels.inj
  · rintro rfl
    rfl
def provenance : List (String × Provenance) := [("capture",.source "sensor-A"),("sample",.sampleAt [1,3]),("quantize",.labels ["low","high"])]
def observation : Nat → Bool
 | 1 => (signal rows).toOption == some exactRows
 | 2 => rows.map Prod.fst == [1,2,3,4] && rows.map Prod.snd == amplitudes
 | 3 => (sample rows [1,3]).toOption == some oddRows
 | 4 => (words.map (alternating · 6)).all fun form => alternating (form.take 2) 6 == form
 | 5 => (sample left [1,3]).toOption == (sample right [1,3]).toOption
 | 6 => (rows.mapM (fun (item : Nat × Rat) => quantize item.2 classes)).toOption == some ["low","low","high","high"]
 | 7 => errorRecord (3/8) (1/2) == ("opposed",1/8) && errorRecord (5/8) (1/2) == ("held",1/8)
 | 8 => ((sample rows [1,2,3,4]).bind signal).toOption == some rows
 | 9 => ([1,2,3,4] : List Rat).map (· / 4) == amplitudes
 | 10 => words.all roundTrip && (words.map (fun w => (xorTransform w).toOption)).eraseDups.length == 4
 | 11 => joint ["L","L","R","L"] == jointExpected
 | 12 => spatial == [(1,1),(1,2),(1,3),(2,1),(2,2),(2,3)]
 | 13 => provenance.map Prod.fst == ["capture","sample","quantize"]
 | 14 => (List.range' 1 14).length == 14 && rows.length == 4 && words.all roundTrip
 | _ => false
end SFT.MathematicsTranslation.SignalSamples
