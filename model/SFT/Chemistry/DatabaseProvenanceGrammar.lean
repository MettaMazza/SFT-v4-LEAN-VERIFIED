import SFT.Foundation.CommonRefinement
import SFT.Foundation.CommonRefinement
namespace SFT.Chemistry.DatabaseProvenanceGrammar
set_option maxHeartbeats 100000000
set_option maxRecDepth 30000
open SFT.Foundation
set_option maxRecDepth 20000

inductive Carrier where
  | rejected | admitted

def carrierName : Carrier → String
  | .rejected => "database-row-as-molecule"
  | .admitted => "held-canonical-chemical-carrier"

inductive Source where
  | rejected | admitted

def sourceName : Source → String
  | .rejected => "source-free-copied-value"
  | .admitted => "exact-source-record-identity"

inductive Version where
  | rejected | admitted

def versionName : Version → String
  | .rejected => "mutable-current-record"
  | .admitted => "captured-version-and-byte-identity"

inductive Representation where
  | rejected | admitted

def representationName : Representation → String
  | .rejected => "format-specific-identity"
  | .admitted => "reversible-format-to-carrier-translation"

inductive Crosswalk where
  | rejected | admitted

def crosswalkName : Crosswalk → String
  | .rejected => "name-only-cross-database-join"
  | .admitted => "carrier-preserving-cross-source-map"

inductive History where
  | rejected | admitted

def historyName : History → String
  | .rejected => "latest-value-overwrite"
  | .admitted => "append-only-supersession-history"

inductive Observation where
  | rejected | admitted

def observationName : Observation → String
  | .rejected => "derivation-database-conflation"
  | .admitted => "explicit-postseal-observation-boundary"

inductive Adverse where
  | rejected | admitted

def adverseName : Adverse → String
  | .rejected => "source-disagreement-erasure"
  | .admitted => "all-conflicts-and-unavailable-records-retained"

set_option genInjectivity false in
structure Candidate where
  carrier : Carrier
  source : Source
  version : Version
  representation : Representation
  crosswalk : Crosswalk
  history : History
  observation : Observation
  adverse : Adverse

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


def sourceFields (c : Candidate) : List String := [carrierName c.carrier, sourceName c.source, versionName c.version, representationName c.representation, crosswalkName c.crosswalk, historyName c.history, observationName c.observation, adverseName c.adverse]

def candidateId (c : Candidate) : String := SFT.Host.Text.intercalate "__" (sourceFields c)
def exactForm (c : Candidate) : String := SFT.Host.Text.intercalate "; " [SFT.Host.Text.append "carrier=" (carrierName c.carrier), SFT.Host.Text.append "source=" (sourceName c.source), SFT.Host.Text.append "version=" (versionName c.version), SFT.Host.Text.append "representation=" (representationName c.representation), SFT.Host.Text.append "crosswalk=" (crosswalkName c.crosswalk), SFT.Host.Text.append "history=" (historyName c.history), SFT.Host.Text.append "observation=" (observationName c.observation), SFT.Host.Text.append "adverse=" (adverseName c.adverse)]
def survivorId : String := "held-canonical-chemical-carrier__exact-source-record-identity__captured-version-and-byte-identity__reversible-format-to-carrier-translation__carrier-preserving-cross-source-map__append-only-supersession-history__explicit-postseal-observation-boundary__all-conflicts-and-unavailable-records-retained"
def survives (c : Candidate) : Bool := SFT.Host.Text.equal (candidateId c) survivorId
def criteriaDecision (c : Candidate) : Bool :=
  SFT.Host.Text.equal (carrierName c.carrier) "held-canonical-chemical-carrier" &&
  SFT.Host.Text.equal (sourceName c.source) "exact-source-record-identity" &&
  SFT.Host.Text.equal (versionName c.version) "captured-version-and-byte-identity" &&
  SFT.Host.Text.equal (representationName c.representation) "reversible-format-to-carrier-translation" &&
  SFT.Host.Text.equal (crosswalkName c.crosswalk) "carrier-preserving-cross-source-map" &&
  SFT.Host.Text.equal (historyName c.history) "append-only-supersession-history" &&
  SFT.Host.Text.equal (observationName c.observation) "explicit-postseal-observation-boundary" &&
  SFT.Host.Text.equal (adverseName c.adverse) "all-conflicts-and-unavailable-records-retained"

