import SFT.Physics.QuantumSupportJoint
namespace SFT.Physics.QuantumSupportJointThreeFiveProof
open QuantumSupportJoint QuantumSupportWalsh QuantumSupportPreparation
set_option maxRecDepth 1000000
set_option maxHeartbeats 100000000

private abbrev Counts := Nat × Nat × Bool × Bool
section
variable (left right : List String)
private def cells := left.flatMap (fun a => right.map (fun b => (a,b)))
private def reversedRight := right.zip right.reverse
private def reverseLabel (pairs : List (String × String)) (label : String) : String :=
 match pairs.find? (fun p => p.1==label) with
 | some p => p.2
 | none => label
private def checkRow (index : Nat) : Counts → List Joint → Except String Counts :=
 (fun (factorable,nonfactorable,projections,remote) support => do
    let factorableHere ← isFactorableJoint support
    let lc := left.map (fun label => (support.filter (fun row => row.1==label)).length)
    let rc := right.map (fun label => (support.filter (fun row => row.2==label)).length)
    let relabelled := support.map (fun (a,b) => (a,reverseLabel (reversedRight right) b))
    let relabelledLeft := left.map (fun label => (relabelled.filter (fun row => row.1==label)).length)
    pure (factorable+if factorableHere then 1 else 0,
     nonfactorable+if factorableHere then 0 else 1,
     projections && lc.foldl Nat.add 0==index+1 && rc.foldl Nat.add 0==index+1,
     remote && lc==relabelledLeft))

private def checkSize : Counts → Nat → Except String Counts :=
 fun (f,n,p,r) i => (combinations (i+1) (cells left right)).foldlM (checkRow left right i) (f,n,p,r)

private theorem join {α : Type} (step : Counts → α → Except String Counts)
    (xs : List α) (n : Nat) (start mid finish : Counts)
    (first : (xs.take n).foldlM step start = .ok mid)
    (last : (xs.drop n).foldlM step mid = .ok finish) :
    xs.foldlM step start = .ok finish := by
  induction n generalizing xs start with
  | zero => cases Except.ok.inj first; exact last
  | succ n ih =>
    cases xs with
    | nil => cases Except.ok.inj first; exact last
    | cons x xs =>
      change (step start x >>= fun z => (xs.take n).foldlM step z) = Except.ok mid at first
      change (step start x >>= fun z => xs.foldlM step z) = Except.ok finish
      cases h : step start x with
      | error e => rw [h] at first; cases first
      | ok z => rw [h] at first; exact ih xs z first last

private def finish : Counts → Except String JointCensus :=
 fun (factorable,nonfactorable,projections,remote) => do
  let expected := (2^left.length-1)*(2^right.length-1)
  let full ← isFactorableJoint (cells left right)
  pure ⟨left.length,right.length,(cells left right).length,2^(cells left right).length-1,factorable,nonfactorable,expected,
    factorable==expected && factorable+nonfactorable==2^(cells left right).length-1,full,projections,remote⟩

end
private def left : List String := ["left-1","left-2","left-3"]
private def right : List String := ["right-1","right-2","right-3","right-4","right-5"]
private theorem reduceLabels (l r : List String) (hl : labels "left" (.integer 3) = .ok l) (hr : labels "right" (.integer 5) = .ok r) :
 jointSubsetCensus (.integer 3) (.integer 5) =
 ((List.range (cells l r).length).foldlM (checkSize l r) (0,0,true,true) >>= finish l r) := by
  unfold jointSubsetCensus
  rw [hl,hr]
  rfl
private theorem assembled (h : (List.range 15).foldlM (checkSize left right) (0,0,true,true) = .ok (217,32550,true,true)) :
    jointSubsetCensus (.integer 3) (.integer 5) =
    .ok ⟨3,5,15,32767,217,32550,217,true,true,true,true⟩ := by
  rw [reduceLabels left right rfl rfl]
  rw [show (cells left right).length = 15 from rfl]
  rw [h]
  rfl
private theorem push {α : Type} (step : Counts → α → Except String Counts) (x : α) (xs : List α)
    (start mid last : Counts) (head : step start x = .ok mid) (tail : xs.foldlM step mid = .ok last) :
    (x::xs).foldlM step start = .ok last := by
  change (step start x >>= fun z => xs.foldlM step z) = _
  rw [head]
  exact tail
private theorem chunk_14_0 : (((combinations 15 (cells left right)).drop 0).take 256).foldlM (checkRow left right 14) (216,32550,true,true) = .ok (217,32550,true,true) := rfl
private theorem rest_chunk_14_0 : ((combinations 15 (cells left right)).drop 0).foldlM (checkRow left right 14) (216,32550,true,true) = .ok (217,32550,true,true) :=
  join (checkRow left right 14) ((combinations 15 (cells left right)).drop 0) 256 (216,32550,true,true) (217,32550,true,true) (217,32550,true,true) chunk_14_0 rfl
private theorem outer_14 : [14].foldlM (checkSize left right) (216,32550,true,true) = .ok (217,32550,true,true) :=
  push (checkSize left right) 14 [] (216,32550,true,true) (217,32550,true,true) (217,32550,true,true) rest_chunk_14_0 rfl
private theorem chunk_13_0 : (((combinations 14 (cells left right)).drop 0).take 256).foldlM (checkRow left right 13) (216,32535,true,true) = .ok (216,32550,true,true) := rfl
private theorem rest_chunk_13_0 : ((combinations 14 (cells left right)).drop 0).foldlM (checkRow left right 13) (216,32535,true,true) = .ok (216,32550,true,true) :=
  join (checkRow left right 13) ((combinations 14 (cells left right)).drop 0) 256 (216,32535,true,true) (216,32550,true,true) (216,32550,true,true) chunk_13_0 rfl
private theorem outer_13 : [13, 14].foldlM (checkSize left right) (216,32535,true,true) = .ok (217,32550,true,true) :=
  push (checkSize left right) 13 [14] (216,32535,true,true) (216,32550,true,true) (217,32550,true,true) rest_chunk_13_0 outer_14
private theorem chunk_12_0 : (((combinations 13 (cells left right)).drop 0).take 256).foldlM (checkRow left right 12) (216,32430,true,true) = .ok (216,32535,true,true) := rfl
private theorem rest_chunk_12_0 : ((combinations 13 (cells left right)).drop 0).foldlM (checkRow left right 12) (216,32430,true,true) = .ok (216,32535,true,true) :=
  join (checkRow left right 12) ((combinations 13 (cells left right)).drop 0) 256 (216,32430,true,true) (216,32535,true,true) (216,32535,true,true) chunk_12_0 rfl
private theorem outer_12 : [12, 13, 14].foldlM (checkSize left right) (216,32430,true,true) = .ok (217,32550,true,true) :=
  push (checkSize left right) 12 [13, 14] (216,32430,true,true) (216,32535,true,true) (217,32550,true,true) rest_chunk_12_0 outer_13
private theorem chunk_11_256 : (((combinations 12 (cells left right)).drop 256).take 256).foldlM (checkRow left right 11) (214,32233,true,true) = .ok (216,32430,true,true) := rfl
private theorem rest_chunk_11_256 : ((combinations 12 (cells left right)).drop 256).foldlM (checkRow left right 11) (214,32233,true,true) = .ok (216,32430,true,true) :=
  join (checkRow left right 11) ((combinations 12 (cells left right)).drop 256) 256 (214,32233,true,true) (216,32430,true,true) (216,32430,true,true) chunk_11_256 rfl
private theorem chunk_11_0 : (((combinations 12 (cells left right)).drop 0).take 256).foldlM (checkRow left right 11) (211,31980,true,true) = .ok (214,32233,true,true) := rfl
private theorem rest_chunk_11_0 : ((combinations 12 (cells left right)).drop 0).foldlM (checkRow left right 11) (211,31980,true,true) = .ok (216,32430,true,true) :=
  join (checkRow left right 11) ((combinations 12 (cells left right)).drop 0) 256 (211,31980,true,true) (214,32233,true,true) (216,32430,true,true) chunk_11_0 rest_chunk_11_256
private theorem outer_11 : [11, 12, 13, 14].foldlM (checkSize left right) (211,31980,true,true) = .ok (217,32550,true,true) :=
  push (checkSize left right) 11 [12, 13, 14] (211,31980,true,true) (216,32430,true,true) (217,32550,true,true) rest_chunk_11_0 outer_12
private theorem chunk_10_1280 : (((combinations 11 (cells left right)).drop 1280).take 256).foldlM (checkRow left right 10) (211,31895,true,true) = .ok (211,31980,true,true) := rfl
private theorem rest_chunk_10_1280 : ((combinations 11 (cells left right)).drop 1280).foldlM (checkRow left right 10) (211,31895,true,true) = .ok (211,31980,true,true) :=
  join (checkRow left right 10) ((combinations 11 (cells left right)).drop 1280) 256 (211,31895,true,true) (211,31980,true,true) (211,31980,true,true) chunk_10_1280 rfl
private theorem chunk_10_1024 : (((combinations 11 (cells left right)).drop 1024).take 256).foldlM (checkRow left right 10) (211,31639,true,true) = .ok (211,31895,true,true) := rfl
private theorem rest_chunk_10_1024 : ((combinations 11 (cells left right)).drop 1024).foldlM (checkRow left right 10) (211,31639,true,true) = .ok (211,31980,true,true) :=
  join (checkRow left right 10) ((combinations 11 (cells left right)).drop 1024) 256 (211,31639,true,true) (211,31895,true,true) (211,31980,true,true) chunk_10_1024 rest_chunk_10_1280
private theorem chunk_10_768 : (((combinations 11 (cells left right)).drop 768).take 256).foldlM (checkRow left right 10) (211,31383,true,true) = .ok (211,31639,true,true) := rfl
private theorem rest_chunk_10_768 : ((combinations 11 (cells left right)).drop 768).foldlM (checkRow left right 10) (211,31383,true,true) = .ok (211,31980,true,true) :=
  join (checkRow left right 10) ((combinations 11 (cells left right)).drop 768) 256 (211,31383,true,true) (211,31639,true,true) (211,31980,true,true) chunk_10_768 rest_chunk_10_1024
private theorem chunk_10_512 : (((combinations 11 (cells left right)).drop 512).take 256).foldlM (checkRow left right 10) (211,31127,true,true) = .ok (211,31383,true,true) := rfl
private theorem rest_chunk_10_512 : ((combinations 11 (cells left right)).drop 512).foldlM (checkRow left right 10) (211,31127,true,true) = .ok (211,31980,true,true) :=
  join (checkRow left right 10) ((combinations 11 (cells left right)).drop 512) 256 (211,31127,true,true) (211,31383,true,true) (211,31980,true,true) chunk_10_512 rest_chunk_10_768
private theorem chunk_10_256 : (((combinations 11 (cells left right)).drop 256).take 256).foldlM (checkRow left right 10) (211,30871,true,true) = .ok (211,31127,true,true) := rfl
private theorem rest_chunk_10_256 : ((combinations 11 (cells left right)).drop 256).foldlM (checkRow left right 10) (211,30871,true,true) = .ok (211,31980,true,true) :=
  join (checkRow left right 10) ((combinations 11 (cells left right)).drop 256) 256 (211,30871,true,true) (211,31127,true,true) (211,31980,true,true) chunk_10_256 rest_chunk_10_512
