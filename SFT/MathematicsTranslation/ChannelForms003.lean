import SFT.MathematicsTranslation.ChannelFormsCommon
namespace SFT.MathematicsTranslation.ChannelForms.Entry003
def observed : Bool := observation 3
def spec : LawSpec where
  claimId := "SFT-INFO-CHAN-OBSERVATION-EQUIVALENCE-003"
  title := "Observation-relative channel equivalence"
  statement := "Channel inputs are equivalent relative to an output observation exactly when their output images lie in one retained observation class; source microforms remain distinct."
  dependencies := ["SFT-INFO-COMP-COMPLETENESS-014", "SFT-INFO-CHAN-DETERMINISTIC-TRANSPORT-002"]
  generationRule := "Generate the complete eight-axis CHAN-003 product before observation access."
  grammarBoundary := "Every positive finite CHAN-003 carrier, relation, observation, resource record, path family and registered successor boundary."
  dimensions := dimensions "output-observation-equivalence-classes"
  exactResult := "CHAN-003 uniquely retains output-observation-equivalence-classes, complete channel custody, root forcing, post-registry observation and no extra rule."
  laws := ["Channel inputs are equivalent relative to an output observation exactly when their output images lie in one retained observation class; source microforms remain distinct.", "an output observation merges x and y so the first two inputs are equivalent only at that observation"]
  inductionBase := "The least channel has one input, one output, one source-bound row and one distinguishable form per registered use."
  inductionStep := "Appending one input, output, sender, receiver, path or channel use preserves prior rows and enumerates every new relation exactly once."
  boundaryExclusions := ["no axiom, imported stochastic channel, Shannon formula or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden input row, erased route, fitted channel distribution or unitless capacity", "no sampled channel family or completed-infinite use limit", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","an output observation merges x and y so the first two inputs are equivalent only at that observation",observed⟩, ⟨"complete-channel-census","Every declared input, output, relation, route, codebook and resource row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns observation-relative channel equivalence and forbids omission or duplicate ownership."
  derivation := "Channel inputs are equivalent relative to an output observation exactly when their output images lie in one retained observation class; source microforms remain distinct."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact channel witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite channel and use grammar; stochastic noise laws and unregistered infinite-use limits remain explicit boundaries."
  correspondenceTerms := ["observation-relative channel equivalence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ChannelForms.Entry003