def decisionReason (c : Candidate) : String :=
  if !(SFT.Host.Text.equal (carrierName c.carrier) "held-canonical-chemical-carrier") then "database-row-as-molecule closes a distinction required by carrier." else
  if !(SFT.Host.Text.equal (sourceName c.source) "exact-source-record-identity") then "source-free-copied-value closes a distinction required by source." else
  if !(SFT.Host.Text.equal (versionName c.version) "captured-version-and-byte-identity") then "mutable-current-record closes a distinction required by version." else
  if !(SFT.Host.Text.equal (representationName c.representation) "reversible-format-to-carrier-translation") then "format-specific-identity closes a distinction required by representation." else
  if !(SFT.Host.Text.equal (crosswalkName c.crosswalk) "carrier-preserving-cross-source-map") then "name-only-cross-database-join closes a distinction required by crosswalk." else
  if !(SFT.Host.Text.equal (historyName c.history) "append-only-supersession-history") then "latest-value-overwrite closes a distinction required by history." else
  if !(SFT.Host.Text.equal (observationName c.observation) "explicit-postseal-observation-boundary") then "derivation-database-conflation closes a distinction required by observation." else
  if !(SFT.Host.Text.equal (adverseName c.adverse) "all-conflicts-and-unavailable-records-retained") then "source-disagreement-erasure closes a distinction required by adverse." else
  "held-canonical-chemical-carrier__exact-source-record-identity__captured-version-and-byte-identity__reversible-format-to-carrier-translation__carrier-preserving-cross-source-map__append-only-supersession-history__explicit-postseal-observation-boundary__all-conflicts-and-unavailable-records-retained"

def generationRule : String := "Generate the literal product of the eight frozen COMP-011 chemical-information custody decisions."
def grammarBoundary : String := "Eight binary dimensions exhaust the registered COMP-011 identity, exact-support, equivalence, provenance, falsification and extension forms; 2^8 = 256 generated candidates."

def candidates : List Candidate :=
  ([Carrier.rejected,Carrier.admitted]).flatMap fun carrier =>
  ([Source.rejected,Source.admitted]).flatMap fun source =>
  ([Version.rejected,Version.admitted]).flatMap fun version =>
  ([Representation.rejected,Representation.admitted]).flatMap fun representation =>
  ([Crosswalk.rejected,Crosswalk.admitted]).flatMap fun crosswalk =>
  ([History.rejected,History.admitted]).flatMap fun history =>
  ([Observation.rejected,Observation.admitted]).flatMap fun observation =>
  ([Adverse.rejected,Adverse.admitted]).map fun adverse =>
  ⟨carrier,source,version,representation,crosswalk,history,observation,adverse⟩

def survivor : Candidate := ⟨.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted,.admitted⟩

theorem generatedCardinality : candidates.length = 256 := rfl

theorem candidatesComplete (c : Candidate) : c ∈ candidates := by
  cases c with
  | mk carrier source version representation crosswalk history observation adverse =>
    have hcarrier : carrier ∈ [Carrier.rejected,Carrier.admitted] := by
      cases carrier <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hsource : source ∈ [Source.rejected,Source.admitted] := by
      cases source <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hversion : version ∈ [Version.rejected,Version.admitted] := by
      cases version <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hrepresentation : representation ∈ [Representation.rejected,Representation.admitted] := by
      cases representation <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hcrosswalk : crosswalk ∈ [Crosswalk.rejected,Crosswalk.admitted] := by
      cases crosswalk <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hhistory : history ∈ [History.rejected,History.admitted] := by
      cases history <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hobservation : observation ∈ [Observation.rejected,Observation.admitted] := by
      cases observation <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    have hadverse : adverse ∈ [Adverse.rejected,Adverse.admitted] := by
      cases adverse <;> repeat first | exact List.Mem.head _ | apply List.Mem.tail
    unfold candidates
    apply CommonRefinement.memFlatMap _ _ carrier _ hcarrier
    apply CommonRefinement.memFlatMap _ _ source _ hsource
    apply CommonRefinement.memFlatMap _ _ version _ hversion
    apply CommonRefinement.memFlatMap _ _ representation _ hrepresentation
    apply CommonRefinement.memFlatMap _ _ crosswalk _ hcrosswalk
    apply CommonRefinement.memFlatMap _ _ history _ hhistory
    apply CommonRefinement.memFlatMap _ _ observation _ hobservation
    exact Count.TraceDerivation.memMap _ adverse _ hadverse

