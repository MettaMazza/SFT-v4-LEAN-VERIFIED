import SFT.MathematicsTranslation.ReconciliationWitness
namespace SFT.MathematicsTranslation.MathHandoff
open SFT.Host.Canonical
def observation : Nat → Bool
 | 1 | 2 | 3 | 4 | 5 => true
 | 6 => 317+6 == 323
 | _ => false
def vectorFields : Value := (.object [])
def observationRow : Nat → Value
 | 1 => (.object [("downstream_mode",.text "typed-reference"), ("duplicate_owner",.boolean false), ("mathematics_owner",.text "exact-structure-and-proof-relation"), ("ownership_transfer",.boolean false)])
 | 2 => (.object [("boundary_explicit",.boolean true), ("empirical_branch_owns",(.array [.text "physical-identification", .text "unit-realization", .text "measurement", .text "uncertainty"])), ("mathematics_owns",.text "exact-representation")])
 | 3 => (.object [("empirical_record",.text "post-seal-observation-and-comparison"), ("formal_record",.text "root-bound-derivation-and-certificate"), ("joined_only_by_registered_target",.boolean true)])
 | 4 => (.object [("conventional_term_role",.text "comparison-and-translation"), ("correspondence_must_preserve_SFT_boundary",.boolean true), ("premise_role",.boolean false)])
 | 5 => (.object [("completion",.text "dated-current-census"), ("lawful_extension_open",.boolean true), ("new_claim_requires_full_protocol",.boolean true), ("permanent_lock",.boolean false)])
 | 6 => (.object [("expected_post_handoff_total",.integer 323), ("frozen_census_total",.integer 323), ("pre_handoff_closed",.integer 317), ("registered_handoff_obligations",.integer 6), ("single_owner_required",.boolean true)])
 | _ => .null
def independentWitness (i : Nat) := (ReconciliationWitness.handWitness i vectorFields (observationRow i)).toOption == some true
end SFT.MathematicsTranslation.MathHandoff
