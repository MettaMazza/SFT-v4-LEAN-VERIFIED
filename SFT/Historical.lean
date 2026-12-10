import SFT.Historical.LoopReturn
import SFT.Historical.HostIdentity
import SFT.Historical.Retrieval
import SFT.Historical.Coupling
import SFT.Historical.Nested
import SFT.Historical.Phase
import SFT.Historical.Temporal
import SFT.Historical.Vacuum
import SFT.Historical.Correspondence
import SFT.Historical.Prediction
import SFT.Historical.Conduit
import SFT.Historical.TransientLoop
import SFT.Historical.Gates
import SFT.Historical.GateTables
import SFT.Historical.Derivation
import SFT.Historical.Approximation
import SFT.Historical.Intervals
import SFT.Historical.Search
import SFT.Historical.Generated
import SFT.Historical.Bidirectional
import SFT.Historical.DarkSectors
import SFT.Historical.Market
import SFT.Historical.DrawData
import SFT.Historical.Draws
import SFT.Historical.Frontier
import SFT.Historical.Wright
import SFT.Historical.Collapse
import SFT.Historical.NumberProblems
import SFT.Historical.Tape
import SFT.Historical.Relations

/-!
# Restored historical derivations

The source collection is Maria Smith's SFT-v1, preserved under
publication/emergency/riemann-comparison/original-snapshots. The theorem
names below distinguish the exact mathematical conclusions from the wider
interpretations in the original investigations.

* HostIdentity, Retrieval, Coupling, Nested and Phase contain the orbit,
  memory, communication and nested-state results. Temporal includes the
  steering and reverse-access controls.
* Vacuum and Correspondence contain the cycle, Tesla, inertia, dilution,
  preimage and prime-sector results.
* Conduit and TransientLoop implement the closed and coupled searches and
  the recorded-bit reversal used in the synthetic time loop.
* Gates classifies the total Boolean functions of the ONE, Fold, Take and
  Rotate expression grammar on thirds. Supplying extra constants changes
  the grammar. A mixed Rotate returns ONE. Taking ONE from ONE then fails.
* DarkSectors restores the mixing, complete colour fibre and running laws
  from dark_ckm.py, dark_baryon.py and new_force_running.py. The properSubset
  theorem isolates the additional completeness assumption.
* Market keeps the reported fitting experiment separate from the archived
  directional program. Tracker tests use the bundled observations only.
* Draws restores the lottery scans and post-draw scoring. The literal archive
  contains 72 rows. Both source order and chronological order are tested.
* Frontier checks the transient examples, spacing rule, reciprocal law and
  preregistered redshift centres. The joint statistic takes supplied smoothed
  counts and null pairs. No smoothing rule was specified in the preregistration.
* Wright separates the triangular simulator from the square-law manuscript
  and Pocket calculation. The force table gives model outputs per metre of
  radius where the manuscript leaves radius symbolic.
* Collapse proves both directions of the RED-3 memory correspondence for
  arbitrary histories. It uses the strict upper-half test from that account.
* NumberProblems restores the bounded Collatz and prime calculations and
  tests the scope of the mirror and finite-depth arguments.
* Tape preserves the original binary encoding and supplies a reversible
  encoder for arbitrary finite tapes under the strict midpoint convention.
* Relations restores lattice reduction, the affine fallback and exact
  residual checks for the two assigned gravity and electromagnetic inputs.
* Prediction proves the googol-step result and the least return of the
  circle example. Intervals and Approximation implement the distinct
  interval and tolerance questions.
* Derivation, Search, Bidirectional and Generated implement orbit admission,
  derivation search and generation. A hypothesis is explicit in the proof tree.
  firstRound retains tied witnesses for the default examples. findDerivation
  accepts custom divisors and depth, breaking ties in insertion order.
  exactResult proves equality of the verified result and requested state.

Run sh historical-fidelity/build-restored.sh from the project root with
the foundation dependencies built. Python reads syntax trees as data.
Lean checks the rules and evaluates the extracted instructions. No archived
program or generated Python function is executed. These results have no
automatic effect on the published coverage count.
-/
