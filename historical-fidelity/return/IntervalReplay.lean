import SFT.Physics.DensityMeasured
import SFT.Physics.MassEnergyMeasured
import SFT.Physics.PlasmaMeasured
import SFT.Physics.EvolutionMeasured
import SFT.Physics.SpacetimeLimitSpeedMeasured
import SFT.Physics.BackfillMeasuredPotential
import SFT.Physics.BackfillMeasuredField
import SFT.Physics.BackfillMeasuredForce
import SFT.Physics.BackfillMeasuredMomentum
import SFT.Physics.BackfillMolarPlanck
import SFT.Physics.BackfillMolarThermal
import SFT.Physics.BackfillMeasuredWaveEnergy
import SFT.Physics.BackfillMeasuredFrequency

open SFT.Physics SFT.Host.Canonical EvolutionMeasuredSource
private def reportValue (r : Except String Value) : IO Unit := do
 match r with
 | .error e => throw (IO.userError e)
 | .ok v => IO.println (render v)

private def substitute (original : Interval) (key : String)
    (replacement : Option (String × CapabilityValues.Value)) : Except String Interval := do
 match replacement with
 | none => return original
 | some (k,p) =>
   if k != key then return original
   let (l,h) ← endpoints p
   return { original with lower := l, upper := h, central := l }

private def probe (pred target : CapabilityValues.Value) : Except String Value := do
 let (l,h) ← endpoints pred
 let a ← ratioValue l
 let b ← ratioValue h
 let delta := LeptonIntervals.half
 let above ← ratioValue (LeptonIntervals.add h delta)
 let below ← ratioValue (LeptonIntervals.multiply l delta)
 if !(← overlap pred (.pair a a)) then throw "lower contact"
 if !(← overlap pred (.pair b b)) then throw "upper contact"
 if (← overlap pred (.pair above above)) then throw "above"
 if (← overlap pred (.pair below below)) then throw "below"
 match endpoints (.pair above below) with
 | .ok _ => throw "reversed endpoints accepted"
 | .error _ => pure ()
 return .object [("predicted",intervalJSON (l,h)),("overlap",.boolean (← overlap pred target))]

private def runDensityMeasured (rows : List (List Char)) (replacement : Option (String × CapabilityValues.Value)) : Except String CapabilityValues.Value := do
 let v0 ← loadRows rows "atomic mass constant" "kg"
 let v0 ← substitute v0 "atomic_mass" replacement
 let v1 ← loadRows rows "Avogadro constant" "mol^-1"
 let v1 ← substitute v1 "count" replacement
 let values ← SFT.Physics.DensityMeasured.inputs v0 v1
 return (← CapabilityExecution.execute SFT.Physics.DensityMeasured.program values).output

private def runMassEnergyMeasured (rows : List (List Char)) (replacement : Option (String × CapabilityValues.Value)) : Except String CapabilityValues.Value := do
 let v0 ← loadRows rows "electron mass" "kg"
 let v0 ← substitute v0 "mass" replacement
 let v1 ← loadRows rows "speed of light in vacuum" "m s^-1"
 let v1 ← substitute v1 "speed" replacement
 let values ← SFT.Physics.MassEnergyMeasured.inputs v0 v1
 return (← CapabilityExecution.execute SFT.Physics.MassEnergyMeasured.program values).output

private def runPlasmaMeasured (rows : List (List Char)) (replacement : Option (String × CapabilityValues.Value)) : Except String CapabilityValues.Value := do
 let v0 ← loadRows rows "elementary charge" "C"
 let v0 ← substitute v0 "charge" replacement
 let v1 ← loadRows rows "Avogadro constant" "mol^-1"
 let v1 ← substitute v1 "count" replacement
 let values ← SFT.Physics.PlasmaMeasured.inputs v0 v1
 return (← CapabilityExecution.execute SFT.Physics.PlasmaMeasured.program values).output

private def runEvolutionMeasured (rows : List (List Char)) (replacement : Option (String × CapabilityValues.Value)) : Except String CapabilityValues.Value := do
 let v0 ← loadRows rows "reduced Planck constant" "J s"
 let v0 ← substitute v0 "action" replacement
 let v1 ← loadRows rows "atomic unit of energy" "J"
 let v1 ← substitute v1 "energy" replacement
 let values ← SFT.Physics.EvolutionMeasured.inputs v0 v1
 return (← CapabilityExecution.execute SFT.Physics.EvolutionMeasured.program values).output