private theorem chunk_10_0 : (((combinations 11 (cells left right)).drop 0).take 256).foldlM (checkRow left right 10) (211,30615,true,true) = .ok (211,30871,true,true) := rfl
private theorem rest_chunk_10_0 : ((combinations 11 (cells left right)).drop 0).foldlM (checkRow left right 10) (211,30615,true,true) = .ok (211,31980,true,true) :=
  join (checkRow left right 10) ((combinations 11 (cells left right)).drop 0) 256 (211,30615,true,true) (211,30871,true,true) (211,31980,true,true) chunk_10_0 rest_chunk_10_256
private theorem outer_10 : [10, 11, 12, 13, 14].foldlM (checkSize left right) (211,30615,true,true) = .ok (217,32550,true,true) :=
  push (checkSize left right) 10 [11, 12, 13, 14] (211,30615,true,true) (211,31980,true,true) (217,32550,true,true) rest_chunk_10_0 outer_11
private theorem chunk_9_2816 : (((combinations 10 (cells left right)).drop 2816).take 256).foldlM (checkRow left right 9) (210,30429,true,true) = .ok (211,30615,true,true) := rfl
private theorem rest_chunk_9_2816 : ((combinations 10 (cells left right)).drop 2816).foldlM (checkRow left right 9) (210,30429,true,true) = .ok (211,30615,true,true) :=
  join (checkRow left right 9) ((combinations 10 (cells left right)).drop 2816) 256 (210,30429,true,true) (211,30615,true,true) (211,30615,true,true) chunk_9_2816 rfl
private theorem chunk_9_2560 : (((combinations 10 (cells left right)).drop 2560).take 256).foldlM (checkRow left right 9) (210,30173,true,true) = .ok (210,30429,true,true) := rfl
private theorem rest_chunk_9_2560 : ((combinations 10 (cells left right)).drop 2560).foldlM (checkRow left right 9) (210,30173,true,true) = .ok (211,30615,true,true) :=
  join (checkRow left right 9) ((combinations 10 (cells left right)).drop 2560) 256 (210,30173,true,true) (210,30429,true,true) (211,30615,true,true) chunk_9_2560 rest_chunk_9_2816
private theorem chunk_9_2304 : (((combinations 10 (cells left right)).drop 2304).take 256).foldlM (checkRow left right 9) (210,29917,true,true) = .ok (210,30173,true,true) := rfl
private theorem rest_chunk_9_2304 : ((combinations 10 (cells left right)).drop 2304).foldlM (checkRow left right 9) (210,29917,true,true) = .ok (211,30615,true,true) :=
  join (checkRow left right 9) ((combinations 10 (cells left right)).drop 2304) 256 (210,29917,true,true) (210,30173,true,true) (211,30615,true,true) chunk_9_2304 rest_chunk_9_2560
private theorem chunk_9_2048 : (((combinations 10 (cells left right)).drop 2048).take 256).foldlM (checkRow left right 9) (210,29661,true,true) = .ok (210,29917,true,true) := rfl
private theorem rest_chunk_9_2048 : ((combinations 10 (cells left right)).drop 2048).foldlM (checkRow left right 9) (210,29661,true,true) = .ok (211,30615,true,true) :=
  join (checkRow left right 9) ((combinations 10 (cells left right)).drop 2048) 256 (210,29661,true,true) (210,29917,true,true) (211,30615,true,true) chunk_9_2048 rest_chunk_9_2304
private theorem chunk_9_1792 : (((combinations 10 (cells left right)).drop 1792).take 256).foldlM (checkRow left right 9) (210,29405,true,true) = .ok (210,29661,true,true) := rfl
private theorem rest_chunk_9_1792 : ((combinations 10 (cells left right)).drop 1792).foldlM (checkRow left right 9) (210,29405,true,true) = .ok (211,30615,true,true) :=
  join (checkRow left right 9) ((combinations 10 (cells left right)).drop 1792) 256 (210,29405,true,true) (210,29661,true,true) (211,30615,true,true) chunk_9_1792 rest_chunk_9_2048
private theorem chunk_9_1536 : (((combinations 10 (cells left right)).drop 1536).take 256).foldlM (checkRow left right 9) (210,29149,true,true) = .ok (210,29405,true,true) := rfl
private theorem rest_chunk_9_1536 : ((combinations 10 (cells left right)).drop 1536).foldlM (checkRow left right 9) (210,29149,true,true) = .ok (211,30615,true,true) :=
  join (checkRow left right 9) ((combinations 10 (cells left right)).drop 1536) 256 (210,29149,true,true) (210,29405,true,true) (211,30615,true,true) chunk_9_1536 rest_chunk_9_1792
private theorem chunk_9_1280 : (((combinations 10 (cells left right)).drop 1280).take 256).foldlM (checkRow left right 9) (210,28893,true,true) = .ok (210,29149,true,true) := rfl
private theorem rest_chunk_9_1280 : ((combinations 10 (cells left right)).drop 1280).foldlM (checkRow left right 9) (210,28893,true,true) = .ok (211,30615,true,true) :=
  join (checkRow left right 9) ((combinations 10 (cells left right)).drop 1280) 256 (210,28893,true,true) (210,29149,true,true) (211,30615,true,true) chunk_9_1280 rest_chunk_9_1536
private theorem chunk_9_1024 : (((combinations 10 (cells left right)).drop 1024).take 256).foldlM (checkRow left right 9) (210,28637,true,true) = .ok (210,28893,true,true) := rfl
private theorem rest_chunk_9_1024 : ((combinations 10 (cells left right)).drop 1024).foldlM (checkRow left right 9) (210,28637,true,true) = .ok (211,30615,true,true) :=
  join (checkRow left right 9) ((combinations 10 (cells left right)).drop 1024) 256 (210,28637,true,true) (210,28893,true,true) (211,30615,true,true) chunk_9_1024 rest_chunk_9_1280
private theorem chunk_9_768 : (((combinations 10 (cells left right)).drop 768).take 256).foldlM (checkRow left right 9) (210,28381,true,true) = .ok (210,28637,true,true) := rfl
private theorem rest_chunk_9_768 : ((combinations 10 (cells left right)).drop 768).foldlM (checkRow left right 9) (210,28381,true,true) = .ok (211,30615,true,true) :=
  join (checkRow left right 9) ((combinations 10 (cells left right)).drop 768) 256 (210,28381,true,true) (210,28637,true,true) (211,30615,true,true) chunk_9_768 rest_chunk_9_1024
private theorem chunk_9_512 : (((combinations 10 (cells left right)).drop 512).take 256).foldlM (checkRow left right 9) (210,28125,true,true) = .ok (210,28381,true,true) := rfl
private theorem rest_chunk_9_512 : ((combinations 10 (cells left right)).drop 512).foldlM (checkRow left right 9) (210,28125,true,true) = .ok (211,30615,true,true) :=
  join (checkRow left right 9) ((combinations 10 (cells left right)).drop 512) 256 (210,28125,true,true) (210,28381,true,true) (211,30615,true,true) chunk_9_512 rest_chunk_9_768
private theorem chunk_9_256 : (((combinations 10 (cells left right)).drop 256).take 256).foldlM (checkRow left right 9) (210,27869,true,true) = .ok (210,28125,true,true) := rfl
private theorem rest_chunk_9_256 : ((combinations 10 (cells left right)).drop 256).foldlM (checkRow left right 9) (210,27869,true,true) = .ok (211,30615,true,true) :=
  join (checkRow left right 9) ((combinations 10 (cells left right)).drop 256) 256 (210,27869,true,true) (210,28125,true,true) (211,30615,true,true) chunk_9_256 rest_chunk_9_512
private theorem chunk_9_0 : (((combinations 10 (cells left right)).drop 0).take 256).foldlM (checkRow left right 9) (208,27615,true,true) = .ok (210,27869,true,true) := rfl
private theorem rest_chunk_9_0 : ((combinations 10 (cells left right)).drop 0).foldlM (checkRow left right 9) (208,27615,true,true) = .ok (211,30615,true,true) :=
  join (checkRow left right 9) ((combinations 10 (cells left right)).drop 0) 256 (208,27615,true,true) (210,27869,true,true) (211,30615,true,true) chunk_9_0 rest_chunk_9_256
private theorem outer_9 : [9, 10, 11, 12, 13, 14].foldlM (checkSize left right) (208,27615,true,true) = .ok (217,32550,true,true) :=
  push (checkSize left right) 9 [10, 11, 12, 13, 14] (208,27615,true,true) (211,30615,true,true) (217,32550,true,true) rest_chunk_9_0 outer_10
private theorem chunk_8_4864 : (((combinations 9 (cells left right)).drop 4864).take 256).foldlM (checkRow left right 8) (208,27474,true,true) = .ok (208,27615,true,true) := rfl
private theorem rest_chunk_8_4864 : ((combinations 9 (cells left right)).drop 4864).foldlM (checkRow left right 8) (208,27474,true,true) = .ok (208,27615,true,true) :=
  join (checkRow left right 8) ((combinations 9 (cells left right)).drop 4864) 256 (208,27474,true,true) (208,27615,true,true) (208,27615,true,true) chunk_8_4864 rfl
private theorem chunk_8_4608 : (((combinations 9 (cells left right)).drop 4608).take 256).foldlM (checkRow left right 8) (208,27218,true,true) = .ok (208,27474,true,true) := rfl
private theorem rest_chunk_8_4608 : ((combinations 9 (cells left right)).drop 4608).foldlM (checkRow left right 8) (208,27218,true,true) = .ok (208,27615,true,true) :=
  join (checkRow left right 8) ((combinations 9 (cells left right)).drop 4608) 256 (208,27218,true,true) (208,27474,true,true) (208,27615,true,true) chunk_8_4608 rest_chunk_8_4864
private theorem chunk_8_4352 : (((combinations 9 (cells left right)).drop 4352).take 256).foldlM (checkRow left right 8) (207,26963,true,true) = .ok (208,27218,true,true) := rfl
private theorem rest_chunk_8_4352 : ((combinations 9 (cells left right)).drop 4352).foldlM (checkRow left right 8) (207,26963,true,true) = .ok (208,27615,true,true) :=
  join (checkRow left right 8) ((combinations 9 (cells left right)).drop 4352) 256 (207,26963,true,true) (208,27218,true,true) (208,27615,true,true) chunk_8_4352 rest_chunk_8_4608
private theorem chunk_8_4096 : (((combinations 9 (cells left right)).drop 4096).take 256).foldlM (checkRow left right 8) (207,26707,true,true) = .ok (207,26963,true,true) := rfl
private theorem rest_chunk_8_4096 : ((combinations 9 (cells left right)).drop 4096).foldlM (checkRow left right 8) (207,26707,true,true) = .ok (208,27615,true,true) :=
  join (checkRow left right 8) ((combinations 9 (cells left right)).drop 4096) 256 (207,26707,true,true) (207,26963,true,true) (208,27615,true,true) chunk_8_4096 rest_chunk_8_4352
private theorem chunk_8_3840 : (((combinations 9 (cells left right)).drop 3840).take 256).foldlM (checkRow left right 8) (206,26452,true,true) = .ok (207,26707,true,true) := rfl
private theorem rest_chunk_8_3840 : ((combinations 9 (cells left right)).drop 3840).foldlM (checkRow left right 8) (206,26452,true,true) = .ok (208,27615,true,true) :=
  join (checkRow left right 8) ((combinations 9 (cells left right)).drop 3840) 256 (206,26452,true,true) (207,26707,true,true) (208,27615,true,true) chunk_8_3840 rest_chunk_8_4096
