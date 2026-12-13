import SFT.Chemistry.SolvationDissolution
namespace SFT.Chemistry.ActivationBarrier
open SFT.Host SFT.Physics SFT.Physics.CapabilityValues SFT.Chemistry.DihedralTorsion
abbrev LabelInput := MolecularFormationEnergy.LabelInput
abbrev CountInput := SolvationDissolution.CountInput
abbrev InscriptionInput := SolvationDissolution.InscriptionInput
set_option maxRecDepth 30000
set_option maxHeartbeats 100000000
-- activation_barrier_law_v1.py at 76f1b34e9e9682989adcbb088797b4ae4ce4fcf1.
set_option genInjectivity false in
structure BarrierPathState where
 stateIdentity : HeldLabel
 relativeSupport : Height

theorem BarrierPathState.mk.inj {x0 x1 y0 y1} (h : BarrierPathState.mk x0 x1 = BarrierPathState.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem BarrierPathState.mk.inj_iff {x0 x1 y0 y1} : BarrierPathState.mk x0 x1 = BarrierPathState.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact BarrierPathState.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl

def makeState (identity : LabelInput) (support : Height) : Except String BarrierPathState := do
 let identity ← match identity with
  | .held l=>if Text.equal l.family "generated-path-state" then pure l else throw "barrier state requires one generated path-state identity"
  | .other=>throw "barrier state requires one generated path-state identity"
 if !validHeight support then throw "barrier state requires exact positive support or structural EmptyOne"
 pure ⟨identity,support⟩
set_option genInjectivity false in
inductive StateInput where
 | state (value : BarrierPathState)
 | other

theorem _root_.SFT.Chemistry.ActivationBarrier.StateInput.state.inj : ∀ {value value_1 : SFT.Chemistry.ActivationBarrier.BarrierPathState},
  SFT.Chemistry.ActivationBarrier.StateInput.state value = SFT.Chemistry.ActivationBarrier.StateInput.state value_1 →
    value = value_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.ActivationBarrier.StateInput.state.inj_iff : ∀ (value value_1 : SFT.Chemistry.ActivationBarrier.BarrierPathState),
  SFT.Chemistry.ActivationBarrier.StateInput.state value = SFT.Chemistry.ActivationBarrier.StateInput.state value_1 ↔
    value = value_1 := by
  intros
  constructor
  · exact SFT.Chemistry.ActivationBarrier.StateInput.state.inj
  · rintro rfl
    rfl
set_option genInjectivity false in
inductive Provenance where
 | held (value : HeldLabel)
 | emptyOne (identity : String := "empty-One")
 | other

theorem _root_.SFT.Chemistry.ActivationBarrier.Provenance.held.inj : ∀ {value value_1 : SFT.Physics.CapabilityValues.HeldLabel},
  SFT.Chemistry.ActivationBarrier.Provenance.held value = SFT.Chemistry.ActivationBarrier.Provenance.held value_1 →
    value = value_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.ActivationBarrier.Provenance.held.inj_iff : ∀ (value value_1 : SFT.Physics.CapabilityValues.HeldLabel),
  SFT.Chemistry.ActivationBarrier.Provenance.held value = SFT.Chemistry.ActivationBarrier.Provenance.held value_1 ↔
    value = value_1 := by
  intros
  constructor
  · exact SFT.Chemistry.ActivationBarrier.Provenance.held.inj
  · rintro rfl
    rfl

theorem _root_.SFT.Chemistry.ActivationBarrier.Provenance.emptyOne.inj : ∀ {identity identity_1 : String},
  SFT.Chemistry.ActivationBarrier.Provenance.emptyOne identity =
      SFT.Chemistry.ActivationBarrier.Provenance.emptyOne identity_1 →
    identity = identity_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.ActivationBarrier.Provenance.emptyOne.inj_iff : ∀ (identity identity_1 : String),
  SFT.Chemistry.ActivationBarrier.Provenance.emptyOne identity =
      SFT.Chemistry.ActivationBarrier.Provenance.emptyOne identity_1 ↔
    identity = identity_1 := by
  intros
  constructor
  · exact SFT.Chemistry.ActivationBarrier.Provenance.emptyOne.inj
  · rintro rfl
    rfl
set_option genInjectivity false in
structure BarrierPathRecord where
 speciesIdentity : HeldLabel
 pathIdentity : HeldLabel
 orderedStates : List BarrierPathState
 sourceTargetRow : PositiveCount
 sourceReference : Provenance
 uncertaintySupport : Provenance
 methodSupport : Provenance

theorem BarrierPathRecord.mk.inj {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} (h : BarrierPathRecord.mk x0 x1 x2 x3 x4 x5 x6 = BarrierPathRecord.mk y0 y1 y2 y3 y4 y5 y6) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem BarrierPathRecord.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} : BarrierPathRecord.mk x0 x1 x2 x3 x4 x5 x6 = BarrierPathRecord.mk y0 y1 y2 y3 y4 y5 y6 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  constructor
  · exact BarrierPathRecord.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    rfl

