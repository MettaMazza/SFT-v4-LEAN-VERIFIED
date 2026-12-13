import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.PolymerDegradationGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Source where
  | rejected | admitted

def sourceName : Source → String
  | .rejected => "mass-loss-curve-only"
  | .admitted => "complete-held-polymer-source-carrier"

inductive Moves where
  | rejected | admitted

def movesName : Moves → String
  | .rejected => "one-global-degradation-rate"
  | .admitted => "registered-scission-transfer-unzip-and-crosslink-transitions"

inductive Paths where
  | rejected | admitted

def pathsName : Paths → String
  | .rejected => "dominant-product-path"
  | .admitted => "all-simple-generated-product-paths"

inductive Fragments where
  | rejected | admitted

def fragmentsName : Fragments → String
  | .rejected => "unidentified-residue"
  | .admitted => "complete-terminal-fragment-identities"

inductive Released where
  | rejected | admitted

def releasedName : Released → String
  | .rejected => "lost-mass-placeholder"
  | .admitted => "explicit-released-product-carriers"

inductive Balance where
  | rejected | admitted

def balanceName : Balance → String
  | .rejected => "approximate-mass-closure"
  | .admitted => "exact-repeat-unit-carrier-conservation"

inductive Conditions where
  | rejected | admitted

def conditionsName : Conditions → String
  | .rejected => "condition-free-mechanism"
  | .admitted => "time-temperature-environment-boundary-retained"

inductive Certificate where
  | rejected | admitted

def certificateName : Certificate → String
  | .rejected => "remaining-mass-only"
  | .admitted => "source-moves-paths-products-balance-and-condition-trace"

set_option genInjectivity false in
structure Candidate where
  source : Source
  moves : Moves
  paths : Paths
  fragments : Fragments
  released : Released
  balance : Balance
  conditions : Conditions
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


def sourceFields (c : Candidate) : List String := [sourceName c.source, movesName c.moves, pathsName c.paths, fragmentsName c.fragments, releasedName c.released, balanceName c.balance, conditionsName c.conditions, certificateName c.certificate]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "source=" (sourceName c.source), SFT.Host.Text.append "moves=" (movesName c.moves), SFT.Host.Text.append "paths=" (pathsName c.paths), SFT.Host.Text.append "fragments=" (fragmentsName c.fragments), SFT.Host.Text.append "released=" (releasedName c.released), SFT.Host.Text.append "balance=" (balanceName c.balance), SFT.Host.Text.append "conditions=" (conditionsName c.conditions), SFT.Host.Text.append "certificate=" (certificateName c.certificate)]
def survivorId : String := "complete-held-polymer-source-carrier__registered-scission-transfer-unzip-and-crosslink-transitions__all-simple-generated-product-paths__complete-terminal-fragment-identities__explicit-released-product-carriers__exact-repeat-unit-carrier-conservation__time-temperature-environment-boundary-retained__source-moves-paths-products-balance-and-condition-trace"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (sourceName c.source) "complete-held-polymer-source-carrier" &&
  SFT.Host.Text.equal (movesName c.moves) "registered-scission-transfer-unzip-and-crosslink-transitions" &&
  SFT.Host.Text.equal (pathsName c.paths) "all-simple-generated-product-paths" &&
  SFT.Host.Text.equal (fragmentsName c.fragments) "complete-terminal-fragment-identities" &&
  SFT.Host.Text.equal (releasedName c.released) "explicit-released-product-carriers" &&
  SFT.Host.Text.equal (balanceName c.balance) "exact-repeat-unit-carrier-conservation" &&
  SFT.Host.Text.equal (conditionsName c.conditions) "time-temperature-environment-boundary-retained" &&
  SFT.Host.Text.equal (certificateName c.certificate) "source-moves-paths-products-balance-and-condition-trace"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (sourceName c.source) "complete-held-polymer-source-carrier") then "mass-loss-curve-only closes a distinction required by source." else
  if !(SFT.Host.Text.equal (movesName c.moves) "registered-scission-transfer-unzip-and-crosslink-transitions") then "one-global-degradation-rate closes a distinction required by moves." else
  if !(SFT.Host.Text.equal (pathsName c.paths) "all-simple-generated-product-paths") then "dominant-product-path closes a distinction required by paths." else
  if !(SFT.Host.Text.equal (fragmentsName c.fragments) "complete-terminal-fragment-identities") then "unidentified-residue closes a distinction required by fragments." else
  if !(SFT.Host.Text.equal (releasedName c.released) "explicit-released-product-carriers") then "lost-mass-placeholder closes a distinction required by released." else
  if !(SFT.Host.Text.equal (balanceName c.balance) "exact-repeat-unit-carrier-conservation") then "approximate-mass-closure closes a distinction required by balance." else
  if !(SFT.Host.Text.equal (conditionsName c.conditions) "time-temperature-environment-boundary-retained") then "condition-free-mechanism closes a distinction required by conditions." else
  if !(SFT.Host.Text.equal (certificateName c.certificate) "source-moves-paths-products-balance-and-condition-trace") then "remaining-mass-only closes a distinction required by certificate." else
  "complete-held-polymer-source-carrier__registered-scission-transfer-unzip-and-crosslink-transitions__all-simple-generated-product-paths__complete-terminal-fragment-identities__explicit-released-product-carriers__exact-repeat-unit-carrier-conservation__time-temperature-environment-boundary-retained__source-moves-paths-products-balance-and-condition-trace"