private theorem chunk_8_3584 : (((combinations 9 (cells left right)).drop 3584).take 256).foldlM (checkRow left right 8) (205,26197,true,true) = .ok (206,26452,true,true) := rfl
private theorem rest_chunk_8_3584 : ((combinations 9 (cells left right)).drop 3584).foldlM (checkRow left right 8) (205,26197,true,true) = .ok (208,27615,true,true) :=
  join (checkRow left right 8) ((combinations 9 (cells left right)).drop 3584) 256 (205,26197,true,true) (206,26452,true,true) (208,27615,true,true) chunk_8_3584 rest_chunk_8_3840
private theorem chunk_8_3328 : (((combinations 9 (cells left right)).drop 3328).take 256).foldlM (checkRow left right 8) (204,25942,true,true) = .ok (205,26197,true,true) := rfl
private theorem rest_chunk_8_3328 : ((combinations 9 (cells left right)).drop 3328).foldlM (checkRow left right 8) (204,25942,true,true) = .ok (208,27615,true,true) :=
  join (checkRow left right 8) ((combinations 9 (cells left right)).drop 3328) 256 (204,25942,true,true) (205,26197,true,true) (208,27615,true,true) chunk_8_3328 rest_chunk_8_3584
private theorem chunk_8_3072 : (((combinations 9 (cells left right)).drop 3072).take 256).foldlM (checkRow left right 8) (204,25686,true,true) = .ok (204,25942,true,true) := rfl
private theorem rest_chunk_8_3072 : ((combinations 9 (cells left right)).drop 3072).foldlM (checkRow left right 8) (204,25686,true,true) = .ok (208,27615,true,true) :=
  join (checkRow left right 8) ((combinations 9 (cells left right)).drop 3072) 256 (204,25686,true,true) (204,25942,true,true) (208,27615,true,true) chunk_8_3072 rest_chunk_8_3328
private theorem chunk_8_2816 : (((combinations 9 (cells left right)).drop 2816).take 256).foldlM (checkRow left right 8) (204,25430,true,true) = .ok (204,25686,true,true) := rfl
private theorem rest_chunk_8_2816 : ((combinations 9 (cells left right)).drop 2816).foldlM (checkRow left right 8) (204,25430,true,true) = .ok (208,27615,true,true) :=
  join (checkRow left right 8) ((combinations 9 (cells left right)).drop 2816) 256 (204,25430,true,true) (204,25686,true,true) (208,27615,true,true) chunk_8_2816 rest_chunk_8_3072
private theorem chunk_8_2560 : (((combinations 9 (cells left right)).drop 2560).take 256).foldlM (checkRow left right 8) (203,25175,true,true) = .ok (204,25430,true,true) := rfl
private theorem rest_chunk_8_2560 : ((combinations 9 (cells left right)).drop 2560).foldlM (checkRow left right 8) (203,25175,true,true) = .ok (208,27615,true,true) :=
  join (checkRow left right 8) ((combinations 9 (cells left right)).drop 2560) 256 (203,25175,true,true) (204,25430,true,true) (208,27615,true,true) chunk_8_2560 rest_chunk_8_2816
private theorem chunk_8_2304 : (((combinations 9 (cells left right)).drop 2304).take 256).foldlM (checkRow left right 8) (203,24919,true,true) = .ok (203,25175,true,true) := rfl
private theorem rest_chunk_8_2304 : ((combinations 9 (cells left right)).drop 2304).foldlM (checkRow left right 8) (203,24919,true,true) = .ok (208,27615,true,true) :=
  join (checkRow left right 8) ((combinations 9 (cells left right)).drop 2304) 256 (203,24919,true,true) (203,25175,true,true) (208,27615,true,true) chunk_8_2304 rest_chunk_8_2560
private theorem chunk_8_2048 : (((combinations 9 (cells left right)).drop 2048).take 256).foldlM (checkRow left right 8) (201,24665,true,true) = .ok (203,24919,true,true) := rfl
private theorem rest_chunk_8_2048 : ((combinations 9 (cells left right)).drop 2048).foldlM (checkRow left right 8) (201,24665,true,true) = .ok (208,27615,true,true) :=
  join (checkRow left right 8) ((combinations 9 (cells left right)).drop 2048) 256 (201,24665,true,true) (203,24919,true,true) (208,27615,true,true) chunk_8_2048 rest_chunk_8_2304
private theorem chunk_8_1792 : (((combinations 9 (cells left right)).drop 1792).take 256).foldlM (checkRow left right 8) (201,24409,true,true) = .ok (201,24665,true,true) := rfl
private theorem rest_chunk_8_1792 : ((combinations 9 (cells left right)).drop 1792).foldlM (checkRow left right 8) (201,24409,true,true) = .ok (208,27615,true,true) :=
  join (checkRow left right 8) ((combinations 9 (cells left right)).drop 1792) 256 (201,24409,true,true) (201,24665,true,true) (208,27615,true,true) chunk_8_1792 rest_chunk_8_2048
private theorem chunk_8_1536 : (((combinations 9 (cells left right)).drop 1536).take 256).foldlM (checkRow left right 8) (201,24153,true,true) = .ok (201,24409,true,true) := rfl
private theorem rest_chunk_8_1536 : ((combinations 9 (cells left right)).drop 1536).foldlM (checkRow left right 8) (201,24153,true,true) = .ok (208,27615,true,true) :=
  join (checkRow left right 8) ((combinations 9 (cells left right)).drop 1536) 256 (201,24153,true,true) (201,24409,true,true) (208,27615,true,true) chunk_8_1536 rest_chunk_8_1792
private theorem chunk_8_1280 : (((combinations 9 (cells left right)).drop 1280).take 256).foldlM (checkRow left right 8) (200,23898,true,true) = .ok (201,24153,true,true) := rfl
private theorem rest_chunk_8_1280 : ((combinations 9 (cells left right)).drop 1280).foldlM (checkRow left right 8) (200,23898,true,true) = .ok (208,27615,true,true) :=
  join (checkRow left right 8) ((combinations 9 (cells left right)).drop 1280) 256 (200,23898,true,true) (201,24153,true,true) (208,27615,true,true) chunk_8_1280 rest_chunk_8_1536
private theorem chunk_8_1024 : (((combinations 9 (cells left right)).drop 1024).take 256).foldlM (checkRow left right 8) (199,23643,true,true) = .ok (200,23898,true,true) := rfl
private theorem rest_chunk_8_1024 : ((combinations 9 (cells left right)).drop 1024).foldlM (checkRow left right 8) (199,23643,true,true) = .ok (208,27615,true,true) :=
  join (checkRow left right 8) ((combinations 9 (cells left right)).drop 1024) 256 (199,23643,true,true) (200,23898,true,true) (208,27615,true,true) chunk_8_1024 rest_chunk_8_1280
private theorem chunk_8_768 : (((combinations 9 (cells left right)).drop 768).take 256).foldlM (checkRow left right 8) (199,23387,true,true) = .ok (199,23643,true,true) := rfl
private theorem rest_chunk_8_768 : ((combinations 9 (cells left right)).drop 768).foldlM (checkRow left right 8) (199,23387,true,true) = .ok (208,27615,true,true) :=
  join (checkRow left right 8) ((combinations 9 (cells left right)).drop 768) 256 (199,23387,true,true) (199,23643,true,true) (208,27615,true,true) chunk_8_768 rest_chunk_8_1024
private theorem chunk_8_512 : (((combinations 9 (cells left right)).drop 512).take 256).foldlM (checkRow left right 8) (198,23132,true,true) = .ok (199,23387,true,true) := rfl
private theorem rest_chunk_8_512 : ((combinations 9 (cells left right)).drop 512).foldlM (checkRow left right 8) (198,23132,true,true) = .ok (208,27615,true,true) :=
  join (checkRow left right 8) ((combinations 9 (cells left right)).drop 512) 256 (198,23132,true,true) (199,23387,true,true) (208,27615,true,true) chunk_8_512 rest_chunk_8_768
private theorem chunk_8_256 : (((combinations 9 (cells left right)).drop 256).take 256).foldlM (checkRow left right 8) (198,22876,true,true) = .ok (198,23132,true,true) := rfl
private theorem rest_chunk_8_256 : ((combinations 9 (cells left right)).drop 256).foldlM (checkRow left right 8) (198,22876,true,true) = .ok (208,27615,true,true) :=
  join (checkRow left right 8) ((combinations 9 (cells left right)).drop 256) 256 (198,22876,true,true) (198,23132,true,true) (208,27615,true,true) chunk_8_256 rest_chunk_8_512
private theorem chunk_8_0 : (((combinations 9 (cells left right)).drop 0).take 256).foldlM (checkRow left right 8) (198,22620,true,true) = .ok (198,22876,true,true) := rfl
private theorem rest_chunk_8_0 : ((combinations 9 (cells left right)).drop 0).foldlM (checkRow left right 8) (198,22620,true,true) = .ok (208,27615,true,true) :=
  join (checkRow left right 8) ((combinations 9 (cells left right)).drop 0) 256 (198,22620,true,true) (198,22876,true,true) (208,27615,true,true) chunk_8_0 rest_chunk_8_256
private theorem outer_8 : [8, 9, 10, 11, 12, 13, 14].foldlM (checkSize left right) (198,22620,true,true) = .ok (217,32550,true,true) :=
  push (checkSize left right) 8 [9, 10, 11, 12, 13, 14] (198,22620,true,true) (208,27615,true,true) (217,32550,true,true) rest_chunk_8_0 outer_9
private theorem chunk_7_6400 : (((combinations 8 (cells left right)).drop 6400).take 256).foldlM (checkRow left right 7) (193,22590,true,true) = .ok (198,22620,true,true) := rfl
private theorem rest_chunk_7_6400 : ((combinations 8 (cells left right)).drop 6400).foldlM (checkRow left right 7) (193,22590,true,true) = .ok (198,22620,true,true) :=
  join (checkRow left right 7) ((combinations 8 (cells left right)).drop 6400) 256 (193,22590,true,true) (198,22620,true,true) (198,22620,true,true) chunk_7_6400 rfl
private theorem chunk_7_6144 : (((combinations 8 (cells left right)).drop 6144).take 256).foldlM (checkRow left right 7) (193,22334,true,true) = .ok (193,22590,true,true) := rfl
private theorem rest_chunk_7_6144 : ((combinations 8 (cells left right)).drop 6144).foldlM (checkRow left right 7) (193,22334,true,true) = .ok (198,22620,true,true) :=
  join (checkRow left right 7) ((combinations 8 (cells left right)).drop 6144) 256 (193,22334,true,true) (193,22590,true,true) (198,22620,true,true) chunk_7_6144 rest_chunk_7_6400
private theorem chunk_7_5888 : (((combinations 8 (cells left right)).drop 5888).take 256).foldlM (checkRow left right 7) (193,22078,true,true) = .ok (193,22334,true,true) := rfl
private theorem rest_chunk_7_5888 : ((combinations 8 (cells left right)).drop 5888).foldlM (checkRow left right 7) (193,22078,true,true) = .ok (198,22620,true,true) :=
  join (checkRow left right 7) ((combinations 8 (cells left right)).drop 5888) 256 (193,22078,true,true) (193,22334,true,true) (198,22620,true,true) chunk_7_5888 rest_chunk_7_6144
private theorem chunk_7_5632 : (((combinations 8 (cells left right)).drop 5632).take 256).foldlM (checkRow left right 7) (193,21822,true,true) = .ok (193,22078,true,true) := rfl
private theorem rest_chunk_7_5632 : ((combinations 8 (cells left right)).drop 5632).foldlM (checkRow left right 7) (193,21822,true,true) = .ok (198,22620,true,true) :=
  join (checkRow left right 7) ((combinations 8 (cells left right)).drop 5632) 256 (193,21822,true,true) (193,22078,true,true) (198,22620,true,true) chunk_7_5632 rest_chunk_7_5888
