import SFT.MathematicsTranslation.ChannelFormsCommon
namespace SFT.MathematicsTranslation.ChannelForms.Entry010
def observed : Bool := observation 10
def spec : LawSpec where
  claimId := "SFT-INFO-CHAN-MULTIPLE-ACCESS-010"
  title := "Multiple-access channel support"
  statement := "A multiple-access channel has a complete ordered product of sender inputs and one retained receiver output relation for every joint input, preserving each sender coordinate."
  dependencies := ["SFT-INFO-COMP-COMPLETENESS-014", "SFT-INFO-CHAN-FEEDBACK-009"]
  generationRule := "Generate the complete eight-axis CHAN-010 product before observation access."
  grammarBoundary := "Every positive finite CHAN-010 carrier, relation, observation, resource record, path family and registered successor boundary."
  dimensions := dimensions "joint-sender-single-output-relation"
  exactResult := "CHAN-010 uniquely retains joint-sender-single-output-relation, complete channel custody, root forcing, post-registry observation and no extra rule."
  laws := ["A multiple-access channel has a complete ordered product of sender inputs and one retained receiver output relation for every joint input, preserving each sender coordinate.", "the two-sender multiple-access relation retains every joint input and one parity-labelled output"]
  inductionBase := "The least channel has one input, one output, one source-bound row and one distinguishable form per registered use."
  inductionStep := "Appending one input, output, sender, receiver, path or channel use preserves prior rows and enumerates every new relation exactly once."
  boundaryExclusions := ["no axiom, imported stochastic channel, Shannon formula or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden input row, erased route, fitted channel distribution or unitless capacity", "no sampled channel family or completed-infinite use limit", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the two-sender multiple-access relation retains every joint input and one parity-labelled output",observed⟩, ⟨"complete-channel-census","Every declared input, output, relation, route, codebook and resource row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns multiple-access channel support and forbids omission or duplicate ownership."
  derivation := "A multiple-access channel has a complete ordered product of sender inputs and one retained receiver output relation for every joint input, preserving each sender coordinate."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact channel witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite channel and use grammar; stochastic noise laws and unregistered infinite-use limits remain explicit boundaries."
  correspondenceTerms := ["multiple-access channel support"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ChannelForms.Entry010
