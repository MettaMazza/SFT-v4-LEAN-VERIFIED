import SFT.Chemistry.RadicalNetwork
namespace SFT.Chemistry.SelectivityDistribution
open SFT.Host SFT.Physics.CapabilityValues
open DihedralTorsion (equalLabel distinctAtoms)
open NucleophilicCarrier (contains)
def product (label : String) := heldLabel "selectivity-product" label
def axisValid (axis : String) : Bool := ["chemo","regio","stereo"].any (Text.equal axis)
def site (axis label : String) : Except String HeldLabel := do
 if !axisValid axis then throw "selectivity site axis is not generated"
 heldLabel (Text.join ["selectivity-",axis,"-site"]) label
structure ProductAlternative where
 identity : HeldLabel
 chemoSite : HeldLabel
 regioSite : HeldLabel
 stereoSite : HeldLabel
def productAlternative (identity chemoSite regioSite stereoSite : HeldLabel) : Except String ProductAlternative := do
 if !Text.equal identity.family "selectivity-product" then throw "product alternative requires exact identity"
 if !Text.equal chemoSite.family "selectivity-chemo-site" || !Text.equal regioSite.family "selectivity-regio-site" || !Text.equal stereoSite.family "selectivity-stereo-site" then
  throw "product alternative has a foreign selectivity coordinate"
 return ⟨identity,chemoSite,regioSite,stereoSite⟩
inductive AmountRecord where
 | emptyOne
 | held (value : HeldLabel)
structure ReportedProduct where
 alternative : ProductAlternative
 amountRecord : AmountRecord
def reportedProduct (alternative : ProductAlternative) (amountRecord : AmountRecord) : Except String ReportedProduct := do
 match amountRecord with
 | .emptyOne => pure ()
 | .held h => if !Text.equal h.family "external-amount-record" then throw "reported amount must remain a held external record" else pure ()
 return ⟨alternative,amountRecord⟩
structure Distribution where
 source : HeldLabel
 generated : List ProductAlternative
 reported : List ReportedProduct
def sameAlternative (a b : ProductAlternative) : Bool :=
 equalLabel a.identity b.identity && equalLabel a.chemoSite b.chemoSite &&
 equalLabel a.regioSite b.regioSite && equalLabel a.stereoSite b.stereoSite
def distribution (source : HeldLabel) (generated : List ProductAlternative) (reported : List ReportedProduct) : Except String Distribution := do
 if !Text.equal source.family "selectivity-source" || generated.isEmpty then
  throw "selectivity requires one source and positive finite product support"
 let gi := generated.map ProductAlternative.identity
 let ri := reported.map (fun r => r.alternative.identity)
 if !distinctAtoms gi || !distinctAtoms ri then throw "product alternatives and reported rows must be individually retained"
 if ri.any (fun h => !contains gi h) then throw "a reported product cannot be outside the generated support"
 if reported.any (fun r => !(generated.any fun g => equalLabel g.identity r.alternative.identity && sameAlternative g r.alternative)) then
  throw "reported product coordinates changed after generation"
 return ⟨source,generated,reported⟩
def generatedCount (d : Distribution) := count d.generated.length
def coordinate (axis : String) (p : ProductAlternative) : HeldLabel :=
 if Text.equal axis "chemo" then p.chemoSite else if Text.equal axis "regio" then p.regioSite else p.stereoSite
def insertCoordinate (x : HeldLabel) : List HeldLabel → List HeldLabel
 | [] => [x]
 | y::ys => if Text.le x.label y.label then x::y::ys else y::insertCoordinate x ys
def sortCoordinates : List HeldLabel → List HeldLabel
 | [] => []
 | x::xs => insertCoordinate x (sortCoordinates xs)
def classes (d : Distribution) (axis : String) : Except String (List (List HeldLabel)) := do
 if !axisValid axis then throw "unknown selectivity axis"
 let keys := d.generated.foldl (fun keys p => let k := coordinate axis p; if contains keys k then keys else keys ++ [k]) []
 return (sortCoordinates keys).map fun key =>
  (d.generated.filter (fun p => equalLabel (coordinate axis p) key)).foldl
   (fun ids p => if contains ids p.identity then ids else ids ++ [p.identity]) []
def forcedDistribution (source : HeldLabel) (generated : List ProductAlternative) (reported : List ReportedProduct) : Except String Distribution := do
 let result ← distribution source generated reported
 let partitions ← ["chemo","regio","stereo"].mapM (classes result)
 if partitions.any List.isEmpty then throw "all three selectivity partitions must remain explicit"
 return result
def exampleDistribution : Except String Distribution := do
 let rows := ["a","b"].flatMap fun c => ["left","right"].flatMap fun r => ["held-1","held-2"].map fun s => (c,r,s)
 let generated ← rows.mapM fun (c,r,s) => do
  productAlternative (← product (Text.join ["p-",c,"-",r,"-",s])) (← site "chemo" c) (← site "regio" r) (← site "stereo" s)
 let reported ← generated.zipIdx.mapM fun (row,n) => do
  reportedProduct row (.held (← heldLabel "external-amount-record" (Text.append "amount-" (Canonical.render (.integer (.ofNat (n+1)))))))
 forcedDistribution (← heldLabel "selectivity-source" "source") generated reported
def declaredFields : List String := ["source","generated","reported"]
def witnesses : Except String (List Bool) := do
 let result ← exampleDistribution
 let first ← match result.generated.head? with
  | none => throw "tuple index out of range"
  | some row => pure row
 let omitted := match distribution result.source (result.generated.take (result.generated.length-1)) result.reported with
  | .error _ => true
  | .ok _ => false
 let altered ← productAlternative first.identity (← site "chemo" "changed") first.regioSite first.stereoSite
 let changedRow ← reportedProduct altered .emptyOne
 let changed := match distribution result.source result.generated (changedRow::result.reported.drop 1) with
  | .error _ => true
  | .ok _ => false
 let absent ← reportedProduct first .emptyOne
 let isAbsent := match absent.amountRecord with
  | .emptyOne => true
  | .held _ => false
 let ids := result.generated.map ProductAlternative.identity
 return [(← generatedCount result).value == 8,(← classes result "chemo").length == 2,
  (← classes result "regio").length == 2,(← classes result "stereo").length == 2,
  result.reported.length == result.generated.length,isAbsent,
  !(declaredFields.any (Text.equal "major_product")),omitted,changed,
  AdditionTransform.sameLabels ids ids]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem originalTenWitnesses : witnesses = .ok [true,true,true,true,true,true,true,true,true,true] := by rfl
end SFT.Chemistry.SelectivityDistribution
