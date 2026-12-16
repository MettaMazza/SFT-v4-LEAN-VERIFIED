import Lean
import SFT.Chemistry.StateEnergyOrder

namespace SFT.Biology.CodonCounts

set_option maxRecDepth 20000
set_option maxHeartbeats 20000000

abbrev Symbol := Nat × Nat
abbrev Word := Symbol × Symbol × Symbol
abbrev Prefix := Symbol × Symbol
abbrev Box := Prefix × List Word

def labels : List Nat := [1, 2]

def heldPairAlphabet : List Symbol :=
  labels.flatMap fun a => labels.map fun b => (a, b)

def codonWords : List Word :=
  heldPairAlphabet.flatMap fun a =>
    heldPairAlphabet.flatMap fun b =>
      heldPairAlphabet.map fun c => (a, b, c)

def wordPrefix (word : Word) : Prefix := (word.1, word.2.1)

def insertWord : List Box → Word → List Box
  | [], word => [(wordPrefix word, [word])]
  | (key, words) :: rest, word =>
    if key == wordPrefix word then (key, words ++ [word]) :: rest
    else (key, words) :: insertWord rest word

def codonBoxes : List Box := codonWords.foldl insertWord []

def boxWidths : List Nat :=
  SFT.Chemistry.StateEnergyOrder.sortPositions
    (codonBoxes.map fun box => box.2.length).eraseDups

def partitionWords : List Word := codonBoxes.flatMap Prod.snd

section
set_option backward.match.sparseCases false
private def separated : List Std.Format → Std.Format
  | [] => .nil
  | a::as => as.foldl (fun x y => x ++ Std.Format.text "," ++ Std.Format.line ++ y) a

private def atomList {α : Type} [Repr α] : List α → Std.Format
  | [] => "[]"
  | xs => Std.Format.bracketFill "[" (separated (xs.map repr)) "]"

local instance : Repr (List Nat) := ⟨fun xs _ => atomList xs⟩

set_option genInjectivity false in
structure Certificate where
  heldDistinctions : Nat
  alphabetCount : Nat
  wordLength : Nat
  codonCount : Nat
  boxCount : Nat
  boxWidths : List Nat
  alphabetComplete : Bool
  codonCensusComplete : Bool
  partitionComplete : Bool
  eachWordOnce : Bool
  deriving BEq, Repr
end

theorem Certificate.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9} (h : Certificate.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 = Certificate.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Certificate.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9} : Certificate.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 = Certificate.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 := by
  constructor
  · exact Certificate.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    cases h7
    cases h8
    cases h9
    rfl


def exactCodonCertificate : Certificate := {
  heldDistinctions := 2
  alphabetCount := heldPairAlphabet.length
  wordLength := 3
  codonCount := codonWords.length
  boxCount := codonBoxes.length
  boxWidths := boxWidths
  alphabetComplete := heldPairAlphabet.eraseDups.length == 4
  codonCensusComplete := codonWords.eraseDups.length == 64
  partitionComplete := (codonBoxes.map fun box => box.2.length).foldl Nat.add 0 == codonWords.length
  eachWordOnce := partitionWords.eraseDups.length == codonWords.length
}

def expectedCertificate : Certificate :=
  ⟨2, 4, 3, 64, 16, [4], true, true, true, true⟩

def validateStructuralCounts : Except String Unit :=
  if exactCodonCertificate == expectedCertificate then .ok ()
  else .error "exact Biology codon certificate failed"

theorem alphabetEnumeration : heldPairAlphabet = [(1, 1), (1, 2), (2, 1), (2, 2)] := by rfl
theorem fourSymbols : heldPairAlphabet.length = 4 := by rfl
theorem alphabetDistinct : heldPairAlphabet.Nodup := by decide
theorem sixtyFourWords : codonWords.length = 64 := by rfl
theorem wordsDistinct : codonWords.Nodup := by decide
theorem sixteenBoxes : codonBoxes.length = 16 := by rfl
theorem fourWordsPerBox : boxWidths = [4] := by rfl
theorem partitionReconstructsWords : partitionWords = codonWords := by rfl
theorem completeCertificate : exactCodonCertificate = expectedCertificate := by
  unfold exactCodonCertificate
  rw [fourWordsPerBox]
  rfl
theorem structuralCountsValidated : validateStructuralCounts = .ok () := by
  unfold validateStructuralCounts
  rw [completeCertificate]
  rfl

end SFT.Biology.CodonCounts
