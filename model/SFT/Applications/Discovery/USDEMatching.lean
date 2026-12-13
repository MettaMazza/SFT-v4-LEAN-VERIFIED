import SFT.Host.Binary64Arithmetic
import SFT.Applications.Discovery.USDEEigenvalues
open SFT.Host.Binary64 (Scalar)
set_option backward.match.sparseCases false
namespace SFT.Applications.Discovery.USDEMatching
open SFT.Applications.Discovery
open SFT.Applications.Discovery.Display
open SFT.Host.Text

set_option genInjectivity false in
structure Target where
 value : Scalar
 description : String

theorem Target.mk.inj {x0 x1 y0 y1} (h : Target.mk x0 x1 = Target.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem Target.mk.inj_iff {x0 x1 y0 y1} : Target.mk x0 x1 = Target.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact Target.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl

set_option genInjectivity false in
structure Database where
 targets : List Target := []
 sigmas : List (Scalar × Scalar) := []

theorem Database.mk.inj {x0 x1 y0 y1} (h : Database.mk x0 x1 = Database.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem Database.mk.inj_iff {x0 x1 y0 y1} : Database.mk x0 x1 = Database.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact Database.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl


def setTarget (db : Database) (value : Scalar) (description : String) : Database :=
 if db.targets.any (fun t => SFT.Host.Binary64.equalBits t.value.bits value.bits) then
  {db with targets := db.targets.map (fun t => if SFT.Host.Binary64.equalBits t.value.bits value.bits then {value,description} else t)}
 else {db with targets := db.targets++[{value,description}]}
def setSigma (db : Database) (value sigma : Scalar) : Database :=
 if db.sigmas.any (fun t => SFT.Host.Binary64.equalBits t.1.bits value.bits) then
  {db with sigmas := db.sigmas.map (fun t => if SFT.Host.Binary64.equalBits t.1.bits value.bits then (value,sigma) else t)}
 else {db with sigmas := db.sigmas++[(value,sigma)]}
def addMeasured (db : Database) (value : Scalar) (description : String) (sigma : Scalar) : Database := setSigma (setTarget db value description) value sigma

def fundamentalDatabase : Database :=
 let million := Scalar.ofInt (wholePower 5 6*wholePower 2 6)
 let alphaDen := Scalar.ofInt (137*(wholePower 5 6*wholePower 2 6)+35999)
 let rows : List (Scalar × String × Scalar) := [
  (alphaDen/million,"Inverse Fine-Structure Constant (1/alpha)",1.6e-10),
  (million/alphaDen,"Fine-Structure Constant (alpha)",1.6e-10),
  (Scalar.ofNat 23113/Scalar.ofInt (wholePower 5 5*wholePower 2 5),"Weak Mixing Angle (sin^2 theta_W)",1.7e-4),
  (27.0/5.0,"Dark-to-Baryon Mass Ratio (Omega_c/Omega_b)",1.3e-2),
  (Scalar.ofNat 11659/Scalar.ofInt (wholePower 5 7*wholePower 2 7),"Muon g-2 Anomaly",1.9e-7),
  (21.0/25.0,"Proton Charge Radius (fm)",4.8e-4),
  (33,"Neutrino Mass Splitting Ratio (Delta m_atm^2 / Delta m_sol^2)",3.0e-2)]
 rows.foldl (fun db (value,description,sigma) => addMeasured db value description sigma) {}

set_option genInjectivity false in
structure Particle where
 name : String
 mass : Option Scalar
 upper : Option Scalar
 lower : Option Scalar

theorem Particle.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : Particle.mk x0 x1 x2 x3 = Particle.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Particle.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : Particle.mk x0 x1 x2 x3 = Particle.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact Particle.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl

set_option genInjectivity false in
structure Mass where
 name : String
 value : Scalar
 error : Option Scalar

theorem Mass.mk.inj {x0 x1 x2 y0 y1 y2} (h : Mass.mk x0 x1 x2 = Mass.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Mass.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Mass.mk x0 x1 x2 = Mass.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Mass.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


def targetNames : List String := ["e-","mu-","tau-","u","d","s","c","b","t","W+","Z0","H0","p","n","Lambda","Sigma+","Xi0","Omega-","pi+","pi0","K+","K0","eta","rho(770)+","omega(782)","phi(1020)","J/psi(1S)","Upsilon(1S)","D+","D0","D(s)+","B+","B0","B(s)0"]
def harvestMasses (particles : List Particle) : List Mass :=
 particles.foldl (fun masses p =>
  if !(targetNames.any (fun name => SFT.Host.Text.equal name p.name)) then masses else
  match p.mass with
  | none => masses
  | some value =>
   let mass := {name := p.name,value,error := p.upper.orElse (fun _ => p.lower) : Mass}
   if masses.any (fun m => SFT.Host.Text.equal m.name p.name) then masses.map (fun m => if SFT.Host.Text.equal m.name p.name then mass else m)
   else masses++[mass]) []

def harvestPhysicalDatabase (particles : List Particle := []) : Database :=
 let masses := harvestMasses particles
 masses.zipIdx.foldl (fun db (a,i) =>
  (masses.drop (i+1)).foldl (fun db b =>
   if a.value > (0.0 : Scalar) && b.value > (0.0 : Scalar) then
    let value := if a.value >= b.value then a.value/b.value else b.value/a.value
    let description := if a.value >= b.value then join ["Mass Ratio ",a.name,"/",b.name] else join ["Mass Ratio ",b.name,"/",a.name]
    let db := setTarget db value description
    match a.error with
    | none => db
    | some ea => match b.error with
      | none => db
      | some eb => setSigma db value (Scalar.discoveryPow (Scalar.discoveryPow (ea/a.value) 2 + Scalar.discoveryPow (eb/b.value) 2) (1.0/2.0))
   else db) db) fundamentalDatabase

set_option genInjectivity false in
structure Alignment where
 name : String
 sector : Int
 family : String
 calculated : Scalar
 measured : Scalar
 deviationPct : Scalar
 significance : Scalar
 sigmaDeviation : Option Scalar
 withinExperimentalError : Option Bool

theorem Alignment.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 y0 y1 y2 y3 y4 y5 y6 y7 y8} (h : Alignment.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 = Alignment.mk y0 y1 y2 y3 y4 y5 y6 y7 y8) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Alignment.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 y0 y1 y2 y3 y4 y5 y6 y7 y8} : Alignment.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 = Alignment.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 := by
  constructor
  · exact Alignment.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    cases h7
    cases h8
    rfl

set_option genInjectivity false in
structure MatchResult where
 alignments : List Alignment
 comparisons : Nat

theorem MatchResult.mk.inj {x0 x1 y0 y1} (h : MatchResult.mk x0 x1 = MatchResult.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem MatchResult.mk.inj_iff {x0 x1 y0 y1} : MatchResult.mk x0 x1 = MatchResult.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact MatchResult.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl


def crossReferenceOpenEnded (db : Database) (toleranceSigmas : Scalar) (sector : Int) (eigenvalues : List Scalar) (family : String) : Except String MatchResult :=
 if eigenvalues.isEmpty then .ok ⟨[],0⟩ else
 match eigenvalues with
 | [] => .ok ⟨[],0⟩
 | a::rest => match rest with
  | [] => .error "list index out of range"
  | b::rest => match rest with
   | [] => .error "list index out of range"
   | c::_ =>
    if a == 0.0 || b == 0.0 || db.targets.any (fun t => t.value == 0.0) then .error "float division by zero" else
    let result := ([(b/a,"r1"),(c/b,"r2"),(c/a,"r3")]).foldl (fun result (calculatedValue,ratioName) =>
     db.targets.foldl (fun result target =>
      let dev := Scalar.abs (calculatedValue-target.value)/target.value
      let alignments := if dev < 2.0/100.0 then
       let significance := -Scalar.log10 (if dev > 1.0/100000.0 then dev else 1.0/100000.0)
       let relativeSigma := (db.sigmas.find? (fun t => t.1 == target.value)).map Prod.snd
       let sigmaDeviation := relativeSigma.bind (fun sigma => if sigma > 1e-15 then some (dev/sigma) else none)
       let withinExperimentalError := sigmaDeviation.map (fun sigma => decide (sigma <= toleranceSigmas))
       result.alignments++[{name := join [target.description," (",ratioName," alignment)"],sector,family,calculated := calculatedValue,measured := target.value,deviationPct := dev*100.0,significance,sigmaDeviation,withinExperimentalError}]
      else result.alignments
      {alignments,comparisons := result.comparisons+1}) result) (⟨[],0⟩ : MatchResult)
    .ok result
end SFT.Applications.Discovery.USDEMatching
