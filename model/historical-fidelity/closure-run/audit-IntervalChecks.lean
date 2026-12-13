-- Exact arithmetic over the decoded positive endpoints. Source decoding and
-- the native validators have separate checks in remaining_sources.py.
namespace RemainingIntervals
structure Q where
 n : Nat
 d : Nat
structure Box where
 lo : Q
 hi : Q
def le (a b : Q) := decide (a.n * b.d ≤ b.n * a.d)
def eqQ (a b : Q) := le a b && le b a
def good (a : Box) := decide (0 < a.lo.n ∧ 0 < a.lo.d ∧ 0 < a.hi.d) && le a.lo a.hi
def same (a b : Box) := eqQ a.lo b.lo && eqQ a.hi b.hi
def inside (a b : Box) := le b.lo a.lo && le a.hi b.hi
def meets (a b : Box) := le a.lo b.hi && le b.lo a.hi
def mul (a b : Q) : Q := ⟨a.n*b.n,a.d*b.d⟩
def divQ (a b : Q) : Q := ⟨a.n*b.d,a.d*b.n⟩
def product (a b : Box) : Box := ⟨mul a.lo b.lo,mul a.hi b.hi⟩
def quotient (a b : Box) : Box := ⟨divQ a.lo b.hi,divQ a.hi b.lo⟩
def shift (a : Q) (k : Nat) : Q := ⟨a.n+k*a.d,a.d⟩
def displaced (a : Box) : Box := ⟨shift a.hi 1,shift a.hi 2⟩

-- The registered displaced comparison must reject any positive-denominator
-- upper endpoint, independently of the observed target and the source law.
theorem displacedAlwaysMisses (a : Box) (hd : 0 < a.hi.d) :
    meets a (displaced a) = false := by
 have h : a.hi.n * a.hi.d < (a.hi.n + 1 * a.hi.d) * a.hi.d := by
   apply Nat.mul_lt_mul_of_pos_right _ hd
   rw [Nat.one_mul]
   exact Nat.lt_add_of_pos_right hd
 have hn := Nat.not_le_of_gt h
 unfold meets
 have hfalse : le (displaced a).lo a.hi = false := decide_eq_false hn
 rw [hfalse, Bool.and_false]

def check (a predicted observed : Box) (forward reverse : Bool) : Bool :=
 good a && good predicted && good observed && same a predicted &&
 meets a observed && (inside a observed == forward) && (inside observed a == reverse) &&
 meets a ⟨a.hi,a.hi⟩ && !(meets a (displaced a))

def DensityMeasuredRegisteredBox : Box := (product ⟨⟨4151347671,2500000000000000000000000000000000000⟩,⟨324324037,195312500000000000000000000000000000⟩⟩ ⟨⟨602214076000000000000000,1⟩,⟨602214076000000000000000,1⟩⟩)
theorem DensityMeasuredRegistered : check DensityMeasuredRegisteredBox ⟨⟨625000000461504249,625000000000000000000⟩,⟨48828125066636203,48828125000000000000⟩⟩ ⟨⟨50000000037,50000000000000⟩,⟨12500000017,12500000000000⟩⟩ false true = true := by decide

def MassEnergyMeasuredRegisteredBox : Box := (product ⟨⟨91093837111,100000000000000000000000000000000000000000⟩,⟨91093837167,100000000000000000000000000000000000000000⟩⟩ (product ⟨⟨299792458,1⟩,⟨299792458,1⟩⟩ ⟨⟨299792458,1⟩,⟨299792458,1⟩⟩))
theorem MassEnergyMeasuredRegistered : check MassEnergyMeasuredRegisteredBox ⟨⟨2046776446362983920916785951,25000000000000000000000000000000000000000⟩,⟨2046776447621241171148330647,25000000000000000000000000000000000000000⟩⟩ ⟨⟨40935528927,500000000000000000000000⟩,⟨40935528953,500000000000000000000000⟩⟩ true false = true := by decide

