import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.CopolymerCompositionGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Word where
  | rejected | admitted

def wordName : Word → String
  | .rejected => "composition-without-sequence"
  | .admitted => "complete-ordered-monomer-word"

inductive Labels where
  | rejected | admitted

def labelsName : Labels → String
  | .rejected => "anonymous-repeat-count"
  | .admitted => "held-monomer-identities"

inductive Counts where
  | rejected | admitted

def countsName : Counts → String
  | .rejected => "selected-monomer-fractions"
  | .admitted => "complete-positive-label-count-vector"

inductive Composition where
  | rejected | admitted

def compositionName : Composition → String
  | .rejected => "rounded-percentages"
  | .admitted => "exact-label-count-over-word-length"

inductive Sequence where
  | rejected | admitted

def sequenceName : Sequence → String
  | .rejected => "random-sequence-premise"
  | .admitted => "every-position-and-neighbour-relation-retained"

inductive Population where
  | rejected | admitted

def populationName : Population → String
  | .rejected => "one-word-replaces-sample"
  | .admitted => "word-and-sample-boundaries-separated"

inductive Extension where
  | rejected | admitted

def extensionName : Extension → String
  | .rejected => "retroactive-sequence-fit"
  | .admitted => "append-one-held-label-extension"

inductive Certificate where
  | rejected | admitted

def certificateName : Certificate → String
  | .rejected => "composition-only-output"
  | .admitted => "word-counts-ratios-sequence-and-boundary-trace"

set_option genInjectivity false in
structure Candidate where
  word : Word
  labels : Labels
  counts : Counts
  composition : Composition
  sequence : Sequence
  population : Population
  extension : Extension
  certificate : Certificate

theorem Candidate.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 y0 y1 y2 y3 y4 y5 y6 y7} (h : Candidate.mk x0 x1 x2 x3 x4 x5 x6 x7 = Candidate.mk y0 y1 y2 y3 y4 y5 y6 y7) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Candidate.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 y0 y1 y2 y3 y4 y5 y6 y7} : Candidate.mk x0 x1 x2 x3 x4 x5 x6 x7 = Candidate.mk y0 y1 y2 y3 y4 y5 y6 y7 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 := by
  constructor
  · exact Candidate.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    cases h7
    rfl


def sourceFields (c : Candidate) : List String := [wordName c.word, labelsName c.labels, countsName c.counts, compositionName c.composition, sequenceName c.sequence, populationName c.population, extensionName c.extension, certificateName c.certificate]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "word=" (wordName c.word), SFT.Host.Text.append "labels=" (labelsName c.labels), SFT.Host.Text.append "counts=" (countsName c.counts), SFT.Host.Text.append "composition=" (compositionName c.composition), SFT.Host.Text.append "sequence=" (sequenceName c.sequence), SFT.Host.Text.append "population=" (populationName c.population), SFT.Host.Text.append "extension=" (extensionName c.extension), SFT.Host.Text.append "certificate=" (certificateName c.certificate)]
def survivorId : String := "complete-ordered-monomer-word__held-monomer-identities__complete-positive-label-count-vector__exact-label-count-over-word-length__every-position-and-neighbour-relation-retained__word-and-sample-boundaries-separated__append-one-held-label-extension__word-counts-ratios-sequence-and-boundary-trace"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (wordName c.word) "complete-ordered-monomer-word" &&
  SFT.Host.Text.equal (labelsName c.labels) "held-monomer-identities" &&
  SFT.Host.Text.equal (countsName c.counts) "complete-positive-label-count-vector" &&
  SFT.Host.Text.equal (compositionName c.composition) "exact-label-count-over-word-length" &&
  SFT.Host.Text.equal (sequenceName c.sequence) "every-position-and-neighbour-relation-retained" &&
  SFT.Host.Text.equal (populationName c.population) "word-and-sample-boundaries-separated" &&
  SFT.Host.Text.equal (extensionName c.extension) "append-one-held-label-extension" &&
  SFT.Host.Text.equal (certificateName c.certificate) "word-counts-ratios-sequence-and-boundary-trace"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (wordName c.word) "complete-ordered-monomer-word") then "composition-without-sequence closes a distinction required by word." else
  if !(SFT.Host.Text.equal (labelsName c.labels) "held-monomer-identities") then "anonymous-repeat-count closes a distinction required by labels." else
  if !(SFT.Host.Text.equal (countsName c.counts) "complete-positive-label-count-vector") then "selected-monomer-fractions closes a distinction required by counts." else
  if !(SFT.Host.Text.equal (compositionName c.composition) "exact-label-count-over-word-length") then "rounded-percentages closes a distinction required by composition." else
  if !(SFT.Host.Text.equal (sequenceName c.sequence) "every-position-and-neighbour-relation-retained") then "random-sequence-premise closes a distinction required by sequence." else
  if !(SFT.Host.Text.equal (populationName c.population) "word-and-sample-boundaries-separated") then "one-word-replaces-sample closes a distinction required by population." else
  if !(SFT.Host.Text.equal (extensionName c.extension) "append-one-held-label-extension") then "retroactive-sequence-fit closes a distinction required by extension." else
  if !(SFT.Host.Text.equal (certificateName c.certificate) "word-counts-ratios-sequence-and-boundary-trace") then "composition-only-output closes a distinction required by certificate." else
  "complete-ordered-monomer-word__held-monomer-identities__complete-positive-label-count-vector__exact-label-count-over-word-length__every-position-and-neighbour-relation-retained__word-and-sample-boundaries-separated__append-one-held-label-extension__word-counts-ratios-sequence-and-boundary-trace"

