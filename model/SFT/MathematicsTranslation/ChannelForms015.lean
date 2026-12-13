import SFT.MathematicsTranslation.ChannelFormsCommon
namespace SFT.MathematicsTranslation.ChannelForms.Entry015
def observed : Bool := observation 15
def spec : LawSpec where
  claimId := "SFT-INFO-CHAN-NETWORK-CUT-015"
  title := "Network channel and cut boundary"
  statement := "Network transport retains every source-terminal path; a cut is a held edge selection meeting every such path, and its exact crossing support bounds distinguishable transport."
  dependencies := ["SFT-INFO-COMP-COMPLETENESS-014", "SFT-INFO-CHAN-BIDIRECTIONAL-014"]
  generationRule := "Generate the complete eight-axis CHAN-015 product before observation access."
  grammarBoundary := "Every positive finite CHAN-015 carrier, relation, observation, resource record, path family and registered successor boundary."
  dimensions := dimensions "complete-path-and-cut-ledger"
  exactResult := "CHAN-015 uniquely retains complete-path-and-cut-ledger, complete channel custody, root forcing, post-registry observation and no extra rule."
  laws := ["Network transport retains every source-terminal path; a cut is a held edge selection meeting every such path, and its exact crossing support bounds distinguishable transport.", "the registered network has two edge-disjoint source-terminal paths and removing both source edges closes transport"]
  inductionBase := "The least channel has one input, one output, one source-bound row and one distinguishable form per registered use."
  inductionStep := "Appending one input, output, sender, receiver, path or channel use preserves prior rows and enumerates every new relation exactly once."
  boundaryExclusions := ["no axiom, imported stochastic channel, Shannon formula or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden input row, erased route, fitted channel distribution or unitless capacity", "no sampled channel family or completed-infinite use limit", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the registered network has two edge-disjoint source-terminal paths and removing both source edges closes transport",observed⟩, ⟨"complete-channel-census","Every declared input, output, relation, route, codebook and resource row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns network channel and cut boundary and forbids omission or duplicate ownership."
  derivation := "Network transport retains every source-terminal path; a cut is a held edge selection meeting every such path, and its exact crossing support bounds distinguishable transport."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact channel witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite channel and use grammar; stochastic noise laws and unregistered infinite-use limits remain explicit boundaries."
  correspondenceTerms := ["network channel and cut boundary"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.ChannelForms.Entry015