def generationRule : String := "Generate the literal product of the eight frozen POLY-012 decisions."
def grammarBoundary : String := "The eight POLY-012 dimensions exhaust the registered carrier, operation, boundary and certificate distinctions."

def candidates : List Candidate :=
  ([Source.rejected,Source.admitted]).flatMap fun source =>
  ([Moves.rejected,Moves.admitted]).flatMap fun moves =>
  ([Paths.rejected,Paths.admitted]).flatMap fun paths =>
  ([Fragments.rejected,Fragments.admitted]).flatMap fun fragments =>
  ([Released.rejected,Released.admitted]).flatMap fun released =>
  ([Balance.rejected,Balance.admitted]).flatMap fun balance =>
  ([Conditions.rejected,Conditions.admitted]).flatMap fun conditions =>
  ([Certificate.rejected,Certificate.admitted]).map fun certificate =>
  ⟨source,moves,paths,fragments,released,balance,conditions,certificate⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk source moves paths fragments released balance conditions certificate =>
    have hsource : source ∈ [Source.rejected,Source.admitted] := by
      cases source <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hmoves : moves ∈ [Moves.rejected,Moves.admitted] := by
      cases moves <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hpaths : paths ∈ [Paths.rejected,Paths.admitted] := by
      cases paths <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hfragments : fragments ∈ [Fragments.rejected,Fragments.admitted] := by
      cases fragments <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hreleased : released ∈ [Released.rejected,Released.admitted] := by
      cases released <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hbalance : balance ∈ [Balance.rejected,Balance.admitted] := by
      cases balance <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hconditions : conditions ∈ [Conditions.rejected,Conditions.admitted] := by
      cases conditions <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcertificate : certificate ∈ [Certificate.rejected,Certificate.admitted] := by
      cases certificate <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ source _ hsource
    apply CommonRefinement.memFlatMap _ _ moves _ hmoves
    apply CommonRefinement.memFlatMap _ _ paths _ hpaths
    apply CommonRefinement.memFlatMap _ _ fragments _ hfragments
    apply CommonRefinement.memFlatMap _ _ released _ hreleased
    apply CommonRefinement.memFlatMap _ _ balance _ hbalance
    apply CommonRefinement.memFlatMap _ _ conditions _ hconditions
    exact Count.TraceDerivation.memMap _ certificate _ hcertificate

theorem sourceDecisionBlock0000 (released : Released) (balance : Balance) (conditions : Conditions) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,released,balance,conditions,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,released,balance,conditions,certificate⟩ := by
 cases released <;> cases balance <;> cases conditions <;> cases certificate <;> rfl

