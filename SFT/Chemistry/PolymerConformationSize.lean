import SFT.Chemistry.PolymerNumberAverage
namespace SFT.Chemistry.PolymerConformationSize
open SFT.Foundation.ExactOperations SFT.Mathematics.FoldScalar
-- Pinned polymer_chemistry_laws_v1.py:squared_radius_of_gyration.
-- Scalar retains every signed rational coordinate, including zero.
abbrev Point := List Scalar
def sum : List Scalar → Scalar
 | [] => .emptyOne
 | x::xs => add x (sum xs)
def coordinate : Point → Nat → Scalar
 | [], _ => .emptyOne
 | x::_, 0 => x
 | _::xs, n+1 => coordinate xs n
def centre (points : List Point) (count : PolymerNumberAverage.Count) (index : Nat) : Scalar :=
 dividePositive (sum (points.map fun p=>coordinate p index)) (PolymerNumberAverage.countFraction count)
def square (x : Scalar) : Scalar := multiply x x
def distanceSquared (point : Point) (centres : List Scalar) : Scalar :=
 sum ((point.zip centres).map fun (x,c)=>square (subtract x c))
def meanSquared (points : List Point) (count : PolymerNumberAverage.Count) (rank : Nat) : Scalar :=
 let centres := (List.range rank).map (centre points count)
 dividePositive (sum (points.map fun p=>distanceSquared p centres)) (PolymerNumberAverage.countFraction count)
def squaredRadius (points : List Point) : Except String PositiveFraction :=
 match points with
 | [] => .error "chain conformation requires a finite common coordinate rank"
 | first::rest =>
   if first.isEmpty || (rest.any fun p=>!(p.length == first.length)) then
    .error "chain conformation requires a finite common coordinate rank"
   else
    let count : PolymerNumberAverage.Count := ⟨(first::rest).length,Nat.zero_lt_succ _⟩
    match meanSquared (first::rest) count first.length with
    | .positive .forward value => .ok value
    | .emptyOne => .error "chain size requires distinguishable generated positions"
    | .positive .counter _ => .error "chain size requires distinguishable generated positions"
theorem emptyRejected : squaredRadius [] =
 .error "chain conformation requires a finite common coordinate rank" := rfl
theorem zeroRankRejected (rest : List Point) : squaredRadius ([]::rest) =
 .error "chain conformation requires a finite common coordinate rank" := rfl
theorem acceptedPositive (points : List Point) (value : PositiveFraction)
 (_accepted : squaredRadius points = .ok value) : 0 < value.numerator := value.positive
theorem squareEmpty : square .emptyOne = .emptyOne := rfl
theorem squareOrientation (o : Orientation) (m : PositiveFraction) :
 square (.positive o m) = .positive .forward (SFT.Mathematics.ExactRatioRelations.compose m m) :=
 equalOrientationProduct o m m
theorem equalCoordinateSquare (x : Scalar) : square (subtract x x) = .emptyOne := by
 rw [subtractSelf]; rfl
theorem coordinateCentreFormula (points : List Point) (count : PolymerNumberAverage.Count) (i : Nat) :
 centre points count i = dividePositive (sum (points.map fun p=>coordinate p i))
 (PolymerNumberAverage.countFraction count) := rfl
def one : PositiveFraction := normalizePositive 1 1 (by decide) (by decide)
def three : PositiveFraction := normalizePositive 3 1 (by decide) (by decide)
def originalPoints : List Point := [[.positive .forward one],[.positive .forward three]]
theorem originalSquaredRadius : squaredRadius originalPoints = .ok one := rfl
end SFT.Chemistry.PolymerConformationSize