private theorem chunk_7_5376 : (((combinations 8 (cells left right)).drop 5376).take 256).foldlM (checkRow left right 7) (193,21566,true,true) = .ok (193,21822,true,true) := rfl
private theorem rest_chunk_7_5376 : ((combinations 8 (cells left right)).drop 5376).foldlM (checkRow left right 7) (193,21566,true,true) = .ok (198,22620,true,true) :=
  join (checkRow left right 7) ((combinations 8 (cells left right)).drop 5376) 256 (193,21566,true,true) (193,21822,true,true) (198,22620,true,true) chunk_7_5376 rest_chunk_7_5632
private theorem chunk_7_5120 : (((combinations 8 (cells left right)).drop 5120).take 256).foldlM (checkRow left right 7) (193,21310,true,true) = .ok (193,21566,true,true) := rfl
private theorem rest_chunk_7_5120 : ((combinations 8 (cells left right)).drop 5120).foldlM (checkRow left right 7) (193,21310,true,true) = .ok (198,22620,true,true) :=
  join (checkRow left right 7) ((combinations 8 (cells left right)).drop 5120) 256 (193,21310,true,true) (193,21566,true,true) (198,22620,true,true) chunk_7_5120 rest_chunk_7_5376
private theorem chunk_7_4864 : (((combinations 8 (cells left right)).drop 4864).take 256).foldlM (checkRow left right 7) (193,21054,true,true) = .ok (193,21310,true,true) := rfl
private theorem rest_chunk_7_4864 : ((combinations 8 (cells left right)).drop 4864).foldlM (checkRow left right 7) (193,21054,true,true) = .ok (198,22620,true,true) :=
  join (checkRow left right 7) ((combinations 8 (cells left right)).drop 4864) 256 (193,21054,true,true) (193,21310,true,true) (198,22620,true,true) chunk_7_4864 rest_chunk_7_5120
private theorem chunk_7_4608 : (((combinations 8 (cells left right)).drop 4608).take 256).foldlM (checkRow left right 7) (193,20798,true,true) = .ok (193,21054,true,true) := rfl
private theorem rest_chunk_7_4608 : ((combinations 8 (cells left right)).drop 4608).foldlM (checkRow left right 7) (193,20798,true,true) = .ok (198,22620,true,true) :=
  join (checkRow left right 7) ((combinations 8 (cells left right)).drop 4608) 256 (193,20798,true,true) (193,21054,true,true) (198,22620,true,true) chunk_7_4608 rest_chunk_7_4864
private theorem chunk_7_4352 : (((combinations 8 (cells left right)).drop 4352).take 256).foldlM (checkRow left right 7) (193,20542,true,true) = .ok (193,20798,true,true) := rfl
private theorem rest_chunk_7_4352 : ((combinations 8 (cells left right)).drop 4352).foldlM (checkRow left right 7) (193,20542,true,true) = .ok (198,22620,true,true) :=
  join (checkRow left right 7) ((combinations 8 (cells left right)).drop 4352) 256 (193,20542,true,true) (193,20798,true,true) (198,22620,true,true) chunk_7_4352 rest_chunk_7_4608
private theorem chunk_7_4096 : (((combinations 8 (cells left right)).drop 4096).take 256).foldlM (checkRow left right 7) (193,20286,true,true) = .ok (193,20542,true,true) := rfl
private theorem rest_chunk_7_4096 : ((combinations 8 (cells left right)).drop 4096).foldlM (checkRow left right 7) (193,20286,true,true) = .ok (198,22620,true,true) :=
  join (checkRow left right 7) ((combinations 8 (cells left right)).drop 4096) 256 (193,20286,true,true) (193,20542,true,true) (198,22620,true,true) chunk_7_4096 rest_chunk_7_4352
private theorem chunk_7_3840 : (((combinations 8 (cells left right)).drop 3840).take 256).foldlM (checkRow left right 7) (193,20030,true,true) = .ok (193,20286,true,true) := rfl
private theorem rest_chunk_7_3840 : ((combinations 8 (cells left right)).drop 3840).foldlM (checkRow left right 7) (193,20030,true,true) = .ok (198,22620,true,true) :=
  join (checkRow left right 7) ((combinations 8 (cells left right)).drop 3840) 256 (193,20030,true,true) (193,20286,true,true) (198,22620,true,true) chunk_7_3840 rest_chunk_7_4096
private theorem chunk_7_3584 : (((combinations 8 (cells left right)).drop 3584).take 256).foldlM (checkRow left right 7) (192,19775,true,true) = .ok (193,20030,true,true) := rfl
private theorem rest_chunk_7_3584 : ((combinations 8 (cells left right)).drop 3584).foldlM (checkRow left right 7) (192,19775,true,true) = .ok (198,22620,true,true) :=
  join (checkRow left right 7) ((combinations 8 (cells left right)).drop 3584) 256 (192,19775,true,true) (193,20030,true,true) (198,22620,true,true) chunk_7_3584 rest_chunk_7_3840
private theorem chunk_7_3328 : (((combinations 8 (cells left right)).drop 3328).take 256).foldlM (checkRow left right 7) (191,19520,true,true) = .ok (192,19775,true,true) := rfl
private theorem rest_chunk_7_3328 : ((combinations 8 (cells left right)).drop 3328).foldlM (checkRow left right 7) (191,19520,true,true) = .ok (198,22620,true,true) :=
  join (checkRow left right 7) ((combinations 8 (cells left right)).drop 3328) 256 (191,19520,true,true) (192,19775,true,true) (198,22620,true,true) chunk_7_3328 rest_chunk_7_3584
private theorem chunk_7_3072 : (((combinations 8 (cells left right)).drop 3072).take 256).foldlM (checkRow left right 7) (191,19264,true,true) = .ok (191,19520,true,true) := rfl
private theorem rest_chunk_7_3072 : ((combinations 8 (cells left right)).drop 3072).foldlM (checkRow left right 7) (191,19264,true,true) = .ok (198,22620,true,true) :=
  join (checkRow left right 7) ((combinations 8 (cells left right)).drop 3072) 256 (191,19264,true,true) (191,19520,true,true) (198,22620,true,true) chunk_7_3072 rest_chunk_7_3328
private theorem chunk_7_2816 : (((combinations 8 (cells left right)).drop 2816).take 256).foldlM (checkRow left right 7) (191,19008,true,true) = .ok (191,19264,true,true) := rfl
private theorem rest_chunk_7_2816 : ((combinations 8 (cells left right)).drop 2816).foldlM (checkRow left right 7) (191,19008,true,true) = .ok (198,22620,true,true) :=
  join (checkRow left right 7) ((combinations 8 (cells left right)).drop 2816) 256 (191,19008,true,true) (191,19264,true,true) (198,22620,true,true) chunk_7_2816 rest_chunk_7_3072
private theorem chunk_7_2560 : (((combinations 8 (cells left right)).drop 2560).take 256).foldlM (checkRow left right 7) (191,18752,true,true) = .ok (191,19008,true,true) := rfl
private theorem rest_chunk_7_2560 : ((combinations 8 (cells left right)).drop 2560).foldlM (checkRow left right 7) (191,18752,true,true) = .ok (198,22620,true,true) :=
  join (checkRow left right 7) ((combinations 8 (cells left right)).drop 2560) 256 (191,18752,true,true) (191,19008,true,true) (198,22620,true,true) chunk_7_2560 rest_chunk_7_2816
private theorem chunk_7_2304 : (((combinations 8 (cells left right)).drop 2304).take 256).foldlM (checkRow left right 7) (191,18496,true,true) = .ok (191,18752,true,true) := rfl
private theorem rest_chunk_7_2304 : ((combinations 8 (cells left right)).drop 2304).foldlM (checkRow left right 7) (191,18496,true,true) = .ok (198,22620,true,true) :=
  join (checkRow left right 7) ((combinations 8 (cells left right)).drop 2304) 256 (191,18496,true,true) (191,18752,true,true) (198,22620,true,true) chunk_7_2304 rest_chunk_7_2560
private theorem chunk_7_2048 : (((combinations 8 (cells left right)).drop 2048).take 256).foldlM (checkRow left right 7) (191,18240,true,true) = .ok (191,18496,true,true) := rfl
private theorem rest_chunk_7_2048 : ((combinations 8 (cells left right)).drop 2048).foldlM (checkRow left right 7) (191,18240,true,true) = .ok (198,22620,true,true) :=
  join (checkRow left right 7) ((combinations 8 (cells left right)).drop 2048) 256 (191,18240,true,true) (191,18496,true,true) (198,22620,true,true) chunk_7_2048 rest_chunk_7_2304
private theorem chunk_7_1792 : (((combinations 8 (cells left right)).drop 1792).take 256).foldlM (checkRow left right 7) (190,17985,true,true) = .ok (191,18240,true,true) := rfl
private theorem rest_chunk_7_1792 : ((combinations 8 (cells left right)).drop 1792).foldlM (checkRow left right 7) (190,17985,true,true) = .ok (198,22620,true,true) :=
  join (checkRow left right 7) ((combinations 8 (cells left right)).drop 1792) 256 (190,17985,true,true) (191,18240,true,true) (198,22620,true,true) chunk_7_1792 rest_chunk_7_2048
private theorem chunk_7_1536 : (((combinations 8 (cells left right)).drop 1536).take 256).foldlM (checkRow left right 7) (189,17730,true,true) = .ok (190,17985,true,true) := rfl
private theorem rest_chunk_7_1536 : ((combinations 8 (cells left right)).drop 1536).foldlM (checkRow left right 7) (189,17730,true,true) = .ok (198,22620,true,true) :=
  join (checkRow left right 7) ((combinations 8 (cells left right)).drop 1536) 256 (189,17730,true,true) (190,17985,true,true) (198,22620,true,true) chunk_7_1536 rest_chunk_7_1792
private theorem chunk_7_1280 : (((combinations 8 (cells left right)).drop 1280).take 256).foldlM (checkRow left right 7) (189,17474,true,true) = .ok (189,17730,true,true) := rfl
private theorem rest_chunk_7_1280 : ((combinations 8 (cells left right)).drop 1280).foldlM (checkRow left right 7) (189,17474,true,true) = .ok (198,22620,true,true) :=
  join (checkRow left right 7) ((combinations 8 (cells left right)).drop 1280) 256 (189,17474,true,true) (189,17730,true,true) (198,22620,true,true) chunk_7_1280 rest_chunk_7_1536
private theorem chunk_7_1024 : (((combinations 8 (cells left right)).drop 1024).take 256).foldlM (checkRow left right 7) (189,17218,true,true) = .ok (189,17474,true,true) := rfl
private theorem rest_chunk_7_1024 : ((combinations 8 (cells left right)).drop 1024).foldlM (checkRow left right 7) (189,17218,true,true) = .ok (198,22620,true,true) :=
  join (checkRow left right 7) ((combinations 8 (cells left right)).drop 1024) 256 (189,17218,true,true) (189,17474,true,true) (198,22620,true,true) chunk_7_1024 rest_chunk_7_1280