def generationRule : String := "Generate the literal product of the eight frozen POLY-007 decisions."
def grammarBoundary : String := "The eight POLY-007 dimensions exhaust the registered carrier, operation, boundary and certificate distinctions."

def candidates : List Candidate :=
  ([Word.rejected,Word.admitted]).flatMap fun word =>
  ([Labels.rejected,Labels.admitted]).flatMap fun labels =>
  ([Counts.rejected,Counts.admitted]).flatMap fun counts =>
  ([Composition.rejected,Composition.admitted]).flatMap fun composition =>
  ([Sequence.rejected,Sequence.admitted]).flatMap fun sequence =>
  ([Population.rejected,Population.admitted]).flatMap fun population =>
  ([Extension.rejected,Extension.admitted]).flatMap fun extension =>
  ([Certificate.rejected,Certificate.admitted]).map fun certificate =>
  ⟨word,labels,counts,composition,sequence,population,extension,certificate⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk word labels counts composition sequence population extension certificate =>
    have hword : word ∈ [Word.rejected,Word.admitted] := by
      cases word <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hlabels : labels ∈ [Labels.rejected,Labels.admitted] := by
      cases labels <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcounts : counts ∈ [Counts.rejected,Counts.admitted] := by
      cases counts <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcomposition : composition ∈ [Composition.rejected,Composition.admitted] := by
      cases composition <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hsequence : sequence ∈ [Sequence.rejected,Sequence.admitted] := by
      cases sequence <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hpopulation : population ∈ [Population.rejected,Population.admitted] := by
      cases population <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hextension : extension ∈ [Extension.rejected,Extension.admitted] := by
      cases extension <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcertificate : certificate ∈ [Certificate.rejected,Certificate.admitted] := by
      cases certificate <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ word _ hword
    apply CommonRefinement.memFlatMap _ _ labels _ hlabels
    apply CommonRefinement.memFlatMap _ _ counts _ hcounts
    apply CommonRefinement.memFlatMap _ _ composition _ hcomposition
    apply CommonRefinement.memFlatMap _ _ sequence _ hsequence
    apply CommonRefinement.memFlatMap _ _ population _ hpopulation
    apply CommonRefinement.memFlatMap _ _ extension _ hextension
    exact Count.TraceDerivation.memMap _ certificate _ hcertificate

theorem sourceDecisionBlock0000 (sequence : Sequence) (population : Population) (extension : Extension) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,sequence,population,extension,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,sequence,population,extension,certificate⟩ := by
 cases sequence <;> cases population <;> cases extension <;> cases certificate <;> rfl

