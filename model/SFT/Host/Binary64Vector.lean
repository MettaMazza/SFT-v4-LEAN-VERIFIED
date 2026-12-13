import SFT.Host.Binary64Scalar

namespace SFT.Host.Binary64
set_option genInjectivity false in
structure Vector where
  x : Scalar
  y : Scalar
  z : Scalar

namespace Vector
def add (a b : Vector) : Vector := ⟨a.x+b.x,a.y+b.y,a.z+b.z⟩
def sub (a b : Vector) : Vector := ⟨a.x-b.x,a.y-b.y,a.z-b.z⟩
def scale (s : Scalar) (a : Vector) : Vector := ⟨s*a.x,s*a.y,s*a.z⟩
def dot (a b : Vector) : Scalar := (a.x*b.x+a.y*b.y)+a.z*b.z
def norm (a : Vector) : Scalar := (dot a a).sqrt
def cross (a b : Vector) : Vector :=
  ⟨a.y*b.z-a.z*b.y,a.z*b.x-a.x*b.z,a.x*b.y-a.y*b.x⟩
def normalize (a : Vector) : Vector :=
  let l := a.norm
  if l == 0 then ⟨0,0,0⟩ else ⟨a.x/l,a.y/l,a.z/l⟩
def distance (a b : Vector) : Scalar := (a.sub b).norm
end Vector
end SFT.Host.Binary64
