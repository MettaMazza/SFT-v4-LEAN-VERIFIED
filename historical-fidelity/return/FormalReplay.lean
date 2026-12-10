import SFT.Physics.HistoricalFormalSources
open SFT.Physics SFT.Host.Canonical HistoricalFormalSources LeptonIntervals
open SFT.Physics.RunningConvergenceMeasurement (field sameValue)
set_option maxRecDepth 20000
set_option maxHeartbeats 8000000

open CollectiveObservationValidation in
private def gateCollective (target : Value) : Except String Value := do
 let analysis ← CollectiveObservationMeasurement.exactCollectiveAnalysis target
 let yes := fun key => SymmetricRecords.truthy (PostNewtonianRecords.getDefault analysis key)
 let formal := CollectiveObservationWitnesses.witnesses.all CollectiveObservationWitnesses.Witness.passed
 let allRows := yes "all_rows_retained"
 let empirical := yes "blackbody_exponent_matches" && yes "blackbody_coefficient_agreement" && yes "blackbody_shape_agreement" && yes "acoustic_precision_retained" && yes "laser_positive" && yes "laser_feedback_narrows" && yes "plasma_direct_relation" && yes "alfven_record_complete" && allRows
 let tampered := replaceField target "blackbody_exponent" (.integer 3)
 let tamperedAnalysis ← CollectiveObservationMeasurement.exactCollectiveAnalysis tampered
 let tamperedRejected := !SymmetricRecords.truthy (PostNewtonianRecords.getDefault tamperedAnalysis "blackbody_exponent_matches")
 let passed := formal && empirical && tamperedRejected
 return .object [("analysis",analysis),("formal",.boolean formal),("empirical",.boolean empirical),("passed",.boolean passed)]

open StellarObservationValidation in
private def gateStellar (target : Value) : Except String Value := do
 let analysis ← StellarObservationAnalysis.exactAnalysis target
 let yes := fun key => SymmetricRecords.truthy (PostNewtonianRecords.getDefault analysis key)
 let formal := formalPass
 let allRows := yes "all_sources_retained"
 let empirical := yes "solar_reference_inside_observed_interval" && yes "solar_reference_not_sft_prediction" && yes "all_six_stellar_rows_retained" && yes "only_high_mass_row_contains_four" && yes "only_very_high_mass_row_contains_three" && sameValue (PostNewtonianRecords.getDefault analysis "sparc_galaxy_count") (.integer 175) && sameValue (PostNewtonianRecords.getDefault analysis "btfr_galaxy_count") (.integer 153) && !yes "btfr_central_contains_four" && yes "btfr_systematic_contains_four" && sameValue (PostNewtonianRecords.getDefault analysis "bullet_separation_significance") (RunningConvergenceCertificate.rat (normalize 8 1 (by decide))) && yes "bullet_mass_follows_galaxies" && yes "moon_one_to_one" && yes "mercury_is_three_to_two_boundary" && yes "mercury_is_not_one_to_one" && yes "all_sources_retained"
 let stellarAnalysis ← StellarObservationAnalysis.exactAnalysis (← erasedStellar target)
 let stellarRejected := !SymmetricRecords.truthy (PostNewtonianRecords.getDefault stellarAnalysis "all_six_stellar_rows_retained")
 let centralAnalysis ← StellarObservationAnalysis.exactAnalysis (← centralOnly target)
 let centralRejected := !SymmetricRecords.truthy (PostNewtonianRecords.getDefault centralAnalysis "btfr_systematic_contains_four")
 let lunarAnalysis ← StellarObservationAnalysis.exactAnalysis (← falseLunarLock target)
 let lunarRejected := !SymmetricRecords.truthy (PostNewtonianRecords.getDefault lunarAnalysis "moon_one_to_one")
 let mercuryAnalysis ← StellarObservationAnalysis.exactAnalysis (← erasedMercury target)
 let mercuryRejected := !SymmetricRecords.truthy (PostNewtonianRecords.getDefault mercuryAnalysis "mercury_is_three_to_two_boundary")
 let passed := formal && empirical && stellarRejected && centralRejected && lunarRejected && mercuryRejected
 return .object [("analysis",analysis),("formal",.boolean formal),("empirical",.boolean empirical),("passed",.boolean passed)]

private def getResult {α : Type} (r : Except String α) : IO α := do
 match r with
 | .ok x => return x
 | .error e => throw (IO.userError e)
private def rejected {α : Type} (r : Except String α) : IO Unit := do
 match r with
 | .ok _ => throw (IO.userError "changed file accepted")
 | .error _ => pure ()
private def readFiles (dir : System.FilePath) (paths : List (String × String)) : IO Files := do
 paths.mapM fun (p,_) => do pure (p,← IO.FS.readBinFile (dir / p))
private def readRecord (path : String) : IO Value := do
 getResult (decode (← IO.FS.readBinFile path))
def main (args : List String) : IO Unit := do
 let family::dir::seal::host::impl::altered::examples := args | throw (IO.userError "missing inputs")
 let snap ← getResult (HostilePackage.snapshotFromFiles "review" (some []) (some []))
 let alternate ← readRecord altered
 if family == "Collective" then
  let files ← readFiles (System.FilePath.mk dir) CollectiveObservationRecords.sourceHashes
  let baseline ← getResult (collective files seal host impl snap snap)
  IO.println (render baseline.value)
  let path := CollectiveObservationRecords.sourcePath
  rejected (collective [] seal host impl snap snap)
  rejected (collective ((path, (← IO.FS.readBinFile altered)) :: files) seal host impl snap snap)
  -- Exercise the historical two-input interface separately. This is a
  -- deliberately mismatched record, never a candidate for registration.
  let separate ← getResult (CollectiveObservationValidation.validate files alternate CollectiveObservationExperiment.claimId seal host impl snap snap)
  IO.println (render separate.value)
  for pathIn in examples do
   let record ← readRecord pathIn
   let result ← getResult (gateCollective (← getResult (field record "registered_target")))
   IO.println (render result)
  return
 if family == "Stellar" then
  let files ← readFiles (System.FilePath.mk dir) StellarObservationRecords.sourceHashes
  let baseline ← getResult (stellar files seal host impl snap snap)
  IO.println (render baseline.value)
  let path := StellarObservationRecords.sourcePath
  rejected (stellar [] seal host impl snap snap)
  rejected (stellar ((path, (← IO.FS.readBinFile altered)) :: files) seal host impl snap snap)
  -- Exercise the historical two-input interface separately. This is a
  -- deliberately mismatched record, never a candidate for registration.
  let separate ← getResult (StellarObservationValidation.validate files alternate StellarObservationExperiment.claimId seal host impl snap snap)
  IO.println (render separate.value)
  for pathIn in examples do
   let record ← readRecord pathIn
   let result ← getResult (gateStellar record)
   IO.println (render result)
  return
 throw (IO.userError "unknown family")