theorem sourceDecisionBlock0001 (released : Released) (balance : Balance) (conditions : Conditions) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,released,balance,conditions,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,released,balance,conditions,certificate⟩ := by
 cases released <;> cases balance <;> cases conditions <;> cases certificate <;> rfl

theorem sourceDecisionBlock0010 (released : Released) (balance : Balance) (conditions : Conditions) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,released,balance,conditions,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,released,balance,conditions,certificate⟩ := by
 cases released <;> cases balance <;> cases conditions <;> cases certificate <;> rfl

theorem sourceDecisionBlock0011 (released : Released) (balance : Balance) (conditions : Conditions) (certificate : Certificate) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,released,balance,conditions,certificate⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,released,balance,conditions,certificate⟩ := by
 cases released <;> cases balance <;> cases conditions <;> cases certificate <;> rfl

theorem sourceDecisionBlock0100 (released : Released) (balance : Balance) (conditions : Conditions) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,released,balance,conditions,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,released,balance,conditions,certificate⟩ := by
 cases released <;> cases balance <;> cases conditions <;> cases certificate <;> rfl

theorem sourceDecisionBlock0101 (released : Released) (balance : Balance) (conditions : Conditions) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,released,balance,conditions,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,released,balance,conditions,certificate⟩ := by
 cases released <;> cases balance <;> cases conditions <;> cases certificate <;> rfl

theorem sourceDecisionBlock0110 (released : Released) (balance : Balance) (conditions : Conditions) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,released,balance,conditions,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,released,balance,conditions,certificate⟩ := by
 cases released <;> cases balance <;> cases conditions <;> cases certificate <;> rfl

theorem sourceDecisionBlock0111 (released : Released) (balance : Balance) (conditions : Conditions) (certificate : Certificate) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,released,balance,conditions,certificate⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,released,balance,conditions,certificate⟩ := by
 cases released <;> cases balance <;> cases conditions <;> cases certificate <;> rfl

theorem sourceDecisionBlock1000 (released : Released) (balance : Balance) (conditions : Conditions) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,released,balance,conditions,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,released,balance,conditions,certificate⟩ := by
 cases released <;> cases balance <;> cases conditions <;> cases certificate <;> rfl

theorem sourceDecisionBlock1001 (released : Released) (balance : Balance) (conditions : Conditions) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,released,balance,conditions,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,released,balance,conditions,certificate⟩ := by
 cases released <;> cases balance <;> cases conditions <;> cases certificate <;> rfl

theorem sourceDecisionBlock1010 (released : Released) (balance : Balance) (conditions : Conditions) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,released,balance,conditions,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,released,balance,conditions,certificate⟩ := by
 cases released <;> cases balance <;> cases conditions <;> cases certificate <;> rfl

theorem sourceDecisionBlock1011 (released : Released) (balance : Balance) (conditions : Conditions) (certificate : Certificate) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,released,balance,conditions,certificate⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,released,balance,conditions,certificate⟩ := by
 cases released <;> cases balance <;> cases conditions <;> cases certificate <;> rfl

theorem sourceDecisionBlock1100 (released : Released) (balance : Balance) (conditions : Conditions) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,released,balance,conditions,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,released,balance,conditions,certificate⟩ := by
 cases released <;> cases balance <;> cases conditions <;> cases certificate <;> rfl

theorem sourceDecisionBlock1101 (released : Released) (balance : Balance) (conditions : Conditions) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,released,balance,conditions,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,released,balance,conditions,certificate⟩ := by
 cases released <;> cases balance <;> cases conditions <;> cases certificate <;> rfl

theorem sourceDecisionBlock1110 (released : Released) (balance : Balance) (conditions : Conditions) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,released,balance,conditions,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,released,balance,conditions,certificate⟩ := by
 cases released <;> cases balance <;> cases conditions <;> cases certificate <;> rfl

