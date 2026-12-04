import SFT.Chemistry.SmithiumJointDetection
import SFT.Chemistry.SmithiumLifetimeBoundary
namespace SFT.Chemistry.SmithiumFamilyObservation
open SFT.Host
set_option maxRecDepth 20000
set_option maxHeartbeats 100000000

def formalFamily : List String := [
 "SFT-CHEM-SMITHIUM-SYNTHESIS-CONSERVATION-001",
 "SFT-CHEM-SMITHIUM-DECAY-CHANNEL-LEDGER-001",
 "SFT-CHEM-SMITHIUM-LIFETIME-BOUNDARY-001",
 "SFT-CHEM-SMITHIUM-ION-OXIDATION-LADDER-001",
 "SFT-CHEM-SMITHIUM-SPECTROSCOPIC-CLASSES-001",
 "SFT-CHEM-SMITHIUM-CHEMICAL-SEPARATION-001",
 "SFT-CHEM-SMITHIUM-JOINT-DETECTION-001"]
def distinctFamily : Bool := formalFamily.all (fun name => (formalFamily.filter (Text.equal name)).length == 1)
theorem sevenSealedLaws : formalFamily.length = 7 := rfl
theorem allSevenDistinct : distinctFamily = true := rfl

def predictionFeatures : List String := [
 "current-known-element-boundary-118",
 "official-table-release-includes-element-118",
 "superheavy-production-by-heavy-ion-fusion",
 "identification-by-implantation-alpha-decay-or-spontaneous-fission",
 "electric-dipole-one-electron-orbital-rank-change-one",
 "smithium-126-remains-standing-unobserved-beyond-current-boundary"]
def predictionLabel : String := Text.intercalate "__" predictionFeatures
theorem sixFeatures : predictionFeatures.length = 6 := rfl
theorem standingStatus : SmithiumJointDetection.jointDetectionRecord.currentStatus = "standing-unobserved-prediction" := SmithiumJointDetection.standingPrediction

def resultClassNames : List String := ["absent","adverse","favorable_correspondence","unresolved"]
theorem fourHeldClasses : resultClassNames.length = 4 := rfl
end SFT.Chemistry.SmithiumFamilyObservation
