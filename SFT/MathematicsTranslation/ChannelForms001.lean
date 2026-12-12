import SFT.MathematicsTranslation.ChannelFormsCommon
namespace SFT.MathematicsTranslation.ChannelForms.Entry001
def observed : Bool := observation 1
def spec : LawSpec where
  claimId := "SFT-INFO-CHAN-INPUT-OUTPUT-RELATION-001"
  title := "Channel as an exact input-output relation"
  statement := "A finite channel is a complete canonical input carrier, output carrier and source-bound relation with at least one retained output row for every input."
  dependencies := ["SFT-INFO-COMP-COMPLETENESS-014"]
  generationRule := "Generate the complete eight-axis CHAN-001 product before observation access."
  grammarBoundary := "Every positive finite CHAN-001 carrier, relation, observation, resource record, path family and registered successor boundary."
  dimensions := dimensions "complete-total-input-output-relation"
  exactResult := "CHAN-001 uniquely retains complete-total-input-output-relation, complete channel custody, root forcing, post-registry observation and no extra rule."
  laws := ["A finite channel is a complete canonical input carrier, output carrier and source-bound relation with at least one retained output row for every input.", "the channel relation covers all three inputs and retains four exact input-output rows"]
  inductionBase := "The least channel has one input, one output, one source-bound row and one distinguishable form per registered use."
  inductionStep := "Appending one input, output, sender, receiver, path or channel use preserves prior rows and enumerates every new relation exactly once."
  boundaryExclusions := ["no axiom, imported stochastic channel, Shannon formula or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden input row, erased route, fitted channel distribution or unitless capacity", "no sampled channel family or completed-infinite use limit", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the channel relation covers all three inputs and retains four exact input-output rows",observed⟩, ⟨"complete-channel-census","Every declared input, output, relation, route, codebook and resource row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns channel as an exact input-output relation and forbids omission or duplicate ownership."
  derivation := "A finite channel is a complete canonical input carrier, output carrier and source-bound relation with at least one retained output row for every input."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact channel witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite channel and use grammar; stochastic noise laws and unregistered infinite-use limits remain explicit boundaries."
  correspondenceTerms := ["channel as an exact input-output relation"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ChannelForms.Entry001
