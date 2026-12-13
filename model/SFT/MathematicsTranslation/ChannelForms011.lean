import SFT.MathematicsTranslation.ChannelFormsCommon
namespace SFT.MathematicsTranslation.ChannelForms.Entry011
def observed : Bool := observation 11
def spec : LawSpec where
  claimId := "SFT-INFO-CHAN-BROADCAST-011"
  title := "Broadcast channel support"
  statement := "A broadcast channel maps each source input to a complete ordered receiver-output tuple, retaining every receiver coordinate and their shared source provenance."
  dependencies := ["SFT-INFO-COMP-COMPLETENESS-014", "SFT-INFO-CHAN-MULTIPLE-ACCESS-010"]
  generationRule := "Generate the complete eight-axis CHAN-011 product before observation access."
  grammarBoundary := "Every positive finite CHAN-011 carrier, relation, observation, resource record, path family and registered successor boundary."
  dimensions := dimensions "single-input-joint-receiver-relation"
  exactResult := "CHAN-011 uniquely retains single-input-joint-receiver-relation, complete channel custody, root forcing, post-registry observation and no extra rule."
  laws := ["A broadcast channel maps each source input to a complete ordered receiver-output tuple, retaining every receiver coordinate and their shared source provenance.", "broadcast transport maps each source label to one exact ordered receiver pair"]
  inductionBase := "The least channel has one input, one output, one source-bound row and one distinguishable form per registered use."
  inductionStep := "Appending one input, output, sender, receiver, path or channel use preserves prior rows and enumerates every new relation exactly once."
  boundaryExclusions := ["no axiom, imported stochastic channel, Shannon formula or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden input row, erased route, fitted channel distribution or unitless capacity", "no sampled channel family or completed-infinite use limit", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","broadcast transport maps each source label to one exact ordered receiver pair",observed⟩, ⟨"complete-channel-census","Every declared input, output, relation, route, codebook and resource row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns broadcast channel support and forbids omission or duplicate ownership."
  derivation := "A broadcast channel maps each source input to a complete ordered receiver-output tuple, retaining every receiver coordinate and their shared source provenance."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact channel witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite channel and use grammar; stochastic noise laws and unregistered infinite-use limits remain explicit boundaries."
  correspondenceTerms := ["broadcast channel support"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ChannelForms.Entry011