theorem sourceDecisionBlock0000 (crosswalk : Crosswalk) (history : History) (observation : Observation) (adverse : Adverse) :
 survives ⟨.rejected,.rejected,.rejected,.rejected,crosswalk,history,observation,adverse⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.rejected,crosswalk,history,observation,adverse⟩ := by
 cases crosswalk <;> cases history <;> cases observation <;> cases adverse <;> rfl

theorem sourceDecisionBlock0001 (crosswalk : Crosswalk) (history : History) (observation : Observation) (adverse : Adverse) :
 survives ⟨.rejected,.rejected,.rejected,.admitted,crosswalk,history,observation,adverse⟩ = criteriaDecision ⟨.rejected,.rejected,.rejected,.admitted,crosswalk,history,observation,adverse⟩ := by
 cases crosswalk <;> cases history <;> cases observation <;> cases adverse <;> rfl

theorem sourceDecisionBlock0010 (crosswalk : Crosswalk) (history : History) (observation : Observation) (adverse : Adverse) :
 survives ⟨.rejected,.rejected,.admitted,.rejected,crosswalk,history,observation,adverse⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.rejected,crosswalk,history,observation,adverse⟩ := by
 cases crosswalk <;> cases history <;> cases observation <;> cases adverse <;> rfl

theorem sourceDecisionBlock0011 (crosswalk : Crosswalk) (history : History) (observation : Observation) (adverse : Adverse) :
 survives ⟨.rejected,.rejected,.admitted,.admitted,crosswalk,history,observation,adverse⟩ = criteriaDecision ⟨.rejected,.rejected,.admitted,.admitted,crosswalk,history,observation,adverse⟩ := by
 cases crosswalk <;> cases history <;> cases observation <;> cases adverse <;> rfl

theorem sourceDecisionBlock0100 (crosswalk : Crosswalk) (history : History) (observation : Observation) (adverse : Adverse) :
 survives ⟨.rejected,.admitted,.rejected,.rejected,crosswalk,history,observation,adverse⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.rejected,crosswalk,history,observation,adverse⟩ := by
 cases crosswalk <;> cases history <;> cases observation <;> cases adverse <;> rfl

theorem sourceDecisionBlock0101 (crosswalk : Crosswalk) (history : History) (observation : Observation) (adverse : Adverse) :
 survives ⟨.rejected,.admitted,.rejected,.admitted,crosswalk,history,observation,adverse⟩ = criteriaDecision ⟨.rejected,.admitted,.rejected,.admitted,crosswalk,history,observation,adverse⟩ := by
 cases crosswalk <;> cases history <;> cases observation <;> cases adverse <;> rfl

theorem sourceDecisionBlock0110 (crosswalk : Crosswalk) (history : History) (observation : Observation) (adverse : Adverse) :
 survives ⟨.rejected,.admitted,.admitted,.rejected,crosswalk,history,observation,adverse⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.rejected,crosswalk,history,observation,adverse⟩ := by
 cases crosswalk <;> cases history <;> cases observation <;> cases adverse <;> rfl

theorem sourceDecisionBlock0111 (crosswalk : Crosswalk) (history : History) (observation : Observation) (adverse : Adverse) :
 survives ⟨.rejected,.admitted,.admitted,.admitted,crosswalk,history,observation,adverse⟩ = criteriaDecision ⟨.rejected,.admitted,.admitted,.admitted,crosswalk,history,observation,adverse⟩ := by
 cases crosswalk <;> cases history <;> cases observation <;> cases adverse <;> rfl

theorem sourceDecisionBlock1000 (crosswalk : Crosswalk) (history : History) (observation : Observation) (adverse : Adverse) :
 survives ⟨.admitted,.rejected,.rejected,.rejected,crosswalk,history,observation,adverse⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.rejected,crosswalk,history,observation,adverse⟩ := by
 cases crosswalk <;> cases history <;> cases observation <;> cases adverse <;> rfl