private theorem chunk_7_768 : (((combinations 8 (cells left right)).drop 768).take 256).foldlM (checkRow left right 7) (187,16964,true,true) = .ok (189,17218,true,true) := rfl
private theorem rest_chunk_7_768 : ((combinations 8 (cells left right)).drop 768).foldlM (checkRow left right 7) (187,16964,true,true) = .ok (198,22620,true,true) :=
  join (checkRow left right 7) ((combinations 8 (cells left right)).drop 768) 256 (187,16964,true,true) (189,17218,true,true) (198,22620,true,true) chunk_7_768 rest_chunk_7_1024
private theorem chunk_7_512 : (((combinations 8 (cells left right)).drop 512).take 256).foldlM (checkRow left right 7) (186,16709,true,true) = .ok (187,16964,true,true) := rfl
private theorem rest_chunk_7_512 : ((combinations 8 (cells left right)).drop 512).foldlM (checkRow left right 7) (186,16709,true,true) = .ok (198,22620,true,true) :=
  join (checkRow left right 7) ((combinations 8 (cells left right)).drop 512) 256 (186,16709,true,true) (187,16964,true,true) (198,22620,true,true) chunk_7_512 rest_chunk_7_768
private theorem chunk_7_256 : (((combinations 8 (cells left right)).drop 256).take 256).foldlM (checkRow left right 7) (184,16455,true,true) = .ok (186,16709,true,true) := rfl
private theorem rest_chunk_7_256 : ((combinations 8 (cells left right)).drop 256).foldlM (checkRow left right 7) (184,16455,true,true) = .ok (198,22620,true,true) :=
  join (checkRow left right 7) ((combinations 8 (cells left right)).drop 256) 256 (184,16455,true,true) (186,16709,true,true) (198,22620,true,true) chunk_7_256 rest_chunk_7_512
private theorem chunk_7_0 : (((combinations 8 (cells left right)).drop 0).take 256).foldlM (checkRow left right 7) (183,16200,true,true) = .ok (184,16455,true,true) := rfl
private theorem rest_chunk_7_0 : ((combinations 8 (cells left right)).drop 0).foldlM (checkRow left right 7) (183,16200,true,true) = .ok (198,22620,true,true) :=
  join (checkRow left right 7) ((combinations 8 (cells left right)).drop 0) 256 (183,16200,true,true) (184,16455,true,true) (198,22620,true,true) chunk_7_0 rest_chunk_7_256
private theorem outer_7 : [7, 8, 9, 10, 11, 12, 13, 14].foldlM (checkSize left right) (183,16200,true,true) = .ok (217,32550,true,true) :=
  push (checkSize left right) 7 [8, 9, 10, 11, 12, 13, 14] (183,16200,true,true) (198,22620,true,true) (217,32550,true,true) rest_chunk_7_0 outer_8
private theorem chunk_6_6400 : (((combinations 7 (cells left right)).drop 6400).take 256).foldlM (checkRow left right 6) (183,16165,true,true) = .ok (183,16200,true,true) := rfl
private theorem rest_chunk_6_6400 : ((combinations 7 (cells left right)).drop 6400).foldlM (checkRow left right 6) (183,16165,true,true) = .ok (183,16200,true,true) :=
  join (checkRow left right 6) ((combinations 7 (cells left right)).drop 6400) 256 (183,16165,true,true) (183,16200,true,true) (183,16200,true,true) chunk_6_6400 rfl
private theorem chunk_6_6144 : (((combinations 7 (cells left right)).drop 6144).take 256).foldlM (checkRow left right 6) (183,15909,true,true) = .ok (183,16165,true,true) := rfl
private theorem rest_chunk_6_6144 : ((combinations 7 (cells left right)).drop 6144).foldlM (checkRow left right 6) (183,15909,true,true) = .ok (183,16200,true,true) :=
  join (checkRow left right 6) ((combinations 7 (cells left right)).drop 6144) 256 (183,15909,true,true) (183,16165,true,true) (183,16200,true,true) chunk_6_6144 rest_chunk_6_6400
private theorem chunk_6_5888 : (((combinations 7 (cells left right)).drop 5888).take 256).foldlM (checkRow left right 6) (183,15653,true,true) = .ok (183,15909,true,true) := rfl
private theorem rest_chunk_6_5888 : ((combinations 7 (cells left right)).drop 5888).foldlM (checkRow left right 6) (183,15653,true,true) = .ok (183,16200,true,true) :=
  join (checkRow left right 6) ((combinations 7 (cells left right)).drop 5888) 256 (183,15653,true,true) (183,15909,true,true) (183,16200,true,true) chunk_6_5888 rest_chunk_6_6144
private theorem chunk_6_5632 : (((combinations 7 (cells left right)).drop 5632).take 256).foldlM (checkRow left right 6) (183,15397,true,true) = .ok (183,15653,true,true) := rfl
private theorem rest_chunk_6_5632 : ((combinations 7 (cells left right)).drop 5632).foldlM (checkRow left right 6) (183,15397,true,true) = .ok (183,16200,true,true) :=
  join (checkRow left right 6) ((combinations 7 (cells left right)).drop 5632) 256 (183,15397,true,true) (183,15653,true,true) (183,16200,true,true) chunk_6_5632 rest_chunk_6_5888
private theorem chunk_6_5376 : (((combinations 7 (cells left right)).drop 5376).take 256).foldlM (checkRow left right 6) (183,15141,true,true) = .ok (183,15397,true,true) := rfl
private theorem rest_chunk_6_5376 : ((combinations 7 (cells left right)).drop 5376).foldlM (checkRow left right 6) (183,15141,true,true) = .ok (183,16200,true,true) :=
  join (checkRow left right 6) ((combinations 7 (cells left right)).drop 5376) 256 (183,15141,true,true) (183,15397,true,true) (183,16200,true,true) chunk_6_5376 rest_chunk_6_5632
private theorem chunk_6_5120 : (((combinations 7 (cells left right)).drop 5120).take 256).foldlM (checkRow left right 6) (183,14885,true,true) = .ok (183,15141,true,true) := rfl
private theorem rest_chunk_6_5120 : ((combinations 7 (cells left right)).drop 5120).foldlM (checkRow left right 6) (183,14885,true,true) = .ok (183,16200,true,true) :=
  join (checkRow left right 6) ((combinations 7 (cells left right)).drop 5120) 256 (183,14885,true,true) (183,15141,true,true) (183,16200,true,true) chunk_6_5120 rest_chunk_6_5376
private theorem chunk_6_4864 : (((combinations 7 (cells left right)).drop 4864).take 256).foldlM (checkRow left right 6) (183,14629,true,true) = .ok (183,14885,true,true) := rfl
private theorem rest_chunk_6_4864 : ((combinations 7 (cells left right)).drop 4864).foldlM (checkRow left right 6) (183,14629,true,true) = .ok (183,16200,true,true) :=
  join (checkRow left right 6) ((combinations 7 (cells left right)).drop 4864) 256 (183,14629,true,true) (183,14885,true,true) (183,16200,true,true) chunk_6_4864 rest_chunk_6_5120
private theorem chunk_6_4608 : (((combinations 7 (cells left right)).drop 4608).take 256).foldlM (checkRow left right 6) (183,14373,true,true) = .ok (183,14629,true,true) := rfl
private theorem rest_chunk_6_4608 : ((combinations 7 (cells left right)).drop 4608).foldlM (checkRow left right 6) (183,14373,true,true) = .ok (183,16200,true,true) :=
  join (checkRow left right 6) ((combinations 7 (cells left right)).drop 4608) 256 (183,14373,true,true) (183,14629,true,true) (183,16200,true,true) chunk_6_4608 rest_chunk_6_4864
private theorem chunk_6_4352 : (((combinations 7 (cells left right)).drop 4352).take 256).foldlM (checkRow left right 6) (183,14117,true,true) = .ok (183,14373,true,true) := rfl
private theorem rest_chunk_6_4352 : ((combinations 7 (cells left right)).drop 4352).foldlM (checkRow left right 6) (183,14117,true,true) = .ok (183,16200,true,true) :=
  join (checkRow left right 6) ((combinations 7 (cells left right)).drop 4352) 256 (183,14117,true,true) (183,14373,true,true) (183,16200,true,true) chunk_6_4352 rest_chunk_6_4608
private theorem chunk_6_4096 : (((combinations 7 (cells left right)).drop 4096).take 256).foldlM (checkRow left right 6) (183,13861,true,true) = .ok (183,14117,true,true) := rfl
private theorem rest_chunk_6_4096 : ((combinations 7 (cells left right)).drop 4096).foldlM (checkRow left right 6) (183,13861,true,true) = .ok (183,16200,true,true) :=
  join (checkRow left right 6) ((combinations 7 (cells left right)).drop 4096) 256 (183,13861,true,true) (183,14117,true,true) (183,16200,true,true) chunk_6_4096 rest_chunk_6_4352
private theorem chunk_6_3840 : (((combinations 7 (cells left right)).drop 3840).take 256).foldlM (checkRow left right 6) (183,13605,true,true) = .ok (183,13861,true,true) := rfl
private theorem rest_chunk_6_3840 : ((combinations 7 (cells left right)).drop 3840).foldlM (checkRow left right 6) (183,13605,true,true) = .ok (183,16200,true,true) :=
  join (checkRow left right 6) ((combinations 7 (cells left right)).drop 3840) 256 (183,13605,true,true) (183,13861,true,true) (183,16200,true,true) chunk_6_3840 rest_chunk_6_4096
private theorem chunk_6_3584 : (((combinations 7 (cells left right)).drop 3584).take 256).foldlM (checkRow left right 6) (183,13349,true,true) = .ok (183,13605,true,true) := rfl
private theorem rest_chunk_6_3584 : ((combinations 7 (cells left right)).drop 3584).foldlM (checkRow left right 6) (183,13349,true,true) = .ok (183,16200,true,true) :=
  join (checkRow left right 6) ((combinations 7 (cells left right)).drop 3584) 256 (183,13349,true,true) (183,13605,true,true) (183,16200,true,true) chunk_6_3584 rest_chunk_6_3840
private theorem chunk_6_3328 : (((combinations 7 (cells left right)).drop 3328).take 256).foldlM (checkRow left right 6) (183,13093,true,true) = .ok (183,13349,true,true) := rfl
private theorem rest_chunk_6_3328 : ((combinations 7 (cells left right)).drop 3328).foldlM (checkRow left right 6) (183,13093,true,true) = .ok (183,16200,true,true) :=
  join (checkRow left right 6) ((combinations 7 (cells left right)).drop 3328) 256 (183,13093,true,true) (183,13349,true,true) (183,16200,true,true) chunk_6_3328 rest_chunk_6_3584
private theorem chunk_6_3072 : (((combinations 7 (cells left right)).drop 3072).take 256).foldlM (checkRow left right 6) (183,12837,true,true) = .ok (183,13093,true,true) := rfl
private theorem rest_chunk_6_3072 : ((combinations 7 (cells left right)).drop 3072).foldlM (checkRow left right 6) (183,12837,true,true) = .ok (183,16200,true,true) :=
  join (checkRow left right 6) ((combinations 7 (cells left right)).drop 3072) 256 (183,12837,true,true) (183,13093,true,true) (183,16200,true,true) chunk_6_3072 rest_chunk_6_3328
private theorem chunk_6_2816 : (((combinations 7 (cells left right)).drop 2816).take 256).foldlM (checkRow left right 6) (183,12581,true,true) = .ok (183,12837,true,true) := rfl
private theorem rest_chunk_6_2816 : ((combinations 7 (cells left right)).drop 2816).foldlM (checkRow left right 6) (183,12581,true,true) = .ok (183,16200,true,true) :=
  join (checkRow left right 6) ((combinations 7 (cells left right)).drop 2816) 256 (183,12581,true,true) (183,12837,true,true) (183,16200,true,true) chunk_6_2816 rest_chunk_6_3072