def PlasmaMeasuredRegisteredBox : Box := (product ⟨⟨801088317,5000000000000000000000000000⟩,⟨801088317,5000000000000000000000000000⟩⟩ ⟨⟨602214076000000000000000,1⟩,⟨602214076000000000000000,1⟩⟩)
theorem PlasmaMeasuredRegistered : check PlasmaMeasuredRegisteredBox ⟨⟨120606665154137523,1250000000000⟩,⟨120606665154137523,1250000000000⟩⟩ ⟨⟨2412133303,25000⟩,⟨9648533213,100000⟩⟩ true false = true := by decide

def EvolutionMeasuredRegisteredBox : Box := (quotient ⟨⟨1054571817,10000000000000000000000000000000000000000000⟩,⟨527285909,5000000000000000000000000000000000000000000⟩⟩ ⟨⟨10899361805503,2500000000000000000000000000000⟩,⟨10899361805527,2500000000000000000000000000000⟩⟩)
theorem EvolutionMeasuredRegistered : check EvolutionMeasuredRegisteredBox ⟨⟨81120909,3353649786316000000000000⟩,⟨527285909,21798723611006000000000000⟩⟩ ⟨⟨12094421632919,500000000000000000000000000000⟩,⟨2418884326589,100000000000000000000000000000⟩⟩ false true = true := by decide

def SpacetimeLimitSpeedMeasuredRegisteredBox : Box := (quotient ⟨⟨1616237,100000000000000000000000000000000000000000⟩,⟨1616273,100000000000000000000000000000000000000000⟩⟩ ⟨⟨5391187,100000000000000000000000000000000000000000000000000⟩,⟨5391307,100000000000000000000000000000000000000000000000000⟩⟩)
theorem SpacetimeLimitSpeedMeasuredRegistered : check SpacetimeLimitSpeedMeasuredRegisteredBox ⟨⟨1616237000000000,5391307⟩,⟨1616273000000000,5391187⟩⟩ ⟨⟨299792458,1⟩,⟨299792458,1⟩⟩ false true = true := by decide

def BackfillMeasuredPotentialRegisteredBox : Box := (quotient ⟨⟨10899361805503,2500000000000000000000000000000⟩,⟨10899361805527,2500000000000000000000000000000⟩⟩ ⟨⟨801088317,5000000000000000000000000000⟩,⟨801088317,5000000000000000000000000000⟩⟩)
theorem BackfillMeasuredPotentialRegistered : check BackfillMeasuredPotentialRegisteredBox ⟨⟨10899361805503,400544158500⟩,⟨10899361805527,400544158500⟩⟩ ⟨⟨27211386245951,1000000000000⟩,⟨27211386246011,1000000000000⟩⟩ false false = true := by decide

def BackfillMeasuredFieldRegisteredBox : Box := (quotient ⟨⟨27211386245951,1000000000000⟩,⟨27211386246011,1000000000000⟩⟩ ⟨⟨264588605231,5000000000000000000000⟩,⟨264588605313,5000000000000000000000⟩⟩)
theorem BackfillMeasuredFieldRegistered : check BackfillMeasuredFieldRegisteredBox ⟨⟨136056931229755000000000,264588605313⟩,⟨136056931230055000000000,264588605231⟩⟩ ⟨⟨514220675032,1⟩,⟨514220675192,1⟩⟩ false true = true := by decide

def BackfillMeasuredForceRegisteredBox : Box := (quotient ⟨⟨10899361805503,2500000000000000000000000000000⟩,⟨10899361805527,2500000000000000000000000000000⟩⟩ ⟨⟨264588605231,5000000000000000000000⟩,⟨264588605313,5000000000000000000000⟩⟩)
theorem BackfillMeasuredForceRegistered : check BackfillMeasuredForceRegisteredBox ⟨⟨10899361805503,132294302656500000000⟩,⟨10899361805527,132294302615500000000⟩⟩ ⟨⟨3295489401,40000000000000000⟩,⟨82387235051,1000000000000000000⟩⟩ false false = true := by decide

