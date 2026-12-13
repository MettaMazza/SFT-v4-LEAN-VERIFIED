import SFT.Physics.LeptonSource
namespace SFT.Physics.LeptonComparison
open LeptonIntervals LeptonIsolation LeptonRatios LeptonRefinement LeptonSource
set_option maxRecDepth 20000

set_option genInjectivity false in
structure Row where
 predicted : Rat × Rat
 source : Rat × Rat
 central : Rat
 overlaps : Bool

theorem Row.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : Row.mk x0 x1 x2 x3 = Row.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Row.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : Row.mk x0 x1 x2 x3 = Row.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact Row.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl


set_option genInjectivity false in
structure Record where
 muonElectron : Row
 muonTau : Row
 allRowsPassed : Bool

theorem Record.mk.inj {x0 x1 x2 y0 y1 y2} (h : Record.mk x0 x1 x2 = Record.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Record.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Record.mk x0 x1 x2 = Record.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Record.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


def row (prediction : Rat × Rat) (source : Rat × Rat × Rat) : Row :=
 ⟨prediction,(source.1,source.2.2),source.2.1,overlap prediction (source.1,source.2.2)⟩

def comparisonRowsWithin (rows : List (List Char)) (electronFuel tauFuel : Nat) : Except String (Option Record) := do
 let electronSource ← sourceIntervalRows rows "muon-electron mass ratio"
 let tauSource ← sourceIntervalRows rows "muon-tau mass ratio"
 let electron ← terminalPrediction 0 (electronSource.1,electronSource.2.2) electronFuel
 let tau ← terminalPrediction 2 (tauSource.1,tauSource.2.2) tauFuel
 match electron with
 | none => .ok none
 | some e => match tau with
   | none => .ok none
   | some t =>
     let er := row e electronSource
     let tr := row t tauSource
     .ok (some ⟨er,tr,er.overlaps && tr.overlaps⟩)

def comparisonWithin (text : String) (electronFuel tauFuel : Nat) : Except String (Option Record) :=
 comparisonRowsWithin (lines (SFT.Host.Text.chars text)) electronFuel tauFuel

def terminalRecord : Record :=
 let electron := row muonElectronPrediction (muonElectronSource.1,muonElectronCentral,muonElectronSource.2)
 let tau := row muonTauPrediction (muonTauSource.1,muonTauCentral,muonTauSource.2)
 ⟨electron,tau,electron.overlaps && tau.overlaps⟩

theorem nativeComparison : comparisonRowsWithin snapshotRows 27 15 = .ok (some terminalRecord) := by
 unfold comparisonRowsWithin
 rw [muonElectronParsed,muonTauParsed]
 dsimp only [Bind.bind, Except.bind]
 rw [muonElectronExact]
 dsimp only [Bind.bind, Except.bind]
 rw [muonTauExact]
 rfl

theorem bothRowsPassed : terminalRecord.allRowsPassed = true := bothRowsOverlap

end SFT.Physics.LeptonComparison