def makePath (species path : LabelInput) (states : List StateInput) (source : CountInput)
 (reference uncertainty method : Provenance) : Except String BarrierPathRecord := do
 let species ← match species with
  | .held l=>if Text.equal l.family "registered-species" then pure l else throw "barrier path requires a registered species identity"
  | .other=>throw "barrier path requires a registered species identity"
 let path ← match path with
  | .held l=>if Text.equal l.family "generated-reaction-path" then pure l else throw "barrier path requires a generated path identity"
  | .other=>throw "barrier path requires a generated path identity"
 if states.isEmpty then throw "barrier path requires a complete ordered state word"
 let states ← states.mapM fun row=>match row with
  | .state s=>pure s
  | .other=>throw "barrier path requires a complete ordered state word"
 let identities := states.map BarrierPathState.stateIdentity
 if (identities.foldl (fun found x=>if found.any (equalLabel x) then found else found++[x]) []).length != states.length then
  throw "barrier path contains duplicate state identities"
 if !(states.any (fun row=>match row.relativeSupport with | .ratio _=>true | .emptyOne | .otherEmptyOne _ | .invalid=>false)) then
  throw "barrier path requires a positive crossing support"
 let source ← match source with
  | .count n=>pure n
  | .other=>throw "barrier path requires a positive source-target identity"
 if (match reference with | .other=>true | .held _ | .emptyOne _=>false) then throw "barrier path requires retained source-reference provenance"
 if (match uncertainty with | .other=>true | .held _ | .emptyOne _=>false) || (match method with | .other=>true | .held _ | .emptyOne _=>false) then
  throw "barrier path requires retained uncertainty and method provenance"
 pure ⟨species,path,states,source,reference,uncertainty,method⟩
set_option genInjectivity false in
inductive PathInput where
 | path (value : BarrierPathRecord)
 | other

theorem _root_.SFT.Chemistry.ActivationBarrier.PathInput.path.inj : ∀ {value value_1 : SFT.Chemistry.ActivationBarrier.BarrierPathRecord},
  SFT.Chemistry.ActivationBarrier.PathInput.path value = SFT.Chemistry.ActivationBarrier.PathInput.path value_1 →
    value = value_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.ActivationBarrier.PathInput.path.inj_iff : ∀ (value value_1 : SFT.Chemistry.ActivationBarrier.BarrierPathRecord),
  SFT.Chemistry.ActivationBarrier.PathInput.path value = SFT.Chemistry.ActivationBarrier.PathInput.path value_1 ↔
    value = value_1 := by
  intros
  constructor
  · exact SFT.Chemistry.ActivationBarrier.PathInput.path.inj
  · rintro rfl
    rfl
set_option genInjectivity false in
structure ExactActivationBarrier where
 pathIdentity : HeldLabel
 boundaryState : BarrierPathState
 barrierSupport : Ratio
 orientation : HeldLabel

theorem ExactActivationBarrier.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : ExactActivationBarrier.mk x0 x1 x2 x3 = ExactActivationBarrier.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem ExactActivationBarrier.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : ExactActivationBarrier.mk x0 x1 x2 x3 = ExactActivationBarrier.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact ExactActivationBarrier.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl

-- Strict comparison preserves the first state at a tied maximum, as Python max does.
def selectBoundary (current next : BarrierPathState × Ratio) : BarrierPathState × Ratio :=
 if current.2.numerator.value * next.2.denominator.value < next.2.numerator.value * current.2.denominator.value then next else current
def forcedActivationBarrier (input : PathInput) : Except String ExactActivationBarrier := do
 let path ← match input with
  | .path p=>pure p
  | .other=>throw "activation barrier requires a complete generated path"
 let positive := path.orderedStates.filterMap fun s=>match s.relativeSupport with | .ratio r=>some (s,r) | .emptyOne | .otherEmptyOne _ | .invalid=>none
 match positive with
 | []=>throw "activation barrier requires positive crossing support"
 | first::rest=>
  let boundary := rest.foldl selectBoundary first
  pure ⟨path.pathIdentity,boundary.1,boundary.2,⟨"barrier-orientation","least-state-to-highest-path-boundary",rfl,rfl⟩⟩
abbrev OrderedRow := HeldLabel × HeldLabel × Ratio × HeldLabel × PositiveCount
set_option genInjectivity false in
structure ExactBarrierCollection where
 carrier : HeldLabel
 orderedRows : List OrderedRow