def BackfillMeasuredMomentumRegisteredBox : Box := (product ⟨⟨91093837111,100000000000000000000000000000000000000000⟩,⟨91093837167,100000000000000000000000000000000000000000⟩⟩ ⟨⟨109384563091,50000⟩,⟨175015301,80⟩⟩)
theorem BackfillMeasuredMomentumRegistered : check BackfillMeasuredMomentumRegisteredBox ⟨⟨9964259572669456670101,5000000000000000000000000000000000000000000000⟩,⟨15942815331027492267,8000000000000000000000000000000000000000000⟩⟩ ⟨⟨99642595757,50000000000000000000000000000000000⟩,⟨24910648947,12500000000000000000000000000000000⟩⟩ false true = true := by decide

def BackfillMolarPlanckRegisteredBox : Box := (product ⟨⟨132521403,200000000000000000000000000000000000000000⟩,⟨132521403,200000000000000000000000000000000000000000⟩⟩ ⟨⟨602214076000000000000000,1⟩,⟨602214076000000000000000,1⟩⟩)
theorem BackfillMolarPlanckRegistered : check BackfillMolarPlanckRegisteredBox ⟨⟨19951563564467157,50000000000000000000000000⟩,⟨19951563564467157,50000000000000000000000000⟩⟩ ⟨⟨498789089,1250000000000000000⟩,⟨3990312713,10000000000000000000⟩⟩ true false = true := by decide

def BackfillMolarThermalRegisteredBox : Box := (product ⟨⟨1380649,100000000000000000000000000000⟩,⟨1380649,100000000000000000000000000000⟩⟩ ⟨⟨602214076000000000000000,1⟩,⟨602214076000000000000000,1⟩⟩)
theorem BackfillMolarThermalRegistered : check BackfillMolarThermalRegisteredBox ⟨⟨207861565453831,25000000000000⟩,⟨207861565453831,25000000000000⟩⟩ ⟨⟨4157231309,500000000⟩,⟨8314462619,1000000000⟩⟩ true false = true := by decide

def BackfillMeasuredWaveEnergyRegisteredBox : Box := (product (product ⟨⟨2194746313629,200000⟩,⟨10973731568169,1000000⟩⟩ ⟨⟨299792458,1⟩,⟨299792458,1⟩⟩) ⟨⟨132521403,200000000000000000000000000000000000000000⟩,⟨132521403,200000000000000000000000000000000000000000⟩⟩)
theorem BackfillMeasuredWaveEnergyRegistered : check BackfillMeasuredWaveEnergyRegisteredBox ⟨⟨43597447222012104003715592523,20000000000000000000000000000000000000000000000⟩,⟨217987236110537267024293705503,100000000000000000000000000000000000000000000000⟩⟩ ⟨⟨10899361805503,5000000000000000000000000000000⟩,⟨10899361805527,5000000000000000000000000000000⟩⟩ true false = true := by decide

def BackfillMeasuredFrequencyRegisteredBox : Box := (product ⟨⟨2194746313629,200000⟩,⟨10973731568169,1000000⟩⟩ ⟨⟨299792458,1⟩,⟨299792458,1⟩⟩)
theorem BackfillMeasuredFrequencyRegistered : check BackfillMeasuredFrequencyRegisteredBox ⟨⟨328984196024638405041,100000⟩,⟨1644920980126789534701,500000⟩⟩ ⟨⟨3289841960246400,1⟩,⟨3289841960253600,1⟩⟩ false false = true := by decide

