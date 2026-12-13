import SFT.MathematicsTranslation.ChannelFormsCommon
namespace SFT.MathematicsTranslation.ChannelForms.Entry012
def observed : Bool := observation 12
def spec : LawSpec where
  claimId := "SFT-INFO-CHAN-RELAY-012"
  title := "Relay channel support"
  statement := "A relay channel retains each source-relay and relay-terminal transition and enumerates every complete source-terminal route rather than collapsing routes into terminal reachability."
  dependencies := ["SFT-INFO-COMP-COMPLETENESS-014", "SFT-INFO-CHAN-BROADCAST-011"]
  generationRule := "Generate the complete eight-axis CHAN-012 product before observation access."
  grammarBoundary := "Every positive finite CHAN-012 carrier, relation, observation, resource record, path family and registered successor boundary."
  dimensions := dimensions "source-relay-terminal-path-ledger"
  exactResult := "CHAN-012 uniquely retains source-relay-terminal-path-ledger, complete channel custody, root forcing, post-registry observation and no extra rule."
  laws := ["A relay channel retains each source-relay and relay-terminal transition and enumerates every complete source-terminal route rather than collapsing routes into terminal reachability.", "relay support retains both complete source-to-terminal paths"]
  inductionBase := "The least channel has one input, one output, one source-bound row and one distinguishable form per registered use."
  inductionStep := "Appending one input, output, sender, receiver, path or channel use preserves prior rows and enumerates every new relation exactly once."
  boundaryExclusions := ["no axiom, imported stochastic channel, Shannon formula or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden input row, erased route, fitted channel distribution or unitless capacity", "no sampled channel family or completed-infinite use limit", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","relay support retains both complete source-to-terminal paths",observed⟩, ⟨"complete-channel-census","Every declared input, output, relation, route, codebook and resource row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns relay channel support and forbids omission or duplicate ownership."
  derivation := "A relay channel retains each source-relay and relay-terminal transition and enumerates every complete source-terminal route rather than collapsing routes into terminal reachability."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact channel witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite channel and use grammar; stochastic noise laws and unregistered infinite-use limits remain explicit boundaries."
  correspondenceTerms := ["relay channel support"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ChannelForms.Entry012
