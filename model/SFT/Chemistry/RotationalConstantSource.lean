import SFT.Chemistry.RotationalConstantExperiment
import SFT.Chemistry.MolecularIonizationSource
namespace SFT.Chemistry.RotationalConstantSource
open SFT.Host SFT.Host.Canonical SFT.Physics RotationalConstantExperiment
set_option maxRecDepth 50000
set_option maxHeartbeats 100000000
abbrev Snapshot := MolecularBondAngleSource.Snapshot
abbrev pair := MolecularIonizationSource.pair
set_option genInjectivity false in
structure Parser where
 inCell : Bool := false
 parts : List String := []
 current : List String := []
 rows : List (List String) := []

theorem Parser.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : Parser.mk x0 x1 x2 x3 = Parser.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Parser.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : Parser.mk x0 x1 x2 x3 = Parser.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact Parser.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl

def handle (p : Parser) : ElectronSpinHtml.Event → Parser
 | .startTag tag _ => if Text.equal (Text.lowerAscii tag) "td" then {p with inCell:=true,parts:=[]} else p
 | .data s => if p.inCell then {p with parts:=p.parts++[s]} else p
 | .endTag tag =>
  let lower := Text.lowerAscii tag
  if Text.equal lower "td" && p.inCell then
   {p with current:=p.current++[ElectronSpinHtml.normalizeSpace (Text.join p.parts)],inCell:=false}
  else if Text.equal lower "tr" then
   {p with rows:=if p.current.length==6 then p.rows++[p.current] else p.rows,current:=[]}
  else p
def tableRows (events : List ElectronSpinHtml.Event) : List (List String) := (events.foldl handle {}).rows
def digits (s : String) : Bool := let cs:=Text.chars s; !cs.isEmpty && cs.all ElectronSpinHtml.decimal
def decimal (s : String) : Bool := match MolecularIonizationSource.decimalPrefix (Text.chars s) with
 | none => false
 | some (_,rest) => rest.isEmpty
def signedInteger (s : String) : Bool := match Text.chars s with
 | [] => false
 | c::rest => if c=='-' then !rest.isEmpty && rest.all ElectronSpinHtml.decimal
  else (c::rest).all ElectronSpinHtml.decimal
def sourceStep (prior : List (List String)) (cells : List String) : Except String (List (List String)) := do
 let name := cells.headD ""
 let charge := (cells.drop 1).headD ""
 let species := (cells.drop 2).headD ""
 if name.isEmpty || species.isEmpty || !signedInteger charge then return prior
 if !((cells.drop 3).all fun value => value.isEmpty || decimal value) then
  throw "PROP-010 source contains a non-exact rotational inscription"
 pure (prior++[cells])
def snapshotRows (snapshot : Snapshot) : Except String (List (List String)) := do
 let rows ← (tableRows snapshot.events).foldl (fun acc cells => do sourceStep (← acc) cells) (.ok [])
 if rows.length != 1005 then throw (Text.append "PROP-010 displayed molecular-row count changed: " (toString rows.length))
 pure rows
set_option genInjectivity false in
structure Target where
 targetId : String
 row : Value
 value : CapabilityValues.Value

theorem Target.mk.inj {x0 x1 x2 y0 y1 y2} (h : Target.mk x0 x1 x2 = Target.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Target.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Target.mk x0 x1 x2 = Target.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Target.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

def decimalCount (s : String) : Nat := (Text.chars s).foldl (fun n c => 10*n+(c.toNat-48)) 0
def sourceRows (identityBytes targetBytes primaryBytes : ByteArray) (identityDocument targets primary : Value)
 (listSnapshot choiceSnapshot snapshot : Snapshot) : Except String (List Target) := do
 let _ ← [(listSnapshot.bytes,listSnapshotPath,listSnapshotHash),(choiceSnapshot.bytes,choiceSnapshotPath,choiceSnapshotHash),
  (snapshot.bytes,snapshotPath,snapshotHash),(primaryBytes,primaryPath,primaryHash),
  (targetBytes,targetPath,targetHash)].mapM fun (bytes,path,hash) => do
  if !bytesMatch bytes hash then throw (Text.append "PROP-010 registered source changed: " path)
  pure ()
 let rows ← RunningConvergenceMeasurement.array (get targets "rows")
 let counts : List (String × Int) := [("complete_listed_species_count",2186),
  ("complete_unique_formula_composition_query_count",1193),("complete_returned_charge_state_choice_count",1832),
  ("complete_listed_composition_without_returned_choice_count",83),("complete_displayed_molecular_row_count",1005),
  ("complete_displayed_axis_cell_count",3015),("experimental_measurement_present_count",1681),
  ("experimental_measurement_absent_count",1334)]
 let batches ← RunningConvergenceMeasurement.array (get primary "retrieval_batches")
 if !sameValue (get primary "schema") (.text "sft-v3-nist-cccbdb-rotational-constant-primary-records/1") ||
  !(counts.all fun (key,n) => sameValue (get primary key) (.integer n)) ||
  !sameValue (get primary "all_rows_and_axis_absences_preserved") (.boolean true) || batches.length != 6 ||
  !sameValue (get primary "rows") (.array rows) ||
  !sameValue (get targets "schema") (.text "sft-v3-rotational-constant-withheld-measurements/1") ||
  !sameValue (get targets "release_requires_prediction_seal") (.boolean true) ||
  !sameValue (get targets "all_rows_and_axis_absences_preserved") (.boolean true) ||
  !sameValue (get targets "complete_row_count") (.integer 3015) || rows.length != 3015 then
  throw "PROP-010 complete source surface changed"
 let ids ← identities identityBytes identityDocument
 let sources ← snapshotRows snapshot
 let expanded := sources.zipIdx.flatMap fun (cells,index) =>
  ["A","B","C"].zipIdx.map fun (axis,axisIndex) => (cells,index+1,axis,axisIndex+1)
 ((ids.zip rows).zip expanded).mapM fun ((id,row),(cells,molecularOrdinal,axis,axisOrdinal)) => do
  let name := cells.headD ""
  let charge := (cells.drop 1).headD ""
  let species := (cells.drop 2).headD ""
  let inscription := (cells.drop (2+axisOrdinal)).headD ""
  let present := !inscription.isEmpty
  let value ← if present then field row "exact_positive_axis_recurrence_ratio_per_centimeter" >>= pair
   else pure (.emptyOne "empty-One")
  let targetId ← field row "target_id" >>= text
  let molecular ← field id "displayed_molecular_row" >>= JointCorrelationTargets.integer
  let axisCount ← field id "displayed_axis_ordinal" >>= JointCorrelationTargets.integer
  if !sameValue (get id "target_id") (get row "target_id") ||
   !(@decide (molecular = Int.ofNat molecularOrdinal) (Int.decEq _ _)) || !(@decide (axisCount = Int.ofNat axisOrdinal) (Int.decEq _ _)) ||
   !sameValue (get id "name") (.text name) || !sameValue (get id "species") (.text species) ||
   !sameValue (get id "external_charge_inscription") (.text charge) ||
   !sameValue (get id "axis_label") (.text axis) ||
   !sameValue (get row "measurement_present") (.boolean present) ||
   !sameValue (get row "rotational_constant_inscription_cm_inverse") (if present then .text inscription else .null) then
   throw (Text.append "PROP-010 source reconstruction differs: " targetId)
  pure ⟨targetId,row,value⟩
end SFT.Chemistry.RotationalConstantSource
