import Std

/-! Local table in SEAM.md. Each row carries four dyadic tags,
    the winding on departure, and the signed label sum on entry. -/
namespace Direct63.Seam

structure Row where
  a : Nat
  b : Nat
  c : Nat
  d : Nat
  winding : Nat
  signed : Int

def checkEdge (r s : Row) : Bool :=
  decide (
    2^r.winding * s.a ≥ 2*r.a ∧
    2^r.winding * s.b ≥ 2*r.b ∧
    2^r.winding * s.c ≥ 2*r.c ∧
    2^r.winding * s.d ≥ 2*r.d ∧
    (2:Int)^r.winding * s.signed =
       3*r.signed + r.a - r.b - r.c + r.d)

def path : List Row :=
  [⟨4,4,4,4,2,0⟩, ⟨4,2,2,4,1,0⟩, ⟨4,4,2,4,2,2⟩,
   ⟨2,4,4,4,2,2⟩, ⟨1,2,4,2,1,1⟩, ⟨4,4,4,4,2,0⟩, ⟨4,4,4,4,1,0⟩]

theorem table_ok :
    (List.zipWith checkEdge path path.tail).all id = true ∧
    2^6 < 3^4 ∧ 3^4 < 2^7 ∧ 2^4 < 3^3 ∧ 3^3 < 2^5 ∧
    2^3 < 3^2 ∧ 3^2 < 2^4 ∧ 2 < 3 ∧ 3 < 2^2 := by
  decide +kernel

end Direct63.Seam
#print axioms Direct63.Seam.table_ok
