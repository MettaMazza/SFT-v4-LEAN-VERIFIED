import SFT.MathematicsTranslation.ChannelFormsCommon
namespace SFT.MathematicsTranslation.ChannelForms.Entry013
def observed : Bool := observation 13
def spec : LawSpec where
  claimId := "SFT-INFO-CHAN-INTERFERENCE-013"
  title := "Interference-channel support"
  statement := "An interference channel is a complete joint-input/joint-output relation in which at least one receiver image depends on another sender coordinate; all cross-dependencies are retained."
  dependencies := ["SFT-INFO-COMP-COMPLETENESS-014", "SFT-INFO-CHAN-RELAY-012"]
  generationRule := "Generate the complete eight-axis CHAN-013 product before observation access."
  grammarBoundary := "Every positive finite CHAN-013 carrier, relation, observation, resource record, path family and registered successor boundary."
  dimensions := dimensions "cross-dependent-joint-channel-relation"
  exactResult := "CHAN-013 uniquely retains cross-dependent-joint-channel-relation, complete channel custody, root forcing, post-registry observation and no extra rule."
  laws := ["An interference channel is a complete joint-input/joint-output relation in which at least one receiver image depends on another sender coordinate; all cross-dependencies are retained.", "interference support retains both inputs and both cross-dependent outputs for all four joint forms"]
  inductionBase := "The least channel has one input, one output, one source-bound row and one distinguishable form per registered use."
  inductionStep := "Appending one input, output, sender, receiver, path or channel use preserves prior rows and enumerates every new relation exactly once."
  boundaryExclusions := ["no axiom, imported stochastic channel, Shannon formula or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden input row, erased route, fitted channel distribution or unitless capacity", "no sampled channel family or completed-infinite use limit", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","interference support retains both inputs and both cross-dependent outputs for all four joint forms",observed⟩, ⟨"complete-channel-census","Every declared input, output, relation, route, codebook and resource row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns interference-channel support and forbids omission or duplicate ownership."
  derivation := "An interference channel is a complete joint-input/joint-output relation in which at least one receiver image depends on another sender coordinate; all cross-dependencies are retained."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact channel witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite channel and use grammar; stochastic noise laws and unregistered infinite-use limits remain explicit boundaries."
  correspondenceTerms := ["interference-channel support"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ChannelForms.Entry013
