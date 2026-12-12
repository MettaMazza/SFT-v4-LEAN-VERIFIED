import SFT.MathematicsTranslation.DataRecordsRoundTrip
namespace SFT.MathematicsTranslation.DataRecordsRoundTrip
set_option maxRecDepth 12000
def printedPackage := "[[\"source-A\", \"temperature\", [21, 2]], [\"schema\", \"unit\", \"source\"], [[\"capture\", null], [\"publish\", \"capture\"]]]"
theorem serialized : dumps package = printedPackage := by decide +kernel
end SFT.MathematicsTranslation.DataRecordsRoundTrip