private def runSpacetimeLimitSpeedMeasured (rows : List (List Char)) (replacement : Option (String × CapabilityValues.Value)) : Except String CapabilityValues.Value := do
 let v0 ← loadRows rows "Planck length" "m"
 let v0 ← substitute v0 "length" replacement
 let v1 ← loadRows rows "Planck time" "s"
 let v1 ← substitute v1 "time" replacement
 let values ← SFT.Physics.SpacetimeLimitSpeedMeasured.inputs v0 v1
 return (← CapabilityExecution.execute SFT.Physics.SpacetimeLimitSpeedMeasured.program values).output

private def runBackfillMeasuredPotential (rows : List (List Char)) (replacement : Option (String × CapabilityValues.Value)) : Except String CapabilityValues.Value := do
 let v0 ← loadRows rows "atomic unit of energy" "J"
 let v0 ← substitute v0 "energy" replacement
 let v1 ← loadRows rows "elementary charge" "C"
 let v1 ← substitute v1 "charge" replacement
 let values ← SFT.Physics.BackfillMeasuredPotential.inputs v0 v1
 return (← CapabilityExecution.execute SFT.Physics.BackfillMeasuredPotential.program values).output

private def runBackfillMeasuredField (rows : List (List Char)) (replacement : Option (String × CapabilityValues.Value)) : Except String CapabilityValues.Value := do
 let v0 ← loadRows rows "atomic unit of electric potential" "V"
 let v0 ← substitute v0 "potential" replacement
 let v1 ← loadRows rows "atomic unit of length" "m"
 let v1 ← substitute v1 "length" replacement
 let values ← SFT.Physics.BackfillMeasuredField.inputs v0 v1
 return (← CapabilityExecution.execute SFT.Physics.BackfillMeasuredField.program values).output

private def runBackfillMeasuredForce (rows : List (List Char)) (replacement : Option (String × CapabilityValues.Value)) : Except String CapabilityValues.Value := do
 let v0 ← loadRows rows "atomic unit of energy" "J"
 let v0 ← substitute v0 "energy" replacement
 let v1 ← loadRows rows "atomic unit of length" "m"
 let v1 ← substitute v1 "length" replacement
 let values ← SFT.Physics.BackfillMeasuredForce.inputs v0 v1
 return (← CapabilityExecution.execute SFT.Physics.BackfillMeasuredForce.program values).output

private def runBackfillMeasuredMomentum (rows : List (List Char)) (replacement : Option (String × CapabilityValues.Value)) : Except String CapabilityValues.Value := do
 let v0 ← loadRows rows "atomic unit of mass" "kg"
 let v0 ← substitute v0 "mass" replacement
 let v1 ← loadRows rows "atomic unit of velocity" "m s^-1"
 let v1 ← substitute v1 "speed" replacement
 let values ← SFT.Physics.BackfillMeasuredMomentum.inputs v0 v1
 return (← CapabilityExecution.execute SFT.Physics.BackfillMeasuredMomentum.program values).output

private def runBackfillMolarPlanck (rows : List (List Char)) (replacement : Option (String × CapabilityValues.Value)) : Except String CapabilityValues.Value := do
 let v0 ← loadRows rows "Planck constant" "J Hz^-1"
 let v0 ← substitute v0 "planck" replacement
 let v1 ← loadRows rows "Avogadro constant" "mol^-1"
 let v1 ← substitute v1 "avogadro" replacement
 let values ← SFT.Physics.BackfillMolarPlanck.inputs v0 v1
 return (← CapabilityExecution.execute SFT.Physics.BackfillMolarPlanck.program values).output

private def runBackfillMolarThermal (rows : List (List Char)) (replacement : Option (String × CapabilityValues.Value)) : Except String CapabilityValues.Value := do
 let v0 ← loadRows rows "Boltzmann constant" "J K^-1"
 let v0 ← substitute v0 "boltzmann" replacement
 let v1 ← loadRows rows "Avogadro constant" "mol^-1"
 let v1 ← substitute v1 "avogadro" replacement
 let values ← SFT.Physics.BackfillMolarThermal.inputs v0 v1
 return (← CapabilityExecution.execute SFT.Physics.BackfillMolarThermal.program values).output