def MassEnergyMeasuredLinkedBox : Box := (product ⟨⟨91093837111,100000000000000000000000000000000000000000⟩,⟨91093837167,100000000000000000000000000000000000000000⟩⟩ (product SpacetimeLimitSpeedMeasuredRegisteredBox SpacetimeLimitSpeedMeasuredRegisteredBox))
theorem MassEnergyMeasuredLinked : check MassEnergyMeasuredLinkedBox ⟨⟨237957329024918984911759,2906619116824900000000000000000000000⟩,⟨237967929793828324331343,2906489726896900000000000000000000000⟩⟩ ⟨⟨40935528927,500000000000000000000000⟩,⟨40935528953,500000000000000000000000⟩⟩ false true = true := by decide

def BackfillMeasuredFieldLinkedBox : Box := (quotient BackfillMeasuredPotentialRegisteredBox ⟨⟨264588605231,5000000000000000000000⟩,⟨264588605313,5000000000000000000000⟩⟩)
theorem BackfillMeasuredFieldLinked : check BackfillMeasuredFieldLinkedBox ⟨⟨108993618055030000000000000000000,211958840527568428221⟩,⟨108993618055270000000000000000000,211958840461879186227⟩⟩ ⟨⟨514220675032,1⟩,⟨514220675192,1⟩⟩ false true = true := by decide

def BackfillMeasuredWaveEnergyLinkedBox : Box := (product (product ⟨⟨2194746313629,200000⟩,⟨10973731568169,1000000⟩⟩ SpacetimeLimitSpeedMeasuredRegisteredBox) ⟨⟨132521403,200000000000000000000000000000000000000000⟩,⟨132521403,200000000000000000000000000000000000000000⟩⟩)
theorem BackfillMeasuredWaveEnergyLinked : check BackfillMeasuredWaveEnergyLinkedBox ⟨⟨470083922563276604768044419,215652280000000000000000000000000000000000000⟩,⟨2350471965976451616972674211,1078237400000000000000000000000000000000000000⟩⟩ ⟨⟨10899361805503,5000000000000000000000000000000⟩,⟨10899361805527,5000000000000000000000000000000⟩⟩ false true = true := by decide

def BackfillMeasuredFrequencyLinkedBox : Box := (product ⟨⟨2194746313629,200000⟩,⟨10973731568169,1000000⟩⟩ SpacetimeLimitSpeedMeasuredRegisteredBox)
theorem BackfillMeasuredFrequencyLinked : check BackfillMeasuredFrequencyLinkedBox ⟨⟨17736150988503970365000,5391307⟩,⟨17736546042879214137000,5391187⟩⟩ ⟨⟨3289841960246400,1⟩,⟨3289841960253600,1⟩⟩ false true = true := by decide

end RemainingIntervals

#print axioms RemainingIntervals.BackfillMeasuredFieldLinked
#print axioms RemainingIntervals.BackfillMeasuredFieldRegistered
#print axioms RemainingIntervals.BackfillMeasuredForceRegistered
#print axioms RemainingIntervals.BackfillMeasuredFrequencyLinked
#print axioms RemainingIntervals.BackfillMeasuredFrequencyRegistered
#print axioms RemainingIntervals.BackfillMeasuredMomentumRegistered
#print axioms RemainingIntervals.BackfillMeasuredPotentialRegistered
#print axioms RemainingIntervals.BackfillMeasuredWaveEnergyLinked
#print axioms RemainingIntervals.BackfillMeasuredWaveEnergyRegistered
#print axioms RemainingIntervals.BackfillMolarPlanckRegistered
#print axioms RemainingIntervals.BackfillMolarThermalRegistered
#print axioms RemainingIntervals.DensityMeasuredRegistered
#print axioms RemainingIntervals.EvolutionMeasuredRegistered
#print axioms RemainingIntervals.MassEnergyMeasuredLinked
#print axioms RemainingIntervals.MassEnergyMeasuredRegistered
#print axioms RemainingIntervals.PlasmaMeasuredRegistered
#print axioms RemainingIntervals.SpacetimeLimitSpeedMeasuredRegistered
#print axioms RemainingIntervals.displacedAlwaysMisses