theorem ExactBarrierCollection.mk.inj {x0 x1 y0 y1} (h : ExactBarrierCollection.mk x0 x1 = ExactBarrierCollection.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem ExactBarrierCollection.mk.inj_iff {x0 x1 y0 y1} : ExactBarrierCollection.mk x0 x1 = ExactBarrierCollection.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact ExactBarrierCollection.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl

def insertSourcePath (path : BarrierPathRecord) : List BarrierPathRecord → List BarrierPathRecord
 | []=>[path]
 | x::xs=>if path.sourceTargetRow.value≤x.sourceTargetRow.value then path::x::xs else x::insertSourcePath path xs
def forcedBarrierCollection (input : List PathInput) : Except String ExactBarrierCollection := do
 if input.isEmpty then throw "barrier collection requires a complete path census"
 let paths ← input.mapM fun p=>match p with
  | .path p=>pure p
  | .other=>throw "barrier collection requires a complete path census"
 let ordinals := paths.map (fun p=>p.sourceTargetRow.value)
 if (ordinals.foldl (fun found n=>if found.contains n then found else found++[n]) []).length != paths.length then
  throw "barrier collection contains duplicate source targets"
 let ordered := paths.foldr insertSourcePath []
 let rows ← ordered.mapM fun path=>do
  let result ← forcedActivationBarrier (.path path)
  pure (path.speciesIdentity,path.pathIdentity,result.barrierSupport,result.boundaryState.stateIdentity,path.sourceTargetRow)
 pure ⟨⟨"activation-barrier-collection","complete-source-ordered-path-census",rfl,rfl⟩,rows⟩
def externalNonnegativeSupport (input : InscriptionInput) : Except String Height := do
 let inscription ← match input with
  | .text s=>pure s
  | .other=>throw "barrier inscription requires exact nonnegative external support"
 if Text.equal inscription "EmptyOne" then return .emptyOne
 let chars := SolvationDissolution.strip (Text.chars inscription)
 if chars.isEmpty || chars.head?==some '-' then throw "barrier inscription requires exact nonnegative external support"
 let parsed ← match SolvationDissolution.fractionInscription (String.ofList (chars.dropWhile (fun c=>c=='+'))) with
  | .ok r=>pure r
  | .error _=>throw "barrier inscription is not exact finite support"
 match parsed.num with
 | .negSucc _=>throw "negative barrier support is prohibited"
 | .ofNat 0=>pure .emptyOne
 | .ofNat (_+1)=>return .ratio (← SolvationDissolution.positiveRatio parsed)
def externalPositiveMagnitude (input : InscriptionInput) : Except String Ratio := do
 match ← externalNonnegativeSupport input with
 | .ratio r=>pure r
 | .emptyOne | .otherEmptyOne _ | .invalid=>throw "barrier magnitude must be exact and positive"
def completePathAppendPreservesCollection (paths : List PathInput) (successor : PathInput) : Except String Bool := do
 let prior ← forcedBarrierCollection paths
 let extended ← forcedBarrierCollection (paths++[successor])
 let priorRows := extended.orderedRows.take prior.orderedRows.length
 pure (equalLabel extended.carrier prior.carrier && priorRows.length==prior.orderedRows.length &&
  (priorRows.zip prior.orderedRows).all fun ((s,p,r,b,n),(ss,pp,rr,bb,nn))=>
   equalLabel s ss && equalLabel p pp && equalHeight (.ratio r) (.ratio rr) && equalLabel b bb && n.value==nn.value)
def witnessPath (target : Int) (species path : String) (supports : List (Option Int)) : Except String BarrierPathRecord := do
 let species ← heldLabel "registered-species" species
 let path ← heldLabel "generated-reaction-path" path
 let states ← supports.zipIdx.mapM fun (value,i)=>do
  let identity ← heldLabel "generated-path-state" (Text.append "state-" (toString (i+1)))
  let support ← match value with
   | none=>pure Height.emptyOne
   | some (.negSucc _)=>throw "an SFT count must be a positive counted value"
   | some (.ofNat n)=>do
    let n ← count n
    pure (.ratio ⟨n,⟨1,by decide⟩⟩)
  return StateInput.state (← makeState (.held identity) support)
 let target ← match target with | .ofNat n=>count n | .negSucc _=>throw "an SFT count must be a positive counted value"
 makePath (.held species) (.held path) states (.count target) .emptyOne .emptyOne .emptyOne
def boundaryWitness : Except String Bool := do
 let p ← witnessPath 1 "s" "p" [none,some 2,some 5,some 3]
 let result ← forcedActivationBarrier (.path p)
 pure (result.barrierSupport.numerator.value==5*result.barrierSupport.denominator.value)
def leastWitness : Except String Bool := do
 match ← externalNonnegativeSupport (.text "0.00") with | .emptyOne=>pure true | .otherEmptyOne _ | .ratio _ | .invalid=>pure false
def orderWitness : Except String Bool := do
 let a ← witnessPath 1 "a" "p1" [none,some 5]
 let b ← witnessPath 2 "b" "p2" [none,some 3]
 let result ← forcedBarrierCollection [.path a,.path b]
 pure (match result.orderedRows with | [(_,_,_,_,a),(_,_,_,_,b)]=>a.value==1 && b.value==2 | [] | [_] | _::_::_::_=>false)
def appendWitness : Except String Bool := do
 let a ← witnessPath 1 "a" "p1" [none,some 5]
 let b ← witnessPath 2 "b" "p2" [none,some 3]
 completePathAppendPreservesCollection [.path a] (.path b)
theorem highestBoundary : boundaryWitness=.ok true := rfl
theorem structuralLeast : leastWitness=.ok true := rfl
theorem sourceOrder : orderWitness=.ok true := rfl
theorem completeAppend : appendWitness=.ok true := rfl
end SFT.Chemistry.ActivationBarrier