private def runBackfillMeasuredWaveEnergy (rows : List (List Char)) (replacement : Option (String × CapabilityValues.Value)) : Except String CapabilityValues.Value := do
 let v0 ← loadRows rows "Rydberg constant" "m^-1"
 let v0 ← substitute v0 "inverse_length" replacement
 let v1 ← loadRows rows "Planck constant" "J Hz^-1"
 let v1 ← substitute v1 "planck" replacement
 let v2 ← loadRows rows "speed of light in vacuum" "m s^-1"
 let v2 ← substitute v2 "speed" replacement
 let values ← SFT.Physics.BackfillMeasuredWaveEnergy.inputs v0 v1 v2
 return (← CapabilityExecution.execute SFT.Physics.BackfillMeasuredWaveEnergy.program values).output

private def runBackfillMeasuredFrequency (rows : List (List Char)) (replacement : Option (String × CapabilityValues.Value)) : Except String CapabilityValues.Value := do
 let v0 ← loadRows rows "Rydberg constant" "m^-1"
 let v0 ← substitute v0 "inverse_length" replacement
 let v1 ← loadRows rows "speed of light in vacuum" "m s^-1"
 let v1 ← substitute v1 "speed" replacement
 let values ← SFT.Physics.BackfillMeasuredFrequency.inputs v0 v1
 return (← CapabilityExecution.execute SFT.Physics.BackfillMeasuredFrequency.program values).output

private def controls (bytes : ByteArray) : Except String Value := do
 let rows := EvolutionMeasuredSource.lines (SFT.Host.Text.chars (String.ofList (SFT.Host.Text.decode bytes.size bytes.data.toList)))
 let p0 ← runDensityMeasured rows none
 let r0 ← probe p0 (← foldPair (← loadRows rows "molar mass constant" "kg mol^-1"))
 let p1 ← runMassEnergyMeasured rows none
 let r1 ← probe p1 (← foldPair (← loadRows rows "electron mass energy equivalent" "J"))
 let p2 ← runPlasmaMeasured rows none
 let r2 ← probe p2 (← foldPair (← loadRows rows "Faraday constant" "C mol^-1"))
 let p3 ← runEvolutionMeasured rows none
 let r3 ← probe p3 (← foldPair (← loadRows rows "atomic unit of time" "s"))
 let p4 ← runSpacetimeLimitSpeedMeasured rows none
 let r4 ← probe p4 (← foldPair (← loadRows rows "speed of light in vacuum" "m s^-1"))
 let p5 ← runBackfillMeasuredPotential rows none
 let r5 ← probe p5 (← foldPair (← loadRows rows "atomic unit of electric potential" "V"))
 let p6 ← runBackfillMeasuredField rows none
 let r6 ← probe p6 (← foldPair (← loadRows rows "atomic unit of electric field" "V m^-1"))
 let p7 ← runBackfillMeasuredForce rows none
 let r7 ← probe p7 (← foldPair (← loadRows rows "atomic unit of force" "N"))
 let p8 ← runBackfillMeasuredMomentum rows none
 let r8 ← probe p8 (← foldPair (← loadRows rows "atomic unit of momentum" "kg m s^-1"))
 let p9 ← runBackfillMolarPlanck rows none
 let r9 ← probe p9 (← foldPair (← loadRows rows "molar Planck constant" "J Hz^-1 mol^-1"))
 let p10 ← runBackfillMolarThermal rows none
 let r10 ← probe p10 (← foldPair (← loadRows rows "molar gas constant" "J mol^-1 K^-1"))
 let p11 ← runBackfillMeasuredWaveEnergy rows none
 let r11 ← probe p11 (← foldPair (← loadRows rows "Rydberg constant times hc in J" "J"))
 let p12 ← runBackfillMeasuredFrequency rows none
 let r12 ← probe p12 (← foldPair (← loadRows rows "Rydberg constant times c in Hz" "Hz"))
 let p13 ← runMassEnergyMeasured rows (some ("speed", (← runSpacetimeLimitSpeedMeasured rows none)))
 let r13 ← probe p13 (← foldPair (← loadRows rows "electron mass energy equivalent" "J"))
 let p14 ← runBackfillMeasuredField rows (some ("potential", (← runBackfillMeasuredPotential rows none)))
 let r14 ← probe p14 (← foldPair (← loadRows rows "atomic unit of electric field" "V m^-1"))
 let p15 ← runBackfillMeasuredWaveEnergy rows (some ("speed", (← runSpacetimeLimitSpeedMeasured rows none)))
 let r15 ← probe p15 (← foldPair (← loadRows rows "Rydberg constant times hc in J" "J"))
 let p16 ← runBackfillMeasuredFrequency rows (some ("speed", (← runSpacetimeLimitSpeedMeasured rows none)))
 let r16 ← probe p16 (← foldPair (← loadRows rows "Rydberg constant times c in Hz" "Hz"))
 return .array [r0,r1,r2,r3,r4,r5,r6,r7,r8,r9,r10,r11,r12,r13,r14,r15,r16]