theorem sourceDecisionBlock0001 (sequence : Sequence) (population : Population) (extension : Extension) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,sequence,population,extension,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,sequence,population,extension,certificate⟩ := by
 cases sequence <;> cases population <;> cases extension <;> cases certificate <;> rfl

theorem sourceDecisionBlock0010 (sequence : Sequence) (population : Population) (extension : Extension) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,sequence,population,extension,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,sequence,population,extension,certificate⟩ := by
 cases sequence <;> cases population <;> cases extension <;> cases certificate <;> rfl

theorem sourceDecisionBlock0011 (sequence : Sequence) (population : Population) (extension : Extension) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,sequence,population,extension,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,sequence,population,extension,certificate⟩ := by
 cases sequence <;> cases population <;> cases extension <;> cases certificate <;> rfl

theorem sourceDecisionBlock0100 (sequence : Sequence) (population : Population) (extension : Extension) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,sequence,population,extension,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,sequence,population,extension,certificate⟩ := by
 cases sequence <;> cases population <;> cases extension <;> cases certificate <;> rfl

theorem sourceDecisionBlock0101 (sequence : Sequence) (population : Population) (extension : Extension) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,sequence,population,extension,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,sequence,population,extension,certificate⟩ := by
 cases sequence <;> cases population <;> cases extension <;> cases certificate <;> rfl

theorem sourceDecisionBlock0110 (sequence : Sequence) (population : Population) (extension : Extension) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,sequence,population,extension,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,sequence,population,extension,certificate⟩ := by
 cases sequence <;> cases population <;> cases extension <;> cases certificate <;> rfl

theorem sourceDecisionBlock0111 (sequence : Sequence) (population : Population) (extension : Extension) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,sequence,population,extension,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,sequence,population,extension,certificate⟩ := by
 cases sequence <;> cases population <;> cases extension <;> cases certificate <;> rfl

theorem sourceDecisionBlock1000 (sequence : Sequence) (population : Population) (extension : Extension) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,sequence,population,extension,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,sequence,population,extension,certificate⟩ := by
 cases sequence <;> cases population <;> cases extension <;> cases certificate <;> rfl

theorem sourceDecisionBlock1001 (sequence : Sequence) (population : Population) (extension : Extension) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,sequence,population,extension,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,sequence,population,extension,certificate⟩ := by
 cases sequence <;> cases population <;> cases extension <;> cases certificate <;> rfl

theorem sourceDecisionBlock1010 (sequence : Sequence) (population : Population) (extension : Extension) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,sequence,population,extension,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,sequence,population,extension,certificate⟩ := by
 cases sequence <;> cases population <;> cases extension <;> cases certificate <;> rfl

theorem sourceDecisionBlock1011 (sequence : Sequence) (population : Population) (extension : Extension) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,sequence,population,extension,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,sequence,population,extension,certificate⟩ := by
 cases sequence <;> cases population <;> cases extension <;> cases certificate <;> rfl

theorem sourceDecisionBlock1100 (sequence : Sequence) (population : Population) (extension : Extension) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,sequence,population,extension,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,sequence,population,extension,certificate⟩ := by
 cases sequence <;> cases population <;> cases extension <;> cases certificate <;> rfl

theorem sourceDecisionBlock1101 (sequence : Sequence) (population : Population) (extension : Extension) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,sequence,population,extension,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,sequence,population,extension,certificate⟩ := by
 cases sequence <;> cases population <;> cases extension <;> cases certificate <;> rfl

theorem sourceDecisionBlock1110 (sequence : Sequence) (population : Population) (extension : Extension) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,sequence,population,extension,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,sequence,population,extension,certificate⟩ := by
 cases sequence <;> cases population <;> cases extension <;> cases certificate <;> rfl

