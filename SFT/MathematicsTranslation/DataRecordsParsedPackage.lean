import SFT.MathematicsTranslation.DataRecordsParsedLiteral
namespace SFT.MathematicsTranslation.DataRecordsRoundTrip
open SFT.Host.Canonical
private theorem equalDigest (a b : Value) (h : render a = render b) :
    (DataRecordsReconstruction.digest a == DataRecordsReconstruction.digest b) = true := by
  unfold DataRecordsReconstruction.digest
  rw [h]
  exact beq_self_eq_true _
private theorem compareParsed (a : Value) (r : Option Value)
    (h : r.map render = some (render a)) :
    r.any (fun b => DataRecordsReconstruction.digest a == DataRecordsReconstruction.digest b) = true := by
  cases r with
  | none => cases h
  | some b => exact equalDigest a b (Option.some.inj h).symm
theorem checked : witness = true :=
  compareParsed package (loads (dumps package)) (by rw [serialized]; exact parsed)
end SFT.MathematicsTranslation.DataRecordsRoundTrip