set_option maxRecDepth 8000
def main (args : List String) : IO Unit := do
 let [path] := args | throw (IO.userError "expected CODATA file")
 let bytes ← IO.FS.readBinFile path
 let .ok snap := HostilePackage.snapshotFromFiles "review" (some []) (some []) | throw (IO.userError "snapshot")
 reportValue (controls bytes)
 reportValue ((SFT.Physics.DensityMeasured.validate bytes "sha256:04ca869c52dc5303a5ee090b315b4fb0a44e2599e5abf5be6b9584c018790c84" "Darwin" "CPython" snap snap).map (fun v => v.value))
 match SFT.Physics.DensityMeasured.validate (bytes.push 0) "sha256:04ca869c52dc5303a5ee090b315b4fb0a44e2599e5abf5be6b9584c018790c84" "Darwin" "CPython" snap snap with
 | .ok _ => throw (IO.userError "changed source accepted")
 | .error _ => pure ()
 match SFT.Physics.DensityMeasured.validate bytes "sha256:04ca869c52dc5303a5ee090b315b4fb0a44e2599e5abf5be6b9584c018790c84" "Darwin" "CPython" snap { snap with rootIdentity := "changed" } with
 | .ok _ => throw (IO.userError "changed protected tree accepted")
 | .error _ => pure ()
 reportValue ((SFT.Physics.DensityMeasured.validate bytes "sha256:e1135eb1e37026a68a66535735e48c35acf1719d85114cf9d6bbb7a97bc8e05a" "Darwin" "CPython" snap snap).map (fun v => v.value))
 reportValue ((SFT.Physics.MassEnergyMeasured.validate bytes "sha256:f1dcc64ee584cc011237e0a5238afcdb7d5581b36b3f37cc5360b07f38daaeca" "Darwin" "CPython" snap snap).map (fun v => v.value))
 match SFT.Physics.MassEnergyMeasured.validate (bytes.push 0) "sha256:f1dcc64ee584cc011237e0a5238afcdb7d5581b36b3f37cc5360b07f38daaeca" "Darwin" "CPython" snap snap with
 | .ok _ => throw (IO.userError "changed source accepted")
 | .error _ => pure ()
 match SFT.Physics.MassEnergyMeasured.validate bytes "sha256:f1dcc64ee584cc011237e0a5238afcdb7d5581b36b3f37cc5360b07f38daaeca" "Darwin" "CPython" snap { snap with rootIdentity := "changed" } with
 | .ok _ => throw (IO.userError "changed protected tree accepted")
 | .error _ => pure ()
 reportValue ((SFT.Physics.MassEnergyMeasured.validate bytes "sha256:1733943f9be3a60770b42d10ac1a6754391930e965571ee8714c5855bd0f36f7" "Darwin" "CPython" snap snap).map (fun v => v.value))
 reportValue ((SFT.Physics.PlasmaMeasured.validate bytes "sha256:0b7b164840d922e51eb41ccc2cfc303980fcd520bc605d0d716cbef879f8166b" "Darwin" "CPython" snap snap).map (fun v => v.value))
 match SFT.Physics.PlasmaMeasured.validate (bytes.push 0) "sha256:0b7b164840d922e51eb41ccc2cfc303980fcd520bc605d0d716cbef879f8166b" "Darwin" "CPython" snap snap with
 | .ok _ => throw (IO.userError "changed source accepted")
 | .error _ => pure ()
 match SFT.Physics.PlasmaMeasured.validate bytes "sha256:0b7b164840d922e51eb41ccc2cfc303980fcd520bc605d0d716cbef879f8166b" "Darwin" "CPython" snap { snap with rootIdentity := "changed" } with
 | .ok _ => throw (IO.userError "changed protected tree accepted")
 | .error _ => pure ()
 reportValue ((SFT.Physics.PlasmaMeasured.validate bytes "sha256:f56ca3205b7b83fb31200095de50ab61ff71ecb6657809dc4585d22fe5f02035" "Darwin" "CPython" snap snap).map (fun v => v.value))
 reportValue ((SFT.Physics.EvolutionMeasured.validate bytes "sha256:73d98d6a2c61130e167ae21e7c0dc1228a43f3734d500dc67b73b587ee99e228" "Darwin" "CPython" snap snap).map (fun v => v.value))
 match SFT.Physics.EvolutionMeasured.validate (bytes.push 0) "sha256:73d98d6a2c61130e167ae21e7c0dc1228a43f3734d500dc67b73b587ee99e228" "Darwin" "CPython" snap snap with
 | .ok _ => throw (IO.userError "changed source accepted")
 | .error _ => pure ()
 match SFT.Physics.EvolutionMeasured.validate bytes "sha256:73d98d6a2c61130e167ae21e7c0dc1228a43f3734d500dc67b73b587ee99e228" "Darwin" "CPython" snap { snap with rootIdentity := "changed" } with
 | .ok _ => throw (IO.userError "changed protected tree accepted")
 | .error _ => pure ()
 reportValue ((SFT.Physics.EvolutionMeasured.validate bytes "sha256:7d065f14c266bfa21f46b3ab31764f173f93db3f9fd75e80034b1f4dc68c07d1" "Darwin" "CPython" snap snap).map (fun v => v.value))
 reportValue ((SFT.Physics.SpacetimeLimitSpeedMeasured.validate bytes "sha256:8a38374d90b1ea52f160ef519a60f4312e2c73e7516cb051a542021a2645e4e8" "Darwin" "CPython" snap snap).map (fun v => v.value))
 match SFT.Physics.SpacetimeLimitSpeedMeasured.validate (bytes.push 0) "sha256:8a38374d90b1ea52f160ef519a60f4312e2c73e7516cb051a542021a2645e4e8" "Darwin" "CPython" snap snap with
 | .ok _ => throw (IO.userError "changed source accepted")
 | .error _ => pure ()
 match SFT.Physics.SpacetimeLimitSpeedMeasured.validate bytes "sha256:8a38374d90b1ea52f160ef519a60f4312e2c73e7516cb051a542021a2645e4e8" "Darwin" "CPython" snap { snap with rootIdentity := "changed" } with
 | .ok _ => throw (IO.userError "changed protected tree accepted")
 | .error _ => pure ()
 reportValue ((SFT.Physics.SpacetimeLimitSpeedMeasured.validate bytes "sha256:da5a613550dae702d0357821532b6fd246f3855a1c34af1ac8318bf02aaf9749" "Darwin" "CPython" snap snap).map (fun v => v.value))
 reportValue ((SFT.Physics.BackfillMeasuredPotential.validate bytes "sha256:90794ad2d32fc15db13bf3e1b9212babd6cabaab3e2629a2af951a18f9e72610" "Darwin" "CPython" snap snap).map (fun v => v.value))
 match SFT.Physics.BackfillMeasuredPotential.validate (bytes.push 0) "sha256:90794ad2d32fc15db13bf3e1b9212babd6cabaab3e2629a2af951a18f9e72610" "Darwin" "CPython" snap snap with
 | .ok _ => throw (IO.userError "changed source accepted")
 | .error _ => pure ()
 match SFT.Physics.BackfillMeasuredPotential.validate bytes "sha256:90794ad2d32fc15db13bf3e1b9212babd6cabaab3e2629a2af951a18f9e72610" "Darwin" "CPython" snap { snap with rootIdentity := "changed" } with
 | .ok _ => throw (IO.userError "changed protected tree accepted")
 | .error _ => pure ()
 reportValue ((SFT.Physics.BackfillMeasuredPotential.validate bytes "sha256:17555e58355774f3b823ed825bb0c93afb30e957bc7a07febb7fe07db6411cfd" "Darwin" "CPython" snap snap).map (fun v => v.value))
 reportValue ((SFT.Physics.BackfillMeasuredField.validate bytes "sha256:68ad39b63f242c2bcab3cbbe275198cbbc364a97569665ad8ccc14b164fe4a02" "Darwin" "CPython" snap snap).map (fun v => v.value))
 match SFT.Physics.BackfillMeasuredField.validate (bytes.push 0) "sha256:68ad39b63f242c2bcab3cbbe275198cbbc364a97569665ad8ccc14b164fe4a02" "Darwin" "CPython" snap snap with
 | .ok _ => throw (IO.userError "changed source accepted")
 | .error _ => pure ()
 match SFT.Physics.BackfillMeasuredField.validate bytes "sha256:68ad39b63f242c2bcab3cbbe275198cbbc364a97569665ad8ccc14b164fe4a02" "Darwin" "CPython" snap { snap with rootIdentity := "changed" } with
 | .ok _ => throw (IO.userError "changed protected tree accepted")
 | .error _ => pure ()
 reportValue ((SFT.Physics.BackfillMeasuredField.validate bytes "sha256:094e7a2918c70d99991e8794fb25bab2f99a0944591d7486c99e609b806a47a3" "Darwin" "CPython" snap snap).map (fun v => v.value))
 reportValue ((SFT.Physics.BackfillMeasuredForce.validate bytes "sha256:531b071bf736461b1a957cc542ca52ccdbb1931bee56372e43f83a97175e4b85" "Darwin" "CPython" snap snap).map (fun v => v.value))
 match SFT.Physics.BackfillMeasuredForce.validate (bytes.push 0) "sha256:531b071bf736461b1a957cc542ca52ccdbb1931bee56372e43f83a97175e4b85" "Darwin" "CPython" snap snap with
 | .ok _ => throw (IO.userError "changed source accepted")
 | .error _ => pure ()
 match SFT.Physics.BackfillMeasuredForce.validate bytes "sha256:531b071bf736461b1a957cc542ca52ccdbb1931bee56372e43f83a97175e4b85" "Darwin" "CPython" snap { snap with rootIdentity := "changed" } with
 | .ok _ => throw (IO.userError "changed protected tree accepted")
 | .error _ => pure ()
 reportValue ((SFT.Physics.BackfillMeasuredForce.validate bytes "sha256:b8e2d190e4b58c1f7ac66ca1ad951d6b5c87ce351b8c95669409e7fbc1415f3f" "Darwin" "CPython" snap snap).map (fun v => v.value))
 reportValue ((SFT.Physics.BackfillMeasuredMomentum.validate bytes "sha256:48db928fa462f39db0d3897bad3bca0b2ca40b7cd526065fad1afb314ce1b128" "Darwin" "CPython" snap snap).map (fun v => v.value))
 match SFT.Physics.BackfillMeasuredMomentum.validate (bytes.push 0) "sha256:48db928fa462f39db0d3897bad3bca0b2ca40b7cd526065fad1afb314ce1b128" "Darwin" "CPython" snap snap with
 | .ok _ => throw (IO.userError "changed source accepted")
 | .error _ => pure ()
 match SFT.Physics.BackfillMeasuredMomentum.validate bytes "sha256:48db928fa462f39db0d3897bad3bca0b2ca40b7cd526065fad1afb314ce1b128" "Darwin" "CPython" snap { snap with rootIdentity := "changed" } with
 | .ok _ => throw (IO.userError "changed protected tree accepted")
 | .error _ => pure ()
 reportValue ((SFT.Physics.BackfillMeasuredMomentum.validate bytes "sha256:4528dc68c3a1c39c28339e02e15ce0ba10fe8886bb26725ecec2d3905e8b8d73" "Darwin" "CPython" snap snap).map (fun v => v.value))
 reportValue ((SFT.Physics.BackfillMolarPlanck.validate bytes "sha256:2dfda8fbde6076b09842497abdc5a00d44c02e05164440bd1f0d379f969a5731" "Darwin" "CPython" snap snap).map (fun v => v.value))
 match SFT.Physics.BackfillMolarPlanck.validate (bytes.push 0) "sha256:2dfda8fbde6076b09842497abdc5a00d44c02e05164440bd1f0d379f969a5731" "Darwin" "CPython" snap snap with
 | .ok _ => throw (IO.userError "changed source accepted")
 | .error _ => pure ()
 match SFT.Physics.BackfillMolarPlanck.validate bytes "sha256:2dfda8fbde6076b09842497abdc5a00d44c02e05164440bd1f0d379f969a5731" "Darwin" "CPython" snap { snap with rootIdentity := "changed" } with
 | .ok _ => throw (IO.userError "changed protected tree accepted")
 | .error _ => pure ()
 reportValue ((SFT.Physics.BackfillMolarPlanck.validate bytes "sha256:d71dc20cb4b55ac86cf64e36703439a6a4ec9fb52d2c7aa9ec70456e01c45c5e" "Darwin" "CPython" snap snap).map (fun v => v.value))
 reportValue ((SFT.Physics.BackfillMolarThermal.validate bytes "sha256:cda72729383c0dd8395a446dda7fafbf2343e3452ca591e2d56187f117d0e610" "Darwin" "CPython" snap snap).map (fun v => v.value))
 match SFT.Physics.BackfillMolarThermal.validate (bytes.push 0) "sha256:cda72729383c0dd8395a446dda7fafbf2343e3452ca591e2d56187f117d0e610" "Darwin" "CPython" snap snap with
 | .ok _ => throw (IO.userError "changed source accepted")
 | .error _ => pure ()
 match SFT.Physics.BackfillMolarThermal.validate bytes "sha256:cda72729383c0dd8395a446dda7fafbf2343e3452ca591e2d56187f117d0e610" "Darwin" "CPython" snap { snap with rootIdentity := "changed" } with
 | .ok _ => throw (IO.userError "changed protected tree accepted")
 | .error _ => pure ()
 reportValue ((SFT.Physics.BackfillMolarThermal.validate bytes "sha256:899b2a73feda34234c02b7a77c50c68c9eedae010ca7fcb82888996e82220763" "Darwin" "CPython" snap snap).map (fun v => v.value))
 reportValue ((SFT.Physics.BackfillMeasuredWaveEnergy.validate bytes "sha256:52ef549cae6c9a11b223baff93ae4578bcdf3aa5d1d37132cb5d26c2b7cca9f2" "Darwin" "CPython" snap snap).map (fun v => v.value))
 match SFT.Physics.BackfillMeasuredWaveEnergy.validate (bytes.push 0) "sha256:52ef549cae6c9a11b223baff93ae4578bcdf3aa5d1d37132cb5d26c2b7cca9f2" "Darwin" "CPython" snap snap with
 | .ok _ => throw (IO.userError "changed source accepted")
 | .error _ => pure ()
 match SFT.Physics.BackfillMeasuredWaveEnergy.validate bytes "sha256:52ef549cae6c9a11b223baff93ae4578bcdf3aa5d1d37132cb5d26c2b7cca9f2" "Darwin" "CPython" snap { snap with rootIdentity := "changed" } with
 | .ok _ => throw (IO.userError "changed protected tree accepted")
 | .error _ => pure ()
 reportValue ((SFT.Physics.BackfillMeasuredWaveEnergy.validate bytes "sha256:cfe6ed20142513582b1e17682b8e1542813c1197307c237822a0ae7ed90afd34" "Darwin" "CPython" snap snap).map (fun v => v.value))
 reportValue ((SFT.Physics.BackfillMeasuredFrequency.validate bytes "sha256:3af1893b417c04c95f0233f2ed9a2047c13492d12b5761f7cf2eb35560d714c8" "Darwin" "CPython" snap snap).map (fun v => v.value))
 match SFT.Physics.BackfillMeasuredFrequency.validate (bytes.push 0) "sha256:3af1893b417c04c95f0233f2ed9a2047c13492d12b5761f7cf2eb35560d714c8" "Darwin" "CPython" snap snap with
 | .ok _ => throw (IO.userError "changed source accepted")
 | .error _ => pure ()
 match SFT.Physics.BackfillMeasuredFrequency.validate bytes "sha256:3af1893b417c04c95f0233f2ed9a2047c13492d12b5761f7cf2eb35560d714c8" "Darwin" "CPython" snap { snap with rootIdentity := "changed" } with
 | .ok _ => throw (IO.userError "changed protected tree accepted")
 | .error _ => pure ()
 reportValue ((SFT.Physics.BackfillMeasuredFrequency.validate bytes "sha256:d144b754107dfae0ab4442d6e08f5fe373a915398572a6fcdb7033a4e0189a00" "Darwin" "CPython" snap snap).map (fun v => v.value))
