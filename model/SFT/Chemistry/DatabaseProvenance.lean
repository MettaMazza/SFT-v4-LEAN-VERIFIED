import SFT.Chemistry.MolecularGraphWordOrder
namespace SFT.Chemistry.DatabaseProvenance
open SFT.Host
set_option genInjectivity false in
structure Record (α : Type) where
 carrierCode : List α
 sourceIdentities : List String
 reversibleTranslations : List (String × String)

theorem _root_.SFT.Chemistry.DatabaseProvenance.Record.mk.inj : ∀ {α : Type} {carrierCode : List α} {sourceIdentities : List String} {reversibleTranslations : List (String × String)}
  {carrierCode_1 : List α} {sourceIdentities_1 : List String} {reversibleTranslations_1 : List (String × String)},
  SFT.Chemistry.DatabaseProvenance.Record.mk carrierCode sourceIdentities reversibleTranslations =
      SFT.Chemistry.DatabaseProvenance.Record.mk carrierCode_1 sourceIdentities_1 reversibleTranslations_1 →
    carrierCode = carrierCode_1 ∧
      sourceIdentities = sourceIdentities_1 ∧ reversibleTranslations = reversibleTranslations_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.DatabaseProvenance.Record.mk.inj_iff : ∀ {α : Type} (carrierCode : List α) (sourceIdentities : List String) (reversibleTranslations : List (String × String))
  (carrierCode_1 : List α) (sourceIdentities_1 : List String) (reversibleTranslations_1 : List (String × String)),
  SFT.Chemistry.DatabaseProvenance.Record.mk carrierCode sourceIdentities reversibleTranslations =
      SFT.Chemistry.DatabaseProvenance.Record.mk carrierCode_1 sourceIdentities_1 reversibleTranslations_1 ↔
    carrierCode = carrierCode_1 ∧
      sourceIdentities = sourceIdentities_1 ∧ reversibleTranslations = reversibleTranslations_1 := by
  intros
  constructor
  · exact SFT.Chemistry.DatabaseProvenance.Record.mk.inj
  · rintro ⟨rfl, rfl, rfl⟩
    rfl
def hasSource (name : String) (sources : List String) : Bool := sources.any (Text.equal name)
def distinctSources : List String → Bool
 | []=>true
 | first::rest=>!hasSource first rest && distinctSources rest
def endpointsPresent (translations : List (String × String)) : Bool :=
 translations.all fun (left,right)=>!left.isEmpty && !right.isEmpty
def construct (code : List α) (sources : List String) (translations : List (String × String)) : Except String (Record α) :=
 if sources.isEmpty || !distinctSources sources then .error "database provenance requires distinct source identities"
 else if !endpointsPresent translations then .error "provenance translation lost an endpoint"
 else .ok ⟨code,sources,translations⟩
theorem hasSourceExact (name : String) (sources : List String) : hasSource name sources=true ↔ name∈sources := by
 induction sources with
 | nil=>constructor <;> intro h <;> cases h
 | cons a xs ih=>
  change (Text.equal name a || hasSource name xs)=true ↔ name∈a::xs
  constructor
  · intro h
    cases first:Text.equal name a with
    | true=>have same:=SFT.Chemistry.MolecularGraphWordOrder.textEqualSound _ _ first; cases same; exact .head _
    | false=>rw [first] at h; exact .tail _ (ih.mp h)
  · intro h; cases h with
    | head=>rw [SFT.Chemistry.MolecularGraphWordOrder.textEqualReflexive]; rfl
    | tail _ h=>rw [ih.mpr h]; cases Text.equal name a <;> rfl
theorem distinctSourcesExact (sources : List String) : distinctSources sources=true ↔ List.Pairwise (fun a b=>a≠b) sources := by
 induction sources with
 | nil=>exact ⟨fun _=>.nil,fun _=>rfl⟩
 | cons a xs ih=>
  constructor
  · intro h
    have parts : (!hasSource a xs)=true ∧ distinctSources xs=true := by
     cases x:hasSource a xs <;> cases y:distinctSources xs <;> rw [distinctSources,x,y] at h
     all_goals try cases h
     all_goals exact ⟨rfl,rfl⟩
    apply List.Pairwise.cons
    · intro b held same
      cases same
      have yes:=(hasSourceExact a xs).mpr held
      rw [yes] at parts; cases parts.1
    · exact ih.mp parts.2
  · intro h
    cases h with
    | cons head tail=>
     have absent : hasSource a xs=false := by
      cases held:hasSource a xs
      · rfl
      · exact False.elim (head a ((hasSourceExact a xs).mp held) rfl)
     rw [distinctSources,absent,ih.mpr tail]; rfl
theorem emptySourcesRejected (code : List α) (translations : List (String × String)) :
 construct code [] translations=.error "database provenance requires distinct source identities" := rfl
theorem rejectedDuplicate (code : List α) (sources : List String) (translations : List (String × String))
 (duplicate : distinctSources sources=false) :
 construct code sources translations=.error "database provenance requires distinct source identities" := by
 unfold construct; rw [duplicate]; cases sources <;> rfl
theorem acceptedFields (code : List α) (first : String) (rest : List String) (translations : List (String × String))
 (sources : distinctSources (first::rest)=true) (endpoints : endpointsPresent translations=true) :
 construct code (first::rest) translations=.ok ⟨code,first::rest,translations⟩ := by
 unfold construct; rw [sources,endpoints]; rfl
theorem emptyTranslationListRetained (code : List α) (source : String) :
 construct code [source] []=.ok ⟨code,[source],[]⟩ := rfl
theorem blankIdentityNotSilentlyChanged (code : List α) :
 construct code [""] []=.ok ⟨code,[""],[]⟩ := rfl
end SFT.Chemistry.DatabaseProvenance
