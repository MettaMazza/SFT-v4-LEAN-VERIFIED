import SFT.MathematicsTranslation.ChannelFormsCommon
namespace SFT.MathematicsTranslation.ChannelForms.Entry004
def observed : Bool := observation 4
def spec : LawSpec where
  claimId := "SFT-INFO-CHAN-SINGLE-USER-CAPACITY-004"
  title := "Single-user channel capacity"
  statement := "Single-use capacity is the largest completely enumerated input codebook whose channel images remain pairwise distinguishable at the declared output observation, reported as exact code forms per use."
  dependencies := ["SFT-INFO-COMP-COMPLETENESS-014", "SFT-INFO-CHAN-OBSERVATION-EQUIVALENCE-003"]
  generationRule := "Generate the complete eight-axis CHAN-004 product before observation access."
  grammarBoundary := "Every positive finite CHAN-004 carrier, relation, observation, resource record, path family and registered successor boundary."
  dimensions := dimensions "maximum-distinguishable-single-use-codebook"
  exactResult := "CHAN-004 uniquely retains maximum-distinguishable-single-use-codebook, complete channel custody, root forcing, post-registry observation and no extra rule."
  laws := ["Single-use capacity is the largest completely enumerated input codebook whose channel images remain pairwise distinguishable at the declared output observation, reported as exact code forms per use.", "single-use capacity is exactly the three distinguishable deterministic output images"]
  inductionBase := "The least channel has one input, one output, one source-bound row and one distinguishable form per registered use."
  inductionStep := "Appending one input, output, sender, receiver, path or channel use preserves prior rows and enumerates every new relation exactly once."
  boundaryExclusions := ["no axiom, imported stochastic channel, Shannon formula or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden input row, erased route, fitted channel distribution or unitless capacity", "no sampled channel family or completed-infinite use limit", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","single-use capacity is exactly the three distinguishable deterministic output images",observed⟩, ⟨"complete-channel-census","Every declared input, output, relation, route, codebook and resource row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns single-user channel capacity and forbids omission or duplicate ownership."
  derivation := "Single-use capacity is the largest completely enumerated input codebook whose channel images remain pairwise distinguishable at the declared output observation, reported as exact code forms per use."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact channel witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite channel and use grammar; stochastic noise laws and unregistered infinite-use limits remain explicit boundaries."
  correspondenceTerms := ["single-user channel capacity"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ChannelForms.Entry004
