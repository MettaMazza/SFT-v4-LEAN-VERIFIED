import SFT.Chemistry.SmithiumSpectroscopicClasses
import SFT.Host.Canonical
import SFT.Host.EntryIO
import SFT.Host.ListIteration
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
open SFT.Chemistry.SmithiumSpectroscopicClasses SFT.Host.Canonical

def main : IO Unit := do
 let r ← match spectroscopicClassRecord with
 | .error e => throw (IO.userError e)
 | .ok r => pure r
 SFT.Host.EntryIO.println (render (.object [
 ("conventional_orbital_label",.text r.conventionalOrbitalLabel),
 ("conventional_orbital_rank",.integer (.ofNat r.conventionalOrbitalRank)),
 ("fold_orbit_rank",.integer (.ofNat r.foldOrbitRank)),
 ("capacity",.integer (.ofNat r.capacity)),
 ("occupation",.integer (.ofNat r.occupation)),
 ("holes",.integer (.ofNat r.holes)),
 ("electric_dipole_adjacent_classes",.array (r.electricDipoleAdjacentClasses.map Value.text)),
 ("line_energy",.text r.lineEnergy),("wavelength",.text r.wavelength)]))