theorem sourceDecisionBlock1111 (released : Released) (balance : Balance) (conditions : Conditions) (certificate : Certificate) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,released,balance,conditions,certificate⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,released,balance,conditions,certificate⟩ := by
 cases released <;> cases balance <;> cases conditions <;> cases certificate <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk source moves paths fragments released balance conditions certificate =>
  cases source <;> cases moves <;> cases paths <;> cases fragments
  · exact sourceDecisionBlock0000 released balance conditions certificate
  · exact sourceDecisionBlock0001 released balance conditions certificate
  · exact sourceDecisionBlock0010 released balance conditions certificate
  · exact sourceDecisionBlock0011 released balance conditions certificate
  · exact sourceDecisionBlock0100 released balance conditions certificate
  · exact sourceDecisionBlock0101 released balance conditions certificate
  · exact sourceDecisionBlock0110 released balance conditions certificate
  · exact sourceDecisionBlock0111 released balance conditions certificate
  · exact sourceDecisionBlock1000 released balance conditions certificate
  · exact sourceDecisionBlock1001 released balance conditions certificate
  · exact sourceDecisionBlock1010 released balance conditions certificate
  · exact sourceDecisionBlock1011 released balance conditions certificate
  · exact sourceDecisionBlock1100 released balance conditions certificate
  · exact sourceDecisionBlock1101 released balance conditions certificate
  · exact sourceDecisionBlock1110 released balance conditions certificate
  · exact sourceDecisionBlock1111 released balance conditions certificate

theorem sourceCriterion (value : Source) : SFT.Host.Text.equal (sourceName value) "complete-held-polymer-source-carrier" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem movesCriterion (value : Moves) : SFT.Host.Text.equal (movesName value) "registered-scission-transfer-unzip-and-crosslink-transitions" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem pathsCriterion (value : Paths) : SFT.Host.Text.equal (pathsName value) "all-simple-generated-product-paths" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem fragmentsCriterion (value : Fragments) : SFT.Host.Text.equal (fragmentsName value) "complete-terminal-fragment-identities" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem releasedCriterion (value : Released) : SFT.Host.Text.equal (releasedName value) "explicit-released-product-carriers" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem balanceCriterion (value : Balance) : SFT.Host.Text.equal (balanceName value) "exact-repeat-unit-carrier-conservation" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem conditionsCriterion (value : Conditions) : SFT.Host.Text.equal (conditionsName value) "time-temperature-environment-boundary-retained" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem certificateCriterion (value : Certificate) : SFT.Host.Text.equal (certificateName value) "source-moves-paths-products-balance-and-condition-trace" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [sourceCriterion, movesCriterion, pathsCriterion, fragmentsCriterion, releasedCriterion, balanceCriterion, conditionsCriterion, certificateCriterion]
  cases c with
  | mk source moves paths fragments released balance conditions certificate =>
    cases source <;> cases moves <;> cases paths <;> cases fragments <;> cases released <;> cases balance <;> cases conditions <;> cases certificate
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.source = .admitted ∧ c.moves = .admitted ∧ c.paths = .admitted ∧ c.fragments = .admitted ∧ c.released = .admitted ∧ c.balance = .admitted ∧ c.conditions = .admitted ∧ c.certificate = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk source moves paths fragments released balance conditions certificate =>
      obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩ := h
      cases h0; cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7
      rfl

theorem source_rejected_rejected (c : Candidate) (h : c.source = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.source eq
    rw [h] at field
    cases field

theorem moves_rejected_rejected (c : Candidate) (h : c.moves = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.moves eq
    rw [h] at field
    cases field

theorem paths_rejected_rejected (c : Candidate) (h : c.paths = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.paths eq
    rw [h] at field
    cases field

theorem fragments_rejected_rejected (c : Candidate) (h : c.fragments = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.fragments eq
    rw [h] at field
    cases field

theorem released_rejected_rejected (c : Candidate) (h : c.released = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.released eq
    rw [h] at field
    cases field

theorem balance_rejected_rejected (c : Candidate) (h : c.balance = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.balance eq
    rw [h] at field
    cases field

theorem conditions_rejected_rejected (c : Candidate) (h : c.conditions = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.conditions eq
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

end SFT.Chemistry.PolymerDegradationGrammar