private theorem chunk_6_2560 : (((combinations 7 (cells left right)).drop 2560).take 256).foldlM (checkRow left right 6) (183,12325,true,true) = .ok (183,12581,true,true) := rfl
private theorem rest_chunk_6_2560 : ((combinations 7 (cells left right)).drop 2560).foldlM (checkRow left right 6) (183,12325,true,true) = .ok (183,16200,true,true) :=
  join (checkRow left right 6) ((combinations 7 (cells left right)).drop 2560) 256 (183,12325,true,true) (183,12581,true,true) (183,16200,true,true) chunk_6_2560 rest_chunk_6_2816
private theorem chunk_6_2304 : (((combinations 7 (cells left right)).drop 2304).take 256).foldlM (checkRow left right 6) (183,12069,true,true) = .ok (183,12325,true,true) := rfl
private theorem rest_chunk_6_2304 : ((combinations 7 (cells left right)).drop 2304).foldlM (checkRow left right 6) (183,12069,true,true) = .ok (183,16200,true,true) :=
  join (checkRow left right 6) ((combinations 7 (cells left right)).drop 2304) 256 (183,12069,true,true) (183,12325,true,true) (183,16200,true,true) chunk_6_2304 rest_chunk_6_2560
private theorem chunk_6_2048 : (((combinations 7 (cells left right)).drop 2048).take 256).foldlM (checkRow left right 6) (183,11813,true,true) = .ok (183,12069,true,true) := rfl
private theorem rest_chunk_6_2048 : ((combinations 7 (cells left right)).drop 2048).foldlM (checkRow left right 6) (183,11813,true,true) = .ok (183,16200,true,true) :=
  join (checkRow left right 6) ((combinations 7 (cells left right)).drop 2048) 256 (183,11813,true,true) (183,12069,true,true) (183,16200,true,true) chunk_6_2048 rest_chunk_6_2304
private theorem chunk_6_1792 : (((combinations 7 (cells left right)).drop 1792).take 256).foldlM (checkRow left right 6) (183,11557,true,true) = .ok (183,11813,true,true) := rfl
private theorem rest_chunk_6_1792 : ((combinations 7 (cells left right)).drop 1792).foldlM (checkRow left right 6) (183,11557,true,true) = .ok (183,16200,true,true) :=
  join (checkRow left right 6) ((combinations 7 (cells left right)).drop 1792) 256 (183,11557,true,true) (183,11813,true,true) (183,16200,true,true) chunk_6_1792 rest_chunk_6_2048
private theorem chunk_6_1536 : (((combinations 7 (cells left right)).drop 1536).take 256).foldlM (checkRow left right 6) (183,11301,true,true) = .ok (183,11557,true,true) := rfl
private theorem rest_chunk_6_1536 : ((combinations 7 (cells left right)).drop 1536).foldlM (checkRow left right 6) (183,11301,true,true) = .ok (183,16200,true,true) :=
  join (checkRow left right 6) ((combinations 7 (cells left right)).drop 1536) 256 (183,11301,true,true) (183,11557,true,true) (183,16200,true,true) chunk_6_1536 rest_chunk_6_1792
private theorem chunk_6_1280 : (((combinations 7 (cells left right)).drop 1280).take 256).foldlM (checkRow left right 6) (183,11045,true,true) = .ok (183,11301,true,true) := rfl
private theorem rest_chunk_6_1280 : ((combinations 7 (cells left right)).drop 1280).foldlM (checkRow left right 6) (183,11045,true,true) = .ok (183,16200,true,true) :=
  join (checkRow left right 6) ((combinations 7 (cells left right)).drop 1280) 256 (183,11045,true,true) (183,11301,true,true) (183,16200,true,true) chunk_6_1280 rest_chunk_6_1536
private theorem chunk_6_1024 : (((combinations 7 (cells left right)).drop 1024).take 256).foldlM (checkRow left right 6) (183,10789,true,true) = .ok (183,11045,true,true) := rfl
private theorem rest_chunk_6_1024 : ((combinations 7 (cells left right)).drop 1024).foldlM (checkRow left right 6) (183,10789,true,true) = .ok (183,16200,true,true) :=
  join (checkRow left right 6) ((combinations 7 (cells left right)).drop 1024) 256 (183,10789,true,true) (183,11045,true,true) (183,16200,true,true) chunk_6_1024 rest_chunk_6_1280
private theorem chunk_6_768 : (((combinations 7 (cells left right)).drop 768).take 256).foldlM (checkRow left right 6) (183,10533,true,true) = .ok (183,10789,true,true) := rfl
private theorem rest_chunk_6_768 : ((combinations 7 (cells left right)).drop 768).foldlM (checkRow left right 6) (183,10533,true,true) = .ok (183,16200,true,true) :=
  join (checkRow left right 6) ((combinations 7 (cells left right)).drop 768) 256 (183,10533,true,true) (183,10789,true,true) (183,16200,true,true) chunk_6_768 rest_chunk_6_1024
private theorem chunk_6_512 : (((combinations 7 (cells left right)).drop 512).take 256).foldlM (checkRow left right 6) (183,10277,true,true) = .ok (183,10533,true,true) := rfl
private theorem rest_chunk_6_512 : ((combinations 7 (cells left right)).drop 512).foldlM (checkRow left right 6) (183,10277,true,true) = .ok (183,16200,true,true) :=
  join (checkRow left right 6) ((combinations 7 (cells left right)).drop 512) 256 (183,10277,true,true) (183,10533,true,true) (183,16200,true,true) chunk_6_512 rest_chunk_6_768
private theorem chunk_6_256 : (((combinations 7 (cells left right)).drop 256).take 256).foldlM (checkRow left right 6) (183,10021,true,true) = .ok (183,10277,true,true) := rfl
private theorem rest_chunk_6_256 : ((combinations 7 (cells left right)).drop 256).foldlM (checkRow left right 6) (183,10021,true,true) = .ok (183,16200,true,true) :=
  join (checkRow left right 6) ((combinations 7 (cells left right)).drop 256) 256 (183,10021,true,true) (183,10277,true,true) (183,16200,true,true) chunk_6_256 rest_chunk_6_512
private theorem chunk_6_0 : (((combinations 7 (cells left right)).drop 0).take 256).foldlM (checkRow left right 6) (183,9765,true,true) = .ok (183,10021,true,true) := rfl
private theorem rest_chunk_6_0 : ((combinations 7 (cells left right)).drop 0).foldlM (checkRow left right 6) (183,9765,true,true) = .ok (183,16200,true,true) :=
  join (checkRow left right 6) ((combinations 7 (cells left right)).drop 0) 256 (183,9765,true,true) (183,10021,true,true) (183,16200,true,true) chunk_6_0 rest_chunk_6_256
private theorem outer_6 : [6, 7, 8, 9, 10, 11, 12, 13, 14].foldlM (checkSize left right) (183,9765,true,true) = .ok (217,32550,true,true) :=
  push (checkSize left right) 6 [7, 8, 9, 10, 11, 12, 13, 14] (183,9765,true,true) (183,16200,true,true) (217,32550,true,true) rest_chunk_6_0 outer_7
private theorem chunk_5_4864 : (((combinations 6 (cells left right)).drop 4864).take 256).foldlM (checkRow left right 5) (176,9631,true,true) = .ok (183,9765,true,true) := rfl
private theorem rest_chunk_5_4864 : ((combinations 6 (cells left right)).drop 4864).foldlM (checkRow left right 5) (176,9631,true,true) = .ok (183,9765,true,true) :=
  join (checkRow left right 5) ((combinations 6 (cells left right)).drop 4864) 256 (176,9631,true,true) (183,9765,true,true) (183,9765,true,true) chunk_5_4864 rfl
private theorem chunk_5_4608 : (((combinations 6 (cells left right)).drop 4608).take 256).foldlM (checkRow left right 5) (173,9378,true,true) = .ok (176,9631,true,true) := rfl
private theorem rest_chunk_5_4608 : ((combinations 6 (cells left right)).drop 4608).foldlM (checkRow left right 5) (173,9378,true,true) = .ok (183,9765,true,true) :=
  join (checkRow left right 5) ((combinations 6 (cells left right)).drop 4608) 256 (173,9378,true,true) (176,9631,true,true) (183,9765,true,true) chunk_5_4608 rest_chunk_5_4864
private theorem chunk_5_4352 : (((combinations 6 (cells left right)).drop 4352).take 256).foldlM (checkRow left right 5) (173,9122,true,true) = .ok (173,9378,true,true) := rfl
private theorem rest_chunk_5_4352 : ((combinations 6 (cells left right)).drop 4352).foldlM (checkRow left right 5) (173,9122,true,true) = .ok (183,9765,true,true) :=
  join (checkRow left right 5) ((combinations 6 (cells left right)).drop 4352) 256 (173,9122,true,true) (173,9378,true,true) (183,9765,true,true) chunk_5_4352 rest_chunk_5_4608
private theorem chunk_5_4096 : (((combinations 6 (cells left right)).drop 4096).take 256).foldlM (checkRow left right 5) (172,8867,true,true) = .ok (173,9122,true,true) := rfl
private theorem rest_chunk_5_4096 : ((combinations 6 (cells left right)).drop 4096).foldlM (checkRow left right 5) (172,8867,true,true) = .ok (183,9765,true,true) :=
  join (checkRow left right 5) ((combinations 6 (cells left right)).drop 4096) 256 (172,8867,true,true) (173,9122,true,true) (183,9765,true,true) chunk_5_4096 rest_chunk_5_4352
private theorem chunk_5_3840 : (((combinations 6 (cells left right)).drop 3840).take 256).foldlM (checkRow left right 5) (172,8611,true,true) = .ok (172,8867,true,true) := rfl
private theorem rest_chunk_5_3840 : ((combinations 6 (cells left right)).drop 3840).foldlM (checkRow left right 5) (172,8611,true,true) = .ok (183,9765,true,true) :=
  join (checkRow left right 5) ((combinations 6 (cells left right)).drop 3840) 256 (172,8611,true,true) (172,8867,true,true) (183,9765,true,true) chunk_5_3840 rest_chunk_5_4096
private theorem chunk_5_3584 : (((combinations 6 (cells left right)).drop 3584).take 256).foldlM (checkRow left right 5) (171,8356,true,true) = .ok (172,8611,true,true) := rfl
private theorem rest_chunk_5_3584 : ((combinations 6 (cells left right)).drop 3584).foldlM (checkRow left right 5) (171,8356,true,true) = .ok (183,9765,true,true) :=
  join (checkRow left right 5) ((combinations 6 (cells left right)).drop 3584) 256 (171,8356,true,true) (172,8611,true,true) (183,9765,true,true) chunk_5_3584 rest_chunk_5_3840
private theorem chunk_5_3328 : (((combinations 6 (cells left right)).drop 3328).take 256).foldlM (checkRow left right 5) (168,8103,true,true) = .ok (171,8356,true,true) := rfl
private theorem rest_chunk_5_3328 : ((combinations 6 (cells left right)).drop 3328).foldlM (checkRow left right 5) (168,8103,true,true) = .ok (183,9765,true,true) :=
  join (checkRow left right 5) ((combinations 6 (cells left right)).drop 3328) 256 (168,8103,true,true) (171,8356,true,true) (183,9765,true,true) chunk_5_3328 rest_chunk_5_3584
