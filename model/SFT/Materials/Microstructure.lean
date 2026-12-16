import SFT.Physics.CollectiveCoarseGrain
import SFT.Chemistry.EntityIdentity
namespace SFT.Materials.Microstructure
open SFT.Physics.CollectiveCoarseGrain
open SFT.Mathematics.GraphOperations
open SFT.Mathematics.DiscreteObjects

-- MATERIALS_OBLIGATIONS[4]: retain each arrangement category and its scale.
set_option genInjectivity false in
structure Record where
 network : NetworkObservation
 phases : List (String × List String)
 grains : List (String × List String)
 interfaces : List (String × String × String)
 defects : List (String × List String)
 constituentBoundary : String
 bulkBoundary : String

theorem Record.mk.inj {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} (h : Record.mk x0 x1 x2 x3 x4 x5 x6 = Record.mk y0 y1 y2 y3 y4 y5 y6) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Record.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} : Record.mk x0 x1 x2 x3 x4 x5 x6 = Record.mk y0 y1 y2 y3 y4 y5 y6 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  constructor
  · exact Record.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    rfl


set_option genInjectivity false in
inductive Extension where
 | phase (row : String × List String)
 | grain (row : String × List String)
 | interface (row : String × String × String)
 | defect (row : String × List String)

theorem Extension.defect.inj {row row_1 : String × List String} (h : Extension.defect row = Extension.defect row_1) :
    row = row_1 := by
  cases h
  exact rfl

theorem Extension.defect.inj_iff {row row_1 : String × List String} :
    Extension.defect row = Extension.defect row_1 ↔ row = row_1 := by
  constructor
  · exact Extension.defect.inj
  · rintro h0
    cases h0
    rfl

theorem Extension.grain.inj {row row_1 : String × List String} (h : Extension.grain row = Extension.grain row_1) :
    row = row_1 := by
  cases h
  exact rfl

theorem Extension.grain.inj_iff {row row_1 : String × List String} :
    Extension.grain row = Extension.grain row_1 ↔ row = row_1 := by
  constructor
  · exact Extension.grain.inj
  · rintro h0
    cases h0
    rfl

theorem Extension.interface.inj {row row_1 : String × String × String} (h : Extension.interface row = Extension.interface row_1) :
    row = row_1 := by
  cases h
  exact rfl

theorem Extension.interface.inj_iff {row row_1 : String × String × String} :
    Extension.interface row = Extension.interface row_1 ↔ row = row_1 := by
  constructor
  · exact Extension.interface.inj
  · rintro h0
    cases h0
    rfl

theorem Extension.phase.inj {row row_1 : String × List String} (h : Extension.phase row = Extension.phase row_1) :
    row = row_1 := by
  cases h
  exact rfl

theorem Extension.phase.inj_iff {row row_1 : String × List String} :
    Extension.phase row = Extension.phase row_1 ↔ row = row_1 := by
  constructor
  · exact Extension.phase.inj
  · rintro h0
    cases h0
    rfl


def extend (record : Record) : Extension → Record
 | .phase row => {record with phases := record.phases++[row]}
 | .grain row => {record with grains := record.grains++[row]}
 | .interface row => {record with interfaces := record.interfaces++[row]}
 | .defect row => {record with defects := record.defects++[row]}

def prior (record : Record) : Extension → Record
 | .phase _ => {record with phases := SFT.Chemistry.EntityIdentity.priorCoordinates record.phases}
 | .grain _ => {record with grains := SFT.Chemistry.EntityIdentity.priorCoordinates record.grains}
 | .interface _ => {record with interfaces := SFT.Chemistry.EntityIdentity.priorCoordinates record.interfaces}
 | .defect _ => {record with defects := SFT.Chemistry.EntityIdentity.priorCoordinates record.defects}

theorem priorExact (record : Record) (extension : Extension) : prior (extend record extension) extension=record := by
 cases record with
 | mk network phases grains interfaces defects lower upper =>
   cases extension with
   | phase row =>
     change Record.mk network (SFT.Chemistry.EntityIdentity.priorCoordinates (phases++[row])) grains interfaces defects lower upper = _
     rw [SFT.Chemistry.EntityIdentity.priorCoordinatesExact]
   | grain row =>
     change Record.mk network phases (SFT.Chemistry.EntityIdentity.priorCoordinates (grains++[row])) interfaces defects lower upper = _
     rw [SFT.Chemistry.EntityIdentity.priorCoordinatesExact]
   | interface row =>
     change Record.mk network phases grains (SFT.Chemistry.EntityIdentity.priorCoordinates (interfaces++[row])) defects lower upper = _
     rw [SFT.Chemistry.EntityIdentity.priorCoordinatesExact]
   | defect row =>
     change Record.mk network phases grains interfaces (SFT.Chemistry.EntityIdentity.priorCoordinates (defects++[row])) lower upper = _
     rw [SFT.Chemistry.EntityIdentity.priorCoordinatesExact]

theorem extensionRetainsNetwork (record : Record) (extension : Extension) :
 (extend record extension).network=record.network := by cases extension <;> rfl

theorem extensionRetainsBoundary (record : Record) (extension : Extension) :
 (extend record extension).constituentBoundary=record.constituentBoundary ∧
 (extend record extension).bulkBoundary=record.bulkBoundary := by cases extension <;> exact ⟨rfl,rfl⟩

theorem extensionRetainsDistinctions (a b : Record) (extension : Extension) (different : a≠b) :
 extend a extension≠extend b extension := fun same =>
 different ((priorExact a extension).symm.trans ((congrArg (fun r => prior r extension) same).trans (priorExact b extension)))

def extendMany : Record → List Extension → Record
 | record, [] => record
 | record, first::rest => extendMany (extend record first) rest

def recoverHistory : List Extension → Record → Record
 | [],record => record
 | first::rest,record => prior (recoverHistory rest record) first

theorem historyRecovery (record : Record) (history : List Extension) :
 recoverHistory history (extendMany record history)=record := by
 induction history generalizing record with
 | nil => rfl
 | cons first rest ih =>
   change prior (recoverHistory rest (extendMany (extend record first) rest)) first=record
   rw [ih,priorExact]

theorem finiteNetworkRetention (record : Record) (history : List Extension) :
 (extendMany record history).network=record.network := by
 induction history generalizing record with
 | nil => rfl
 | cons first rest ih => exact (ih (extend record first)).trans (extensionRetainsNetwork record first)

theorem completeArrangement (record : Record) :
 record.network.graph=⟨record.network.nodes,record.network.edges⟩ := completeNetworkRetained record.network

theorem everyConstituentHasUniqueBulkClass (record : Record) (cell : String)
 (held : cell∈record.network.graph.nodes) :
 ∃ label members, (label,members)∈record.network.classes ∧ cell∈members ∧
 ∀ other others, (other,others)∈record.network.classes → cell∈others → other=label ∧ others=members :=
 everyCellHasUniqueClass record.network cell held

theorem noPartialObservationClass (record : Record) (label : String) (members : List String)
 (held : (label,members)∈record.network.classes) : members=region record.network label :=
 everyClassIsCompleteFibre record.network label members held

-- A generated cell extension retains the complete old arrangement path.
theorem cellExtensionRetainsPath (record : Record) (fresh : String) (edges : List Edge)
 (path : List String) (held : pathIsValid record.network.graph path=true) :
 pathIsValid ⟨record.network.graph.nodes++[fresh],record.network.graph.edges++edges⟩ path=true :=
 freshNodeRetainsPaths record.network.graph fresh edges path held
end SFT.Materials.Microstructure
