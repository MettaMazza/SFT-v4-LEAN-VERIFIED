import SFT.Chemistry.ElectronSpinPrediction
namespace SFT.Chemistry.ResonanceEquivalentPrediction
open SFT.Host ElectronSpinPrediction
abbrev J := Canonical.Value
-- Values are the source's str conversions in IDENTITY_KEYS order.
set_option genInjectivity false in
structure Identity where
 targetId : String
 sourceRecordOrdinal : String
 sourceId : String
 authority : String
 registeredIdentity : String
 sourceRecordRole : String
 custodyClass : String

theorem Identity.mk.inj {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} (h : Identity.mk x0 x1 x2 x3 x4 x5 x6 = Identity.mk y0 y1 y2 y3 y4 y5 y6) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Identity.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} : Identity.mk x0 x1 x2 x3 x4 x5 x6 = Identity.mk y0 y1 y2 y3 y4 y5 y6 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  constructor
  · exact Identity.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    rfl


def identityValues (row : Identity) : List String :=
 [row.sourceRecordOrdinal,row.sourceId,row.authority,row.registeredIdentity,row.sourceRecordRole,row.custodyClass]
def expectedLaws : List String := ["one-complete-molecular-carrier","multiple-formal-encodings",
 "complete-fold-fibre-complement","representation-not-equilibrium-or-species"]
def programDocument (rows : List Identity) : J :=
 let indexed := rows.zipIdx 1
 let body := indexed.flatMap fun (row,ordinal) =>
  let stem := numbered "resonance-equivalence-record-" ordinal
  let identities := (identityValues row).zipIdx 1
  let laws := expectedLaws.zipIdx (1+(identityValues row).length)
  [instruction "label" (Text.append stem "-target") ["target-id",row.targetId]] ++
  (identities.map fun (value,position) => instruction "label" (numbered (Text.append stem "-identity-") position)
   ["registered-source-identity",value]) ++
  (laws.map fun (value,position) => instruction "label" (numbered (Text.append stem "-law-") position)
   ["representation-law",value]) ++
  [instruction "word" (Text.append stem "-word")
   (["premise"] ++ identities.map (fun (_,position) => numbered (Text.append stem "-identity-") position) ++
    laws.map (fun (_,position) => numbered (Text.append stem "-law-") position))]
 let tableArguments := indexed.flatMap fun (_,ordinal) =>
  let stem := numbered "resonance-equivalence-record-" ordinal
  [Text.append stem "-target",Text.append stem "-word"]
 .object [("schema",.text "sft-v3-fold-program/1"),
 ("program_id",.text "SFT-EXP-CHEM-RESONANCE-EQUIVALENT-REPRESENTATION-002-value-free-vector"),
 ("instructions",.array ([instruction "input" "premise" ["registered-premise"]] ++ body ++
 [instruction "table" "complete-representation-vector" tableArguments,
 instruction "emit" "" ["complete-representation-vector"]]))]
#print axioms identityValues
#print axioms expectedLaws
#print axioms programDocument
end SFT.Chemistry.ResonanceEquivalentPrediction