private theorem chunk_5_3072 : (((combinations 6 (cells left right)).drop 3072).take 256).foldlM (checkRow left right 5) (168,7847,true,true) = .ok (168,8103,true,true) := rfl
private theorem rest_chunk_5_3072 : ((combinations 6 (cells left right)).drop 3072).foldlM (checkRow left right 5) (168,7847,true,true) = .ok (183,9765,true,true) :=
  join (checkRow left right 5) ((combinations 6 (cells left right)).drop 3072) 256 (168,7847,true,true) (168,8103,true,true) (183,9765,true,true) chunk_5_3072 rest_chunk_5_3328
private theorem chunk_5_2816 : (((combinations 6 (cells left right)).drop 2816).take 256).foldlM (checkRow left right 5) (167,7592,true,true) = .ok (168,7847,true,true) := rfl
private theorem rest_chunk_5_2816 : ((combinations 6 (cells left right)).drop 2816).foldlM (checkRow left right 5) (167,7592,true,true) = .ok (183,9765,true,true) :=
  join (checkRow left right 5) ((combinations 6 (cells left right)).drop 2816) 256 (167,7592,true,true) (168,7847,true,true) (183,9765,true,true) chunk_5_2816 rest_chunk_5_3072
private theorem chunk_5_2560 : (((combinations 6 (cells left right)).drop 2560).take 256).foldlM (checkRow left right 5) (165,7338,true,true) = .ok (167,7592,true,true) := rfl
private theorem rest_chunk_5_2560 : ((combinations 6 (cells left right)).drop 2560).foldlM (checkRow left right 5) (165,7338,true,true) = .ok (183,9765,true,true) :=
  join (checkRow left right 5) ((combinations 6 (cells left right)).drop 2560) 256 (165,7338,true,true) (167,7592,true,true) (183,9765,true,true) chunk_5_2560 rest_chunk_5_2816
private theorem chunk_5_2304 : (((combinations 6 (cells left right)).drop 2304).take 256).foldlM (checkRow left right 5) (163,7084,true,true) = .ok (165,7338,true,true) := rfl
private theorem rest_chunk_5_2304 : ((combinations 6 (cells left right)).drop 2304).foldlM (checkRow left right 5) (163,7084,true,true) = .ok (183,9765,true,true) :=
  join (checkRow left right 5) ((combinations 6 (cells left right)).drop 2304) 256 (163,7084,true,true) (165,7338,true,true) (183,9765,true,true) chunk_5_2304 rest_chunk_5_2560
private theorem chunk_5_2048 : (((combinations 6 (cells left right)).drop 2048).take 256).foldlM (checkRow left right 5) (159,6832,true,true) = .ok (163,7084,true,true) := rfl
private theorem rest_chunk_5_2048 : ((combinations 6 (cells left right)).drop 2048).foldlM (checkRow left right 5) (159,6832,true,true) = .ok (183,9765,true,true) :=
  join (checkRow left right 5) ((combinations 6 (cells left right)).drop 2048) 256 (159,6832,true,true) (163,7084,true,true) (183,9765,true,true) chunk_5_2048 rest_chunk_5_2304
private theorem chunk_5_1792 : (((combinations 6 (cells left right)).drop 1792).take 256).foldlM (checkRow left right 5) (159,6576,true,true) = .ok (159,6832,true,true) := rfl
private theorem rest_chunk_5_1792 : ((combinations 6 (cells left right)).drop 1792).foldlM (checkRow left right 5) (159,6576,true,true) = .ok (183,9765,true,true) :=
  join (checkRow left right 5) ((combinations 6 (cells left right)).drop 1792) 256 (159,6576,true,true) (159,6832,true,true) (183,9765,true,true) chunk_5_1792 rest_chunk_5_2048
private theorem chunk_5_1536 : (((combinations 6 (cells left right)).drop 1536).take 256).foldlM (checkRow left right 5) (158,6321,true,true) = .ok (159,6576,true,true) := rfl
private theorem rest_chunk_5_1536 : ((combinations 6 (cells left right)).drop 1536).foldlM (checkRow left right 5) (158,6321,true,true) = .ok (183,9765,true,true) :=
  join (checkRow left right 5) ((combinations 6 (cells left right)).drop 1536) 256 (158,6321,true,true) (159,6576,true,true) (183,9765,true,true) chunk_5_1536 rest_chunk_5_1792
private theorem chunk_5_1280 : (((combinations 6 (cells left right)).drop 1280).take 256).foldlM (checkRow left right 5) (156,6067,true,true) = .ok (158,6321,true,true) := rfl
private theorem rest_chunk_5_1280 : ((combinations 6 (cells left right)).drop 1280).foldlM (checkRow left right 5) (156,6067,true,true) = .ok (183,9765,true,true) :=
  join (checkRow left right 5) ((combinations 6 (cells left right)).drop 1280) 256 (156,6067,true,true) (158,6321,true,true) (183,9765,true,true) chunk_5_1280 rest_chunk_5_1536
private theorem chunk_5_1024 : (((combinations 6 (cells left right)).drop 1024).take 256).foldlM (checkRow left right 5) (154,5813,true,true) = .ok (156,6067,true,true) := rfl
private theorem rest_chunk_5_1024 : ((combinations 6 (cells left right)).drop 1024).foldlM (checkRow left right 5) (154,5813,true,true) = .ok (183,9765,true,true) :=
  join (checkRow left right 5) ((combinations 6 (cells left right)).drop 1024) 256 (154,5813,true,true) (156,6067,true,true) (183,9765,true,true) chunk_5_1024 rest_chunk_5_1280
private theorem chunk_5_768 : (((combinations 6 (cells left right)).drop 768).take 256).foldlM (checkRow left right 5) (150,5561,true,true) = .ok (154,5813,true,true) := rfl
private theorem rest_chunk_5_768 : ((combinations 6 (cells left right)).drop 768).foldlM (checkRow left right 5) (150,5561,true,true) = .ok (183,9765,true,true) :=
  join (checkRow left right 5) ((combinations 6 (cells left right)).drop 768) 256 (150,5561,true,true) (154,5813,true,true) (183,9765,true,true) chunk_5_768 rest_chunk_5_1024
private theorem chunk_5_512 : (((combinations 6 (cells left right)).drop 512).take 256).foldlM (checkRow left right 5) (149,5306,true,true) = .ok (150,5561,true,true) := rfl
private theorem rest_chunk_5_512 : ((combinations 6 (cells left right)).drop 512).foldlM (checkRow left right 5) (149,5306,true,true) = .ok (183,9765,true,true) :=
  join (checkRow left right 5) ((combinations 6 (cells left right)).drop 512) 256 (149,5306,true,true) (150,5561,true,true) (183,9765,true,true) chunk_5_512 rest_chunk_5_768
private theorem chunk_5_256 : (((combinations 6 (cells left right)).drop 256).take 256).foldlM (checkRow left right 5) (145,5054,true,true) = .ok (149,5306,true,true) := rfl
private theorem rest_chunk_5_256 : ((combinations 6 (cells left right)).drop 256).foldlM (checkRow left right 5) (145,5054,true,true) = .ok (183,9765,true,true) :=
  join (checkRow left right 5) ((combinations 6 (cells left right)).drop 256) 256 (145,5054,true,true) (149,5306,true,true) (183,9765,true,true) chunk_5_256 rest_chunk_5_512
private theorem chunk_5_0 : (((combinations 6 (cells left right)).drop 0).take 256).foldlM (checkRow left right 5) (143,4800,true,true) = .ok (145,5054,true,true) := rfl
private theorem rest_chunk_5_0 : ((combinations 6 (cells left right)).drop 0).foldlM (checkRow left right 5) (143,4800,true,true) = .ok (183,9765,true,true) :=
  join (checkRow left right 5) ((combinations 6 (cells left right)).drop 0) 256 (143,4800,true,true) (145,5054,true,true) (183,9765,true,true) chunk_5_0 rest_chunk_5_256
private theorem outer_5 : [5, 6, 7, 8, 9, 10, 11, 12, 13, 14].foldlM (checkSize left right) (143,4800,true,true) = .ok (217,32550,true,true) :=
  push (checkSize left right) 5 [6, 7, 8, 9, 10, 11, 12, 13, 14] (143,4800,true,true) (183,9765,true,true) (217,32550,true,true) rest_chunk_5_0 outer_6
private theorem chunk_4_2816 : (((combinations 5 (cells left right)).drop 2816).take 256).foldlM (checkRow left right 4) (142,4614,true,true) = .ok (143,4800,true,true) := rfl
private theorem rest_chunk_4_2816 : ((combinations 5 (cells left right)).drop 2816).foldlM (checkRow left right 4) (142,4614,true,true) = .ok (143,4800,true,true) :=
  join (checkRow left right 4) ((combinations 5 (cells left right)).drop 2816) 256 (142,4614,true,true) (143,4800,true,true) (143,4800,true,true) chunk_4_2816 rfl
private theorem chunk_4_2560 : (((combinations 5 (cells left right)).drop 2560).take 256).foldlM (checkRow left right 4) (141,4359,true,true) = .ok (142,4614,true,true) := rfl
private theorem rest_chunk_4_2560 : ((combinations 5 (cells left right)).drop 2560).foldlM (checkRow left right 4) (141,4359,true,true) = .ok (143,4800,true,true) :=
  join (checkRow left right 4) ((combinations 5 (cells left right)).drop 2560) 256 (141,4359,true,true) (142,4614,true,true) (143,4800,true,true) chunk_4_2560 rest_chunk_4_2816
private theorem chunk_4_2304 : (((combinations 5 (cells left right)).drop 2304).take 256).foldlM (checkRow left right 4) (141,4103,true,true) = .ok (141,4359,true,true) := rfl
private theorem rest_chunk_4_2304 : ((combinations 5 (cells left right)).drop 2304).foldlM (checkRow left right 4) (141,4103,true,true) = .ok (143,4800,true,true) :=
  join (checkRow left right 4) ((combinations 5 (cells left right)).drop 2304) 256 (141,4103,true,true) (141,4359,true,true) (143,4800,true,true) chunk_4_2304 rest_chunk_4_2560
private theorem chunk_4_2048 : (((combinations 5 (cells left right)).drop 2048).take 256).foldlM (checkRow left right 4) (141,3847,true,true) = .ok (141,4103,true,true) := rfl
private theorem rest_chunk_4_2048 : ((combinations 5 (cells left right)).drop 2048).foldlM (checkRow left right 4) (141,3847,true,true) = .ok (143,4800,true,true) :=
  join (checkRow left right 4) ((combinations 5 (cells left right)).drop 2048) 256 (141,3847,true,true) (141,4103,true,true) (143,4800,true,true) chunk_4_2048 rest_chunk_4_2304
private theorem chunk_4_1792 : (((combinations 5 (cells left right)).drop 1792).take 256).foldlM (checkRow left right 4) (141,3591,true,true) = .ok (141,3847,true,true) := rfl
private theorem rest_chunk_4_1792 : ((combinations 5 (cells left right)).drop 1792).foldlM (checkRow left right 4) (141,3591,true,true) = .ok (143,4800,true,true) :=
  join (checkRow left right 4) ((combinations 5 (cells left right)).drop 1792) 256 (141,3591,true,true) (141,3847,true,true) (143,4800,true,true) chunk_4_1792 rest_chunk_4_2048
