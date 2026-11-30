import Std

namespace CollatzEditCover.ThirdRootRefresh

/-- One odd inverse step with the common power of two represented by a. -/
def Gap (a x y : Int) : Prop := a*x = 3*y + 1

/-- A common legal gap transports the third affine coordinate. -/
theorem third_gap {a u v u' v' : Int} (hu : Gap a u u') (hv : Gap a v v') :
    Gap a (2*v-u) (2*v'-u') := by
  unfold Gap at *
  rw [Int.mul_sub, ← Int.mul_assoc, Int.mul_comm a 2, Int.mul_assoc, hu, hv]
  omega

/-- This works along the actual physical segments, regardless of the gap size. -/
inductive CommonPath : List Int → Int → Int → Int → Int → Prop
  | nil (u v : Int) : CommonPath [] u v u v
  | cons {a u v u₁ v₁ u' v' : Int} {as : List Int} :
      Gap a u u₁ → Gap a v v₁ → CommonPath as u₁ v₁ u' v' →
      CommonPath (a :: as) u v u' v'

inductive SinglePath : List Int → Int → Int → Prop
  | nil (u : Int) : SinglePath [] u u
  | cons {a u u₁ u' : Int} {as : List Int} :
      Gap a u u₁ → SinglePath as u₁ u' → SinglePath (a :: as) u u'

theorem third_path {as : List Int} {u v u' v' : Int}
    (h : CommonPath as u v u' v') : SinglePath as (2*v-u) (2*v'-u') := by
  induction h with
  | nil => exact .nil _
  | cons hu hv _ ih => exact .cons (third_gap hu hv) ih

/-- An exact unit difference at the last common gap and divisibility of the
third coordinate force both remaining ordinary arms to be ternary units. -/
theorem both_units {u v : Int} (hDelta : (v-u)%3 ≠ 0) (hThird : (2*v-u)%3 = 0) :
    u%3 ≠ 0 ∧ v%3 ≠ 0 := by omega

/-- A discrete-logarithm congruence for the last gap gives the exact next
precision in quotient form, with a unit factor 1+3t. -/
theorem last_gap_precision {a u v u' v' p t : Int}
    (hu : Gap a u u') (hv : Gap a v v')
    (hc : a*(2*v-u) = 1 + 3*p + (3*(3*p))*t) :
    2*v'-u' = p*(1+3*t) := by
  have h := third_gap hu hv
  unfold Gap at h
  rw [Int.mul_add, Int.mul_one]
  have heq : (3*(3*p))*t = 3*(p*(3*t)) := by ac_rfl
  rw [heq] at hc
  omega

#print axioms third_path
#print axioms both_units
#print axioms last_gap_precision

end CollatzEditCover.ThirdRootRefresh
