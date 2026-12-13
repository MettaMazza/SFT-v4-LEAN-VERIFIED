import SFT.Applications.Discovery.CorpusRunner
namespace SFT.Applications.Discovery.FoundationRegistry
open SFT.Applications.Discovery.CorpusRunner
open SFT.Applications.Discovery.FoundationCallbacks
def pureClaims : List Claim := [
 ⟨"Q1","DEF","the One is unity; a position is a part of the One in (0,1]; unison = ratio One","definition",none⟩,
 ⟨"Q2","DEF","the fold: double the part, then cast out the One","definition",none⟩,
 ⟨"Q3","DEF","relation between two ones = their ratio (proportion); separation = part between, short way","definition",none⟩,
 ⟨"Q4","THM","the One unfolds to 2^k distinct positions in k folds","R1",some (pure (.ok kLeaves))⟩,
 ⟨"Q5","THM","the fold reveals one bit per fold; the revealed bits reconstruct the part exactly","R2",some (pure (.ok kUnfold))⟩,
 ⟨"Q6","THM","count 2^k and measure one-in-2^k are one quantity; count*measure = the One","R3",some (pure (.ok kMeasure))⟩,
 ⟨"Q7","THM","the even division of the whole folds to an even division — the monad is fold-fixed","R4",some (pure kMonad)⟩,
 ⟨"Q8","THM","separation doubles under the fold: self-perception repels (multiplier = the fold factor)","R5",some (pure kRepel)⟩,
 ⟨"Q9","THM","relative views telescope and commute: view(c:a) = view(c:b) * view(b:a)","R6",some (pure (.ok kViews))⟩,
 ⟨"Q10","THM","holding threshold is the ratio (m-1)/m (the half-One for the doubling fold); no pi","R7",some (pure kThreshold)⟩,
 ⟨"Q11","THM","domain closure: the fold maps every generated object into the domain — the system is closed under its own operation","R8",some (pure (.ok kClosure))⟩,
 ⟨"Q12","THM","opposition (relations): reciprocal(r) times r returns the One — balance is the One, not zero","R9",some (pure (.ok kReciprocal))⟩,
 ⟨"Q13","THM","opposition (positions): separation(p, antipode(p)) is the half-One; strengthened by R11 to the fold-fiber structure","R10",some (pure kAntipode)⟩,
 ⟨"Q14","THM","the fold identifies a position with its antipode: fold(p)=fold(antipode(p)); the antipodal pair is the fold fiber","R11",some (pure (.ok kFoldFiber))⟩
]
def emergenceClaims : List Claim := [
 ⟨"E1","THM","interlocking exact cycles: two periodic parts return at the lcm of their periods (beat period)","RB1",some (pure (.ok eLcm))⟩,
 ⟨"E2","THM","a power-of-two lattice is all-dyadic and folds into the single region of the One","RB2",some (pure eDyadicCollapse)⟩,
 ⟨"E3","OBS","an odd-denominator lattice folds to occupancy across all regions (the even whole) — measured","measured",some (pure eOddSpread)⟩,
 ⟨"E4","OBS","under the pairwise coupled fold the ensemble collapses to one region at g = the half-One — measured","measured",some (pure eThresholdClustering)⟩,
 ⟨"E5","THM","two interlocking streams give a separation-modulation periodic with the beat period","RB3",some (pure eModulationPeriodic)⟩,
 ⟨"E6","OBS","over the beat period the separation visits both together (near unison) and opposed (near the half-One) states — measured","measured",some (pure eModulationProfile)⟩,
 ⟨"A1","THM","superposition conserves total presence: total(superpose(A,B)) = total(A)+total(B), positive combination, no cancellation","A1",some eConservation⟩,
 ⟨"A2","OBS","interference as density contrast: superposed sources give high-presence regions and gaps (positive magnitudes, no negative cancellation) — measured","measured",some (pure eInterferenceContrast)⟩
]
end SFT.Applications.Discovery.FoundationRegistry
