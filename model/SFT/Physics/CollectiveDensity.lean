import SFT.Physics.CollectiveCoarseGrain
namespace SFT.Physics.CollectiveDensity
open CollectiveCoarseGrain
open SFT.Foundation.ExactOperations
open SFT.InformationScience.EntropyLedger

-- The declared region is the complete generated observation fibre, not a
-- separately chosen denominator. Content is its retained positive carrier.
set_option genInjectivity false in
structure RegionContent (network : NetworkObservation) where
 label : String
 members : List String
 present : (label,members) ∈ network.classes
 content : PositiveFraction
 contentSource : String

theorem RegionContent.mk.inj {network : SFT.Physics.CollectiveCoarseGrain.NetworkObservation} {label : String} {members : List String} {present : (label, members) ∈ SFT.Physics.CollectiveCoarseGrain.NetworkObservation.classes network} {content : SFT.Foundation.ExactOperations.PositiveFraction} {contentSource label_1 : String} {members_1 : List String} {present_1 : (label_1, members_1) ∈ SFT.Physics.CollectiveCoarseGrain.NetworkObservation.classes network} {content_1 : SFT.Foundation.ExactOperations.PositiveFraction} {contentSource_1 : String} (h : RegionContent.mk label members present content contentSource = RegionContent.mk label_1 members_1 present_1 content_1 contentSource_1) :
    label = label_1 ∧ members = members_1 ∧ content = content_1 ∧ contentSource = contentSource_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem RegionContent.mk.inj_iff {network : SFT.Physics.CollectiveCoarseGrain.NetworkObservation} {label : String} {members : List String} {present : (label, members) ∈ SFT.Physics.CollectiveCoarseGrain.NetworkObservation.classes network} {content : SFT.Foundation.ExactOperations.PositiveFraction} {contentSource label_1 : String} {members_1 : List String} {present_1 : (label_1, members_1) ∈ SFT.Physics.CollectiveCoarseGrain.NetworkObservation.classes network} {content_1 : SFT.Foundation.ExactOperations.PositiveFraction} {contentSource_1 : String} :
    RegionContent.mk label members present content contentSource = RegionContent.mk label_1 members_1 present_1 content_1 contentSource_1 ↔ label = label_1 ∧ members = members_1 ∧ content = content_1 ∧ contentSource = contentSource_1 := by
  constructor
  · exact RegionContent.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl


variable {network : NetworkObservation}

def supportCount (r : RegionContent network) := r.members.length

theorem supportPositive (r : RegionContent network) : 0 < supportCount r :=
 membersPositive network.graph.nodes network.observation network.classes network.computed
 (r.label,r.members) r.present

def density (r : RegionContent network) : PositiveFraction :=
 normalizePositive r.content.numerator (r.content.denominator * supportCount r)
 r.content.positive (Nat.mul_pos (Nat.pos_of_ne_zero r.content.denominatorNonzero) (supportPositive r))

theorem exactContentOverSupport (r : RegionContent network) :
 r.content.numerator * (density r).denominator =
 (density r).numerator * (r.content.denominator * supportCount r) :=
 normalizedValuePreserved _ _ _ _

theorem densityPositive (r : RegionContent network) : 0 < (density r).numerator :=
 (density r).positive

theorem supportIsCompleteRegion (r : RegionContent network) :
 r.members = region network r.label := everyClassIsCompleteFibre network r.label r.members r.present

theorem denominatorCountsEveryRegionCell (r : RegionContent network) :
 supportCount r = (region network r.label).length := congrArg List.length (supportIsCompleteRegion r)

theorem contentAndRegionRetained (r : RegionContent network) :
 (RegionContent.mk r.label r.members r.present r.content r.contentSource : RegionContent network) = r := rfl

theorem countContentRatio (r : RegionContent network) (count : Nat)
 (numerator : r.content.numerator = count) (unitDenominator : r.content.denominator = 1) :
 count * (density r).denominator = (density r).numerator * supportCount r := by
 have h := exactContentOverSupport r
 rw [numerator,unitDenominator,Nat.one_mul] at h
 exact h

abbrev singletonSupport := CollectiveCoarseGrain.oneCellBase
abbrev successorPreservesPriorCells := CollectiveCoarseGrain.successorRetainsPaths
abbrev successorRetainsObservationFibre := CollectiveCoarseGrain.successorRetainsObservationFibre
end SFT.Physics.CollectiveDensity