theorem sourceDecisionBlock1111 (sequence : Sequence) (population : Population) (extension : Extension) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,sequence,population,extension,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,sequence,population,extension,certificate⟩ := by
 cases sequence <;> cases population <;> cases extension <;> cases certificate <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk word labels counts composition sequence population extension certificate =>
  cases word <;> cases labels <;> cases counts <;> cases composition
  · exact sourceDecisionBlock0000 sequence population extension certificate
  · exact sourceDecisionBlock0001 sequence population extension certificate
  · exact sourceDecisionBlock0010 sequence population extension certificate
  · exact sourceDecisionBlock0011 sequence population extension certificate
  · exact sourceDecisionBlock0100 sequence population extension certificate
  · exact sourceDecisionBlock0101 sequence population extension certificate
  · exact sourceDecisionBlock0110 sequence population extension certificate
  · exact sourceDecisionBlock0111 sequence population extension certificate
  · exact sourceDecisionBlock1000 sequence population extension certificate
  · exact sourceDecisionBlock1001 sequence population extension certificate
  · exact sourceDecisionBlock1010 sequence population extension certificate
  · exact sourceDecisionBlock1011 sequence population extension certificate
  · exact sourceDecisionBlock1100 sequence population extension certificate
  · exact sourceDecisionBlock1101 sequence population extension certificate
  · exact sourceDecisionBlock1110 sequence population extension certificate
  · exact sourceDecisionBlock1111 sequence population extension certificate

theorem wordCriterion (value : Word) : SFT.Host.Text.equal (wordName value) "complete-ordered-monomer-word" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem labelsCriterion (value : Labels) : SFT.Host.Text.equal (labelsName value) "held-monomer-identities" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem countsCriterion (value : Counts) : SFT.Host.Text.equal (countsName value) "complete-positive-label-count-vector" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem compositionCriterion (value : Composition) : SFT.Host.Text.equal (compositionName value) "exact-label-count-over-word-length" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem sequenceCriterion (value : Sequence) : SFT.Host.Text.equal (sequenceName value) "every-position-and-neighbour-relation-retained" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem populationCriterion (value : Population) : SFT.Host.Text.equal (populationName value) "word-and-sample-boundaries-separated" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem extensionCriterion (value : Extension) : SFT.Host.Text.equal (extensionName value) "append-one-held-label-extension" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem certificateCriterion (value : Certificate) : SFT.Host.Text.equal (certificateName value) "word-counts-ratios-sequence-and-boundary-trace" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [wordCriterion, labelsCriterion, countsCriterion, compositionCriterion, sequenceCriterion, populationCriterion, extensionCriterion, certificateCriterion]
  cases c with
  | mk word labels counts composition sequence population extension certificate =>
    cases word <;> cases labels <;> cases counts <;> cases composition <;> cases sequence <;> cases population <;> cases extension <;> cases certificate
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.word = .admitted ∧ c.labels = .admitted ∧ c.counts = .admitted ∧ c.composition = .admitted ∧ c.sequence = .admitted ∧ c.population = .admitted ∧ c.extension = .admitted ∧ c.certificate = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk word labels counts composition sequence population extension certificate =>
      obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩ := h
      cases h0; cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7
      rfl

theorem word_rejected_rejected (c : Candidate) (h : c.word = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.word eq
    rw [h] at field
    cases field

theorem labels_rejected_rejected (c : Candidate) (h : c.labels = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.labels eq
    rw [h] at field
    cases field

theorem counts_rejected_rejected (c : Candidate) (h : c.counts = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.counts eq
    rw [h] at field
    cases field

theorem composition_rejected_rejected (c : Candidate) (h : c.composition = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.composition eq
    rw [h] at field
    cases field

theorem sequence_rejected_rejected (c : Candidate) (h : c.sequence = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.sequence eq
    rw [h] at field
    cases field

theorem population_rejected_rejected (c : Candidate) (h : c.population = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.population eq
    rw [h] at field
    cases field

theorem extension_rejected_rejected (c : Candidate) (h : c.extension = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.extension eq
    rw [h] at field
    cases field

theorem certificate_rejected_rejected (c : Candidate) (h : c.certificate = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.certificate eq
    rw [h] at field
    cases field

end SFT.Chemistry.CopolymerCompositionGrammar
