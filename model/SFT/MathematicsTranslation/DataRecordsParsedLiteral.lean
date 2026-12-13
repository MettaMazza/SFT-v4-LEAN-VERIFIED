import SFT.MathematicsTranslation.DataRecordsSerialized
namespace SFT.MathematicsTranslation.DataRecordsRoundTrip
set_option maxRecDepth 12000
theorem parsed : (loads printedPackage).map SFT.Host.Canonical.render = some (SFT.Host.Canonical.render package) := by rfl
end SFT.MathematicsTranslation.DataRecordsRoundTrip
