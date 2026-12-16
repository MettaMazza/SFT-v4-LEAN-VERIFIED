import SFT.Materials.ExtIndependent

namespace SFT.Materials.ExtLabelHistory

-- Reconstruct only the label difference documented in the archived halt report.
-- The historical engine is never invoked. The admitted validator remains unchanged.
def axes (relation rejectedObservation : String) : List (String × String) :=
 [("terminal-label-only","complete-positive-extreme-material-carrier"),
  ("imported-response-model",relation),
  ("endpoint-only","complete-extreme-condition-state-path"),
  (rejectedObservation,"specimen-method-condition-scale-uncertainty-held"),
  ("headline-only","complete-trace"),
  ("target-or-prior-model","root-bound-forward-forcing"),
  ("selected-instance","positive-finite-successor-closure"),
  ("fit-exception-extra-rule","no-extra-rule")]

def coordinates (relation rejectedObservation : String) :=
 (axes relation rejectedObservation).foldr
   (fun pair acc => [pair.1,pair.2].flatMap fun x => acc.map (x :: ·)) [[]]

def surface (relation rejectedObservation : String) : List String × String :=
 ((coordinates relation rejectedObservation).map (SFT.Host.Text.intercalate "__"),
  SFT.Host.Text.intercalate "__" ((axes relation rejectedObservation).map Prod.snd))

def pressure := "specimen-pressure-state-transition-method-uncertainty-path"
def priorLabel := "condition-erased"
def frozenLabel := "specimen-method-erased"

theorem frozenSurface :
    ExtIndependent.surface "SFT-MAT-EXT-HIGH-PRESSURE-STATE-001" =
      .ok (surface pressure frozenLabel) := rfl

theorem sameSurvivor (relation : String) :
    (surface relation priorLabel).2 = (surface relation frozenLabel).2 := rfl

def changed (relation : String) :=
 ((coordinates relation priorLabel).zip (coordinates relation frozenLabel)).filter
   fun p => p.1 != p.2

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem pressureCounts :
    (coordinates pressure priorLabel).length = 256 ∧
    (coordinates pressure frozenLabel).length = 256 ∧
    (changed pressure).length = 128 := by decide +kernel

theorem changedObservationOnly :
    ((changed pressure).all fun p =>
      (p.1.drop 3).head? == some priorLabel && (p.2.drop 3).head? == some frozenLabel &&
      p.1.set 3 frozenLabel == p.2) = true := by decide +kernel

end SFT.Materials.ExtLabelHistory