theorem sourceDecisionBlock1001 (crosswalk : Crosswalk) (history : History) (observation : Observation) (adverse : Adverse) :
 survives ⟨.admitted,.rejected,.rejected,.admitted,crosswalk,history,observation,adverse⟩ = criteriaDecision ⟨.admitted,.rejected,.rejected,.admitted,crosswalk,history,observation,adverse⟩ := by
 cases crosswalk <;> cases history <;> cases observation <;> cases adverse <;> rfl

theorem sourceDecisionBlock1010 (crosswalk : Crosswalk) (history : History) (observation : Observation) (adverse : Adverse) :
 survives ⟨.admitted,.rejected,.admitted,.rejected,crosswalk,history,observation,adverse⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.rejected,crosswalk,history,observation,adverse⟩ := by
 cases crosswalk <;> cases history <;> cases observation <;> cases adverse <;> rfl

theorem sourceDecisionBlock1011 (crosswalk : Crosswalk) (history : History) (observation : Observation) (adverse : Adverse) :
 survives ⟨.admitted,.rejected,.admitted,.admitted,crosswalk,history,observation,adverse⟩ = criteriaDecision ⟨.admitted,.rejected,.admitted,.admitted,crosswalk,history,observation,adverse⟩ := by
 cases crosswalk <;> cases history <;> cases observation <;> cases adverse <;> rfl

theorem sourceDecisionBlock1100 (crosswalk : Crosswalk) (history : History) (observation : Observation) (adverse : Adverse) :
 survives ⟨.admitted,.admitted,.rejected,.rejected,crosswalk,history,observation,adverse⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.rejected,crosswalk,history,observation,adverse⟩ := by
 cases crosswalk <;> cases history <;> cases observation <;> cases adverse <;> rfl

theorem sourceDecisionBlock1101 (crosswalk : Crosswalk) (history : History) (observation : Observation) (adverse : Adverse) :
 survives ⟨.admitted,.admitted,.rejected,.admitted,crosswalk,history,observation,adverse⟩ = criteriaDecision ⟨.admitted,.admitted,.rejected,.admitted,crosswalk,history,observation,adverse⟩ := by
 cases crosswalk <;> cases history <;> cases observation <;> cases adverse <;> rfl

theorem sourceDecisionBlock1110 (crosswalk : Crosswalk) (history : History) (observation : Observation) (adverse : Adverse) :
 survives ⟨.admitted,.admitted,.admitted,.rejected,crosswalk,history,observation,adverse⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.rejected,crosswalk,history,observation,adverse⟩ := by
 cases crosswalk <;> cases history <;> cases observation <;> cases adverse <;> rfl

theorem sourceDecisionBlock1111 (crosswalk : Crosswalk) (history : History) (observation : Observation) (adverse : Adverse) :
 survives ⟨.admitted,.admitted,.admitted,.admitted,crosswalk,history,observation,adverse⟩ = criteriaDecision ⟨.admitted,.admitted,.admitted,.admitted,crosswalk,history,observation,adverse⟩ := by
 cases crosswalk <;> cases history <;> cases observation <;> cases adverse <;> rfl

theorem sourceDecisionMatchesCriteria (c : Candidate) : survives c = criteriaDecision c := by
 cases c with
 | mk carrier source version representation crosswalk history observation adverse =>
  cases carrier <;> cases source <;> cases version <;> cases representation
  · exact sourceDecisionBlock0000 crosswalk history observation adverse
  · exact sourceDecisionBlock0001 crosswalk history observation adverse
  · exact sourceDecisionBlock0010 crosswalk history observation adverse
  · exact sourceDecisionBlock0011 crosswalk history observation adverse
  · exact sourceDecisionBlock0100 crosswalk history observation adverse
  · exact sourceDecisionBlock0101 crosswalk history observation adverse
  · exact sourceDecisionBlock0110 crosswalk history observation adverse
  · exact sourceDecisionBlock0111 crosswalk history observation adverse
  · exact sourceDecisionBlock1000 crosswalk history observation adverse
  · exact sourceDecisionBlock1001 crosswalk history observation adverse
  · exact sourceDecisionBlock1010 crosswalk history observation adverse
  · exact sourceDecisionBlock1011 crosswalk history observation adverse
  · exact sourceDecisionBlock1100 crosswalk history observation adverse
  · exact sourceDecisionBlock1101 crosswalk history observation adverse
  · exact sourceDecisionBlock1110 crosswalk history observation adverse
  · exact sourceDecisionBlock1111 crosswalk history observation adverse

