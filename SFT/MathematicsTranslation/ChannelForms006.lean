import SFT.MathematicsTranslation.ChannelFormsCommon
namespace SFT.MathematicsTranslation.ChannelForms.Entry006
def observed : Bool := observation 6
def spec : LawSpec where
  claimId := "SFT-INFO-CHAN-NOISELESS-COMPOSITION-006"
  title := "Noiseless channel composition"
  statement := "Noiseless channel composition pairs each upstream output with its downstream input and retains the unique composed source-terminal relation and both component traces."
  dependencies := ["SFT-INFO-COMP-COMPLETENESS-014", "SFT-INFO-CHAN-RESOURCE-CAPACITY-005"]
  generationRule := "Generate the complete eight-axis CHAN-006 product before observation access."
  grammarBoundary := "Every positive finite CHAN-006 carrier, relation, observation, resource record, path family and registered successor boundary."
  dimensions := dimensions "exact-relational-channel-composition"
  exactResult := "CHAN-006 uniquely retains exact-relational-channel-composition, complete channel custody, root forcing, post-registry observation and no extra rule."
  laws := ["Noiseless channel composition pairs each upstream output with its downstream input and retains the unique composed source-terminal relation and both component traces.", "noiseless channel composition transports all three inputs through the exact composed map"]
  inductionBase := "The least channel has one input, one output, one source-bound row and one distinguishable form per registered use."
  inductionStep := "Appending one input, output, sender, receiver, path or channel use preserves prior rows and enumerates every new relation exactly once."
  boundaryExclusions := ["no axiom, imported stochastic channel, Shannon formula or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden input row, erased route, fitted channel distribution or unitless capacity", "no sampled channel family or completed-infinite use limit", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","noiseless channel composition transports all three inputs through the exact composed map",observed⟩, ⟨"complete-channel-census","Every declared input, output, relation, route, codebook and resource row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns noiseless channel composition and forbids omission or duplicate ownership."
  derivation := "Noiseless channel composition pairs each upstream output with its downstream input and retains the unique composed source-terminal relation and both component traces."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact channel witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite channel and use grammar; stochastic noise laws and unregistered infinite-use limits remain explicit boundaries."
  correspondenceTerms := ["noiseless channel composition"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ChannelForms.Entry006
