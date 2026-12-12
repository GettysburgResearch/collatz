import CriticalRecords

/-!
Arithmetic behind the rigidity of affine maps over the ternary field.
The return argument uses the polynomial equations with denominators
cleared. The underlying field is only needed in the application.
-/
namespace AffineReturns

open Orbit12.Clocks

/-- A fixed-length competitor at the same trit depth with multiplier
at least 2^(-k) times the reference multiplier has a bounded slot
whenever its affine offset has the indicated bound. -/
theorem slots {u v : Word} {k : Nat} {L R : Int}
    (len : v.length = u.length + k) (wt_eq : wt u = wt v)
    (top : num v < 2^v.length * L)
    (stop : (2:Int)^u.length * L ≤ R * 3^wt u) :
    0 ≤ bucket v ∧ bucket v < R * 2^k := by
  apply bucket_range
  have q := Int.mul_le_mul_of_nonneg_left stop
    (Int.le_of_lt (Int.pow_pos (m := k) (by decide : (0:Int) < 2)))
  rw [len,Int.pow_add] at top
  rw [wt_eq] at q
  exact Int.lt_of_lt_of_le top (by grind)

/-- Only the parameters of the physical pair of returns are stored. -/
def den (u : Word) : Int := 2^u.length - 3^wt u

theorem den_ne {u : Word} (len : 0 < u.length) : den u ≠ 0 := by
  unfold den
  obtain ⟨d,h⟩ := three_odd (wt u)
  obtain ⟨n,e⟩ : ∃ n, u.length = n+1 := ⟨u.length-1,by omega⟩
  rw [e,Int.pow_succ]
  omega

open Lean.Grind
attribute [local instance] Semiring.natCast Ring.intCast

variable {K : Type} [CommRing K] {s b : K}

def RationalValue (x : K) : Prop := ∃ p q : Int, q ≠ 0 ∧ (q:K) * x = p

/-- A map z ↦ s z+b takes the fixed point of u to that of v
whenever it intertwines the two maps with identical multipliers. -/
def Return (s b : K) (u v : Word) : Prop :=
  (num u:K) * s + (den u:K) * b = num v

theorem rational {u v w z : Word} (hu : Return s b u v) (hw : Return s b w z)
    (diff : num u * den w ≠ num w * den u) :
    RationalValue s ∧ RationalValue b := by
  unfold Return at hu hw
  have nq : num u * den w - num w * den u ≠ 0 := by omega
  constructor
  · refine ⟨num v * den w - num z * den u, _, nq, ?_⟩
    have j := congrArg (fun x : K => x * den w) hu
    have k := congrArg (fun x : K => x * den u) hw
    grind
  · refine ⟨num z * num u - num v * num w, _, nq, ?_⟩
    have j := congrArg (fun x : K => x * num w) hu
    have k := congrArg (fun x : K => x * num u) hw
    grind

/-- If infinitely many nested returns all have the same starting
fixed point p/q, the address agrees with that rational to each
corresponding trit precision. Here y represents the terminal class
and the conclusion has its denominator cleared. -/
theorem same_point {u : Word} {p q y : Int}
    (terminal : (3:Int)^wt u ∣ 2^u.length * y - num u)
    (fixed : den u * p = q * num u) :
    (3:Int)^wt u ∣ q*y-p := by
  obtain ⟨a,ha⟩ := terminal
  unfold den at fixed
  apply cancel_power (k := u.length)
  exact ⟨q*a-p,by grind⟩

#print axioms slots
#print axioms den_ne
#print axioms rational
#print axioms same_point

end AffineReturns
