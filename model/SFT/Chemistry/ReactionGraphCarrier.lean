import SFT.Chemistry.MolecularGraphCarrier
import SFT.Chemistry.MolecularGraphWordOrder
namespace SFT.Chemistry.ReactionGraphCarrier
open SFT.Host MolecularGraphCarrier
abbrev MappingRow := Int × Int × Int × Int
set_option genInjectivity false in
structure ReactionGraph where
 reactants : List Graph
 products : List Graph
 atomMapping : List MappingRow

theorem ReactionGraph.mk.inj {x0 x1 x2 y0 y1 y2} (h : ReactionGraph.mk x0 x1 x2 = ReactionGraph.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem ReactionGraph.mk.inj_iff {x0 x1 x2 y0 y1 y2} : ReactionGraph.mk x0 x1 x2 = ReactionGraph.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact ReactionGraph.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

def construct (reactants products : List Graph) (mapping : List MappingRow) : Except String ReactionGraph :=
 if reactants.isEmpty || products.isEmpty then .error "reaction graph requires source and product support"
 else .ok ⟨reactants,products,mapping⟩
def addElement (element : String) : List (String × Nat) → List (String × Nat)
 | []=>[(element,1)]
 | (name,count)::rest=>if Text.equal element name then (name,count+1)::rest else (name,count)::addElement element rest
def inventoryCounts (side : List Graph) : List (String × Nat) :=
 side.foldl (fun counts graph=>graph.atoms.foldl (fun counts atom=>addElement atom.element counts) counts) []
def insertCount (row : String × Nat) : List (String × Nat) → List (String × Nat)
 | []=>[row]
 | first::rest=>if Text.le row.1 first.1 then row::first::rest else first::insertCount row rest
def sortCounts : List (String × Nat) → List (String × Nat)
 | []=>[]
 | first::rest=>insertCount first (sortCounts rest)
def elementInventory (side : List Graph) := sortCounts (inventoryCounts side)
def inventoryEqual : List (String × Nat) → List (String × Nat) → Bool
 | [],[]=>true
 | (a,n)::xs,(b,m)::ys=>Text.equal a b && n==m && inventoryEqual xs ys
 | [],_::_ | _::_,[]=>false
def balanced (r : ReactionGraph) : Bool := inventoryEqual (elementInventory r.reactants) (elementInventory r.products)
def support (side : List Graph) : List (Int × Int) :=
 side.zipIdx.flatMap fun (graph,molecule)=>graph.atoms.zipIdx.map fun (_,atom)=>(Int.ofNat (molecule+1),Int.ofNat (atom+1))
def integerEqual : Int → Int → Bool
 | .ofNat a,.ofNat b=>a==b
 | .negSucc a,.negSucc b=>a==b
 | .ofNat _,.negSucc _ | .negSucc _,.ofNat _=>false
def pairEqual (a b : Int × Int) : Bool := integerEqual a.1 b.1 && integerEqual a.2 b.2
def contained (a : Int × Int) (xs : List (Int × Int)) : Bool := xs.any (pairEqual a)
def setEqual (xs ys : List (Int × Int)) : Bool := xs.all (fun x=>contained x ys) && ys.all (fun y=>contained y xs)
def sourceMap (rows : List MappingRow) : List (Int × Int) := rows.map fun (a,b,_,_)=>(a,b)
def terminalMap (rows : List MappingRow) : List (Int × Int) := rows.map fun (_,_,c,d)=>(c,d)
def mappingComplete (r : ReactionGraph) : Bool :=
 let source:=support r.reactants
 let terminal:=support r.products
 setEqual source (sourceMap r.atomMapping) && setEqual terminal (terminalMap r.atomMapping) &&
 r.atomMapping.length==source.length && source.length==terminal.length
theorem emptyReactantsRejected (products : List Graph) (mapping : List MappingRow) :
 construct [] products mapping=.error "reaction graph requires source and product support" := rfl
theorem emptyProductsRejected (reactants : List Graph) (mapping : List MappingRow) :
 construct reactants [] mapping=.error "reaction graph requires source and product support" := by
 cases reactants <;> rfl
theorem acceptedFields (left right : Graph) (leftRest rightRest : List Graph) (mapping : List MappingRow) :
 construct (left::leftRest) (right::rightRest) mapping=.ok ⟨left::leftRest,right::rightRest,mapping⟩ := rfl
theorem inventoryEqualSound (xs ys : List (String × Nat)) (h : inventoryEqual xs ys=true) : xs=ys := by
 induction xs generalizing ys with
 | nil=>cases ys with
   | nil=>rfl
   | cons y ys=>cases h
 | cons x xs ih=>cases ys with
   | nil=>cases h
   | cons y ys=>
    have andTrue (a b : Bool) (h : a && b=true) : a=true ∧ b=true := by cases a <;> cases b <;> cases h <;> exact ⟨rfl,rfl⟩
    have parts:=andTrue _ _ h
    have fields:=andTrue _ _ parts.1
    have names:=MolecularGraphWordOrder.textEqualSound x.1 y.1 fields.1
    have counts:=Nat.eq_of_beq_eq_true fields.2
    have tail:=ih ys parts.2
    cases x; cases y
    cases names; cases counts; cases tail; rfl
theorem inventoryEqualReflexive (xs : List (String × Nat)) : inventoryEqual xs xs=true := by
 induction xs with
 | nil=>rfl
 | cons x xs ih=>
  change (Text.equal x.1 x.1 && (x.2==x.2) && inventoryEqual xs xs)=true
  rw [MolecularGraphWordOrder.textEqualReflexive,ih]
  have h : (x.2==x.2)=true := decide_eq_true rfl
  rw [h]; rfl
theorem balanceExact (r : ReactionGraph) : balanced r=true ↔ elementInventory r.reactants=elementInventory r.products :=
 by
 constructor
 · exact inventoryEqualSound _ _
 · intro h; unfold balanced; rw [h]; exact inventoryEqualReflexive _
end SFT.Chemistry.ReactionGraphCarrier