private theorem chunk_4_1536 : (((combinations 5 (cells left right)).drop 1536).take 256).foldlM (checkRow left right 4) (141,3335,true,true) = .ok (141,3591,true,true) := rfl
private theorem rest_chunk_4_1536 : ((combinations 5 (cells left right)).drop 1536).foldlM (checkRow left right 4) (141,3335,true,true) = .ok (143,4800,true,true) :=
  join (checkRow left right 4) ((combinations 5 (cells left right)).drop 1536) 256 (141,3335,true,true) (141,3591,true,true) (143,4800,true,true) chunk_4_1536 rest_chunk_4_1792
private theorem chunk_4_1280 : (((combinations 5 (cells left right)).drop 1280).take 256).foldlM (checkRow left right 4) (141,3079,true,true) = .ok (141,3335,true,true) := rfl
private theorem rest_chunk_4_1280 : ((combinations 5 (cells left right)).drop 1280).foldlM (checkRow left right 4) (141,3079,true,true) = .ok (143,4800,true,true) :=
  join (checkRow left right 4) ((combinations 5 (cells left right)).drop 1280) 256 (141,3079,true,true) (141,3335,true,true) (143,4800,true,true) chunk_4_1280 rest_chunk_4_1536
private theorem chunk_4_1024 : (((combinations 5 (cells left right)).drop 1024).take 256).foldlM (checkRow left right 4) (141,2823,true,true) = .ok (141,3079,true,true) := rfl
private theorem rest_chunk_4_1024 : ((combinations 5 (cells left right)).drop 1024).foldlM (checkRow left right 4) (141,2823,true,true) = .ok (143,4800,true,true) :=
  join (checkRow left right 4) ((combinations 5 (cells left right)).drop 1024) 256 (141,2823,true,true) (141,3079,true,true) (143,4800,true,true) chunk_4_1024 rest_chunk_4_1280
private theorem chunk_4_768 : (((combinations 5 (cells left right)).drop 768).take 256).foldlM (checkRow left right 4) (141,2567,true,true) = .ok (141,2823,true,true) := rfl
private theorem rest_chunk_4_768 : ((combinations 5 (cells left right)).drop 768).foldlM (checkRow left right 4) (141,2567,true,true) = .ok (143,4800,true,true) :=
  join (checkRow left right 4) ((combinations 5 (cells left right)).drop 768) 256 (141,2567,true,true) (141,2823,true,true) (143,4800,true,true) chunk_4_768 rest_chunk_4_1024
private theorem chunk_4_512 : (((combinations 5 (cells left right)).drop 512).take 256).foldlM (checkRow left right 4) (141,2311,true,true) = .ok (141,2567,true,true) := rfl
private theorem rest_chunk_4_512 : ((combinations 5 (cells left right)).drop 512).foldlM (checkRow left right 4) (141,2311,true,true) = .ok (143,4800,true,true) :=
  join (checkRow left right 4) ((combinations 5 (cells left right)).drop 512) 256 (141,2311,true,true) (141,2567,true,true) (143,4800,true,true) chunk_4_512 rest_chunk_4_768
private theorem chunk_4_256 : (((combinations 5 (cells left right)).drop 256).take 256).foldlM (checkRow left right 4) (141,2055,true,true) = .ok (141,2311,true,true) := rfl
private theorem rest_chunk_4_256 : ((combinations 5 (cells left right)).drop 256).foldlM (checkRow left right 4) (141,2055,true,true) = .ok (143,4800,true,true) :=
  join (checkRow left right 4) ((combinations 5 (cells left right)).drop 256) 256 (141,2055,true,true) (141,2311,true,true) (143,4800,true,true) chunk_4_256 rest_chunk_4_512
private theorem chunk_4_0 : (((combinations 5 (cells left right)).drop 0).take 256).foldlM (checkRow left right 4) (140,1800,true,true) = .ok (141,2055,true,true) := rfl
private theorem rest_chunk_4_0 : ((combinations 5 (cells left right)).drop 0).foldlM (checkRow left right 4) (140,1800,true,true) = .ok (143,4800,true,true) :=
  join (checkRow left right 4) ((combinations 5 (cells left right)).drop 0) 256 (140,1800,true,true) (141,2055,true,true) (143,4800,true,true) chunk_4_0 rest_chunk_4_256
private theorem outer_4 : [4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14].foldlM (checkSize left right) (140,1800,true,true) = .ok (217,32550,true,true) :=
  push (checkSize left right) 4 [5, 6, 7, 8, 9, 10, 11, 12, 13, 14] (140,1800,true,true) (143,4800,true,true) (217,32550,true,true) rest_chunk_4_0 outer_5
private theorem chunk_3_1280 : (((combinations 4 (cells left right)).drop 1280).take 256).foldlM (checkRow left right 3) (131,1724,true,true) = .ok (140,1800,true,true) := rfl
private theorem rest_chunk_3_1280 : ((combinations 4 (cells left right)).drop 1280).foldlM (checkRow left right 3) (131,1724,true,true) = .ok (140,1800,true,true) :=
  join (checkRow left right 3) ((combinations 4 (cells left right)).drop 1280) 256 (131,1724,true,true) (140,1800,true,true) (140,1800,true,true) chunk_3_1280 rfl
private theorem chunk_3_1024 : (((combinations 4 (cells left right)).drop 1024).take 256).foldlM (checkRow left right 3) (120,1479,true,true) = .ok (131,1724,true,true) := rfl
private theorem rest_chunk_3_1024 : ((combinations 4 (cells left right)).drop 1024).foldlM (checkRow left right 3) (120,1479,true,true) = .ok (140,1800,true,true) :=
  join (checkRow left right 3) ((combinations 4 (cells left right)).drop 1024) 256 (120,1479,true,true) (131,1724,true,true) (140,1800,true,true) chunk_3_1024 rest_chunk_3_1280
private theorem chunk_3_768 : (((combinations 4 (cells left right)).drop 768).take 256).foldlM (checkRow left right 3) (118,1225,true,true) = .ok (120,1479,true,true) := rfl
private theorem rest_chunk_3_768 : ((combinations 4 (cells left right)).drop 768).foldlM (checkRow left right 3) (118,1225,true,true) = .ok (140,1800,true,true) :=
  join (checkRow left right 3) ((combinations 4 (cells left right)).drop 768) 256 (118,1225,true,true) (120,1479,true,true) (140,1800,true,true) chunk_3_768 rest_chunk_3_1024
private theorem chunk_3_512 : (((combinations 4 (cells left right)).drop 512).take 256).foldlM (checkRow left right 3) (113,974,true,true) = .ok (118,1225,true,true) := rfl
private theorem rest_chunk_3_512 : ((combinations 4 (cells left right)).drop 512).foldlM (checkRow left right 3) (113,974,true,true) = .ok (140,1800,true,true) :=
  join (checkRow left right 3) ((combinations 4 (cells left right)).drop 512) 256 (113,974,true,true) (118,1225,true,true) (140,1800,true,true) chunk_3_512 rest_chunk_3_768
private theorem chunk_3_256 : (((combinations 4 (cells left right)).drop 256).take 256).foldlM (checkRow left right 3) (107,724,true,true) = .ok (113,974,true,true) := rfl
private theorem rest_chunk_3_256 : ((combinations 4 (cells left right)).drop 256).foldlM (checkRow left right 3) (107,724,true,true) = .ok (140,1800,true,true) :=
  join (checkRow left right 3) ((combinations 4 (cells left right)).drop 256) 256 (107,724,true,true) (113,974,true,true) (140,1800,true,true) chunk_3_256 rest_chunk_3_512
private theorem chunk_3_0 : (((combinations 4 (cells left right)).drop 0).take 256).foldlM (checkRow left right 3) (95,480,true,true) = .ok (107,724,true,true) := rfl
private theorem rest_chunk_3_0 : ((combinations 4 (cells left right)).drop 0).foldlM (checkRow left right 3) (95,480,true,true) = .ok (140,1800,true,true) :=
  join (checkRow left right 3) ((combinations 4 (cells left right)).drop 0) 256 (95,480,true,true) (107,724,true,true) (140,1800,true,true) chunk_3_0 rest_chunk_3_256
private theorem outer_3 : [3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14].foldlM (checkSize left right) (95,480,true,true) = .ok (217,32550,true,true) :=
  push (checkSize left right) 3 [4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14] (95,480,true,true) (140,1800,true,true) (217,32550,true,true) rest_chunk_3_0 outer_4
private theorem chunk_2_256 : (((combinations 3 (cells left right)).drop 256).take 256).foldlM (checkRow left right 2) (73,303,true,true) = .ok (95,480,true,true) := rfl
private theorem rest_chunk_2_256 : ((combinations 3 (cells left right)).drop 256).foldlM (checkRow left right 2) (73,303,true,true) = .ok (95,480,true,true) :=
  join (checkRow left right 2) ((combinations 3 (cells left right)).drop 256) 256 (73,303,true,true) (95,480,true,true) (95,480,true,true) chunk_2_256 rfl
private theorem chunk_2_0 : (((combinations 3 (cells left right)).drop 0).take 256).foldlM (checkRow left right 2) (60,60,true,true) = .ok (73,303,true,true) := rfl
private theorem rest_chunk_2_0 : ((combinations 3 (cells left right)).drop 0).foldlM (checkRow left right 2) (60,60,true,true) = .ok (95,480,true,true) :=
  join (checkRow left right 2) ((combinations 3 (cells left right)).drop 0) 256 (60,60,true,true) (73,303,true,true) (95,480,true,true) chunk_2_0 rest_chunk_2_256
private theorem outer_2 : [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14].foldlM (checkSize left right) (60,60,true,true) = .ok (217,32550,true,true) :=
  push (checkSize left right) 2 [3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14] (60,60,true,true) (95,480,true,true) (217,32550,true,true) rest_chunk_2_0 outer_3
private theorem chunk_1_0 : (((combinations 2 (cells left right)).drop 0).take 256).foldlM (checkRow left right 1) (15,0,true,true) = .ok (60,60,true,true) := rfl
private theorem rest_chunk_1_0 : ((combinations 2 (cells left right)).drop 0).foldlM (checkRow left right 1) (15,0,true,true) = .ok (60,60,true,true) :=
  join (checkRow left right 1) ((combinations 2 (cells left right)).drop 0) 256 (15,0,true,true) (60,60,true,true) (60,60,true,true) chunk_1_0 rfl
private theorem outer_1 : [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14].foldlM (checkSize left right) (15,0,true,true) = .ok (217,32550,true,true) :=
  push (checkSize left right) 1 [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14] (15,0,true,true) (60,60,true,true) (217,32550,true,true) rest_chunk_1_0 outer_2
private theorem chunk_0_0 : (((combinations 1 (cells left right)).drop 0).take 256).foldlM (checkRow left right 0) (0,0,true,true) = .ok (15,0,true,true) := rfl
private theorem rest_chunk_0_0 : ((combinations 1 (cells left right)).drop 0).foldlM (checkRow left right 0) (0,0,true,true) = .ok (15,0,true,true) :=
  join (checkRow left right 0) ((combinations 1 (cells left right)).drop 0) 256 (0,0,true,true) (15,0,true,true) (15,0,true,true) chunk_0_0 rfl
private theorem outer_0 : [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14].foldlM (checkSize left right) (0,0,true,true) = .ok (217,32550,true,true) :=
  push (checkSize left right) 0 [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14] (0,0,true,true) (15,0,true,true) (217,32550,true,true) rest_chunk_0_0 outer_1
theorem originalThreeByFive : jointSubsetCensus (.integer 3) (.integer 5)=
 .ok ⟨3,5,15,32767,217,32550,217,true,true,true,true⟩ := assembled outer_0
#print axioms originalThreeByFive
end SFT.Physics.QuantumSupportJointThreeFiveProof