theorem carrierCriterion (value : Carrier) : SFT.Host.Text.equal (carrierName value) "held-canonical-chemical-carrier" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem sourceCriterion (value : Source) : SFT.Host.Text.equal (sourceName value) "exact-source-record-identity" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem versionCriterion (value : Version) : SFT.Host.Text.equal (versionName value) "captured-version-and-byte-identity" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem representationCriterion (value : Representation) : SFT.Host.Text.equal (representationName value) "reversible-format-to-carrier-translation" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem crosswalkCriterion (value : Crosswalk) : SFT.Host.Text.equal (crosswalkName value) "carrier-preserving-cross-source-map" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem historyCriterion (value : History) : SFT.Host.Text.equal (historyName value) "append-only-supersession-history" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem observationCriterion (value : Observation) : SFT.Host.Text.equal (observationName value) "explicit-postseal-observation-boundary" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

theorem adverseCriterion (value : Adverse) : SFT.Host.Text.equal (adverseName value) "all-conflicts-and-unavailable-records-retained" = (match value with | .rejected => false | .admitted => true) := by
 cases value <;> rfl

set_option maxHeartbeats 10000000 in
theorem uniqueCriteriaSurvivor (c : Candidate) : criteriaDecision c = true ↔ c = survivor := by
  unfold criteriaDecision
  rw [carrierCriterion, sourceCriterion, versionCriterion, representationCriterion, crosswalkCriterion, historyCriterion, observationCriterion, adverseCriterion]
  cases c with
  | mk carrier source version representation crosswalk history observation adverse =>
    cases carrier <;> cases source <;> cases version <;> cases representation <;> cases crosswalk <;> cases history <;> cases observation <;> cases adverse
    all_goals constructor <;> intro h <;> first | rfl | cases h

theorem uniqueSurvivor (c : Candidate) : survives c = true ↔ c = survivor := by
  rw [sourceDecisionMatchesCriteria]
  exact uniqueCriteriaSurvivor c

theorem survivorAccepted : survives survivor = true := rfl

def ExactCriteria (c : Candidate) : Prop :=
  c.carrier = .admitted ∧ c.source = .admitted ∧ c.version = .admitted ∧ c.representation = .admitted ∧ c.crosswalk = .admitted ∧ c.history = .admitted ∧ c.observation = .admitted ∧ c.adverse = .admitted

theorem acceptanceIffExactCriteria (c : Candidate) : survives c = true ↔ ExactCriteria c := by
  constructor
  · intro h
    have eq := (uniqueSurvivor c).mp h
    cases eq
    exact ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · intro h
    cases c with
    | mk carrier source version representation crosswalk history observation adverse =>
      obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩ := h
      cases h0; cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7
      rfl

theorem carrier_rejected_rejected (c : Candidate) (h : c.carrier = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.carrier eq
    rw [h] at field
    cases field

theorem source_rejected_rejected (c : Candidate) (h : c.source = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.source eq
    rw [h] at field
    cases field

theorem version_rejected_rejected (c : Candidate) (h : c.version = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.version eq
    rw [h] at field
    cases field

theorem representation_rejected_rejected (c : Candidate) (h : c.representation = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.representation eq
    rw [h] at field
    cases field

theorem crosswalk_rejected_rejected (c : Candidate) (h : c.crosswalk = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.crosswalk eq
    rw [h] at field
    cases field

theorem history_rejected_rejected (c : Candidate) (h : c.history = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.history eq
    rw [h] at field
    cases field

theorem observation_rejected_rejected (c : Candidate) (h : c.observation = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.observation eq
    rw [h] at field
    cases field

theorem adverse_rejected_rejected (c : Candidate) (h : c.adverse = .rejected) : survives c = false := by
  cases hs : survives c with
  | false => rfl
  | true =>
    have eq := (uniqueSurvivor c).mp hs
    have field := congrArg Candidate.adverse eq
    rw [h] at field
    cases field

end SFT.Chemistry.DatabaseProvenanceGrammar
