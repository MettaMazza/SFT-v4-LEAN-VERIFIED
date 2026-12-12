import SFT.MathematicsTranslation.ChannelFormsCommon
namespace SFT.MathematicsTranslation.ChannelForms.Entry014
def observed : Bool := observation 14
def spec : LawSpec where
  claimId := "SFT-INFO-CHAN-BIDIRECTIONAL-014"
  title := "Bidirectional channel support"
  statement := "A bidirectional channel retains both directed messages, their joint history and every ordered exchange state; neither direction is treated as unrecorded side information."
  dependencies := ["SFT-INFO-COMP-COMPLETENESS-014", "SFT-INFO-CHAN-INTERFERENCE-013"]
  generationRule := "Generate the complete eight-axis CHAN-014 product before observation access."
  grammarBoundary := "Every positive finite CHAN-014 carrier, relation, observation, resource record, path family and registered successor boundary."
  dimensions := dimensions "two-way-history-bound-channel"
  exactResult := "CHAN-014 uniquely retains two-way-history-bound-channel, complete channel custody, root forcing, post-registry observation and no extra rule."
  laws := ["A bidirectional channel retains both directed messages, their joint history and every ordered exchange state; neither direction is treated as unrecorded side information.", "bidirectional support carries one label each way and retains all four ordered exchange states"]
  inductionBase := "The least channel has one input, one output, one source-bound row and one distinguishable form per registered use."
  inductionStep := "Appending one input, output, sender, receiver, path or channel use preserves prior rows and enumerates every new relation exactly once."
  boundaryExclusions := ["no axiom, imported stochastic channel, Shannon formula or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden input row, erased route, fitted channel distribution or unitless capacity", "no sampled channel family or completed-infinite use limit", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","bidirectional support carries one label each way and retains all four ordered exchange states",observed⟩, ⟨"complete-channel-census","Every declared input, output, relation, route, codebook and resource row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns bidirectional channel support and forbids omission or duplicate ownership."
  derivation := "A bidirectional channel retains both directed messages, their joint history and every ordered exchange state; neither direction is treated as unrecorded side information."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact channel witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite channel and use grammar; stochastic noise laws and unregistered infinite-use limits remain explicit boundaries."
  correspondenceTerms := ["bidirectional channel support"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ChannelForms.Entry014
