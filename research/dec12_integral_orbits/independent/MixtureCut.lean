import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Int.ModEq

/-!
Finite parts of MIXTURES.md and SUMSETS.md.
The asymptotic entropy, additive cardinality and limiting arguments remain written.
-/

namespace IntegralOrbits.MixtureCut

def shortcut (z : ℤ) := if z % 2 = 0 then z/2 else (3*z+1)/2

/-- A positive target admits at most three distinct two-tick predecessors.
The same assertion holds without a sign restriction. -/
theorem two_ticks (z w u v : ℤ)
    (a : shortcut (shortcut w) = shortcut (shortcut z))
    (b : shortcut (shortcut u) = shortcut (shortcut z))
    (c : shortcut (shortcut v) = shortcut (shortcut z)) :
    z = w ∨ z = u ∨ z = v ∨ w = u ∨ w = v ∨ u = v := by
  have pre (x y : ℤ) (h : shortcut (shortcut x) = y) :
      x = 4*y ∨ 3*x+1 = 4*y ∨ 3*x+2 = 4*y ∨ 9*x+5 = 4*y := by
    unfold shortcut at h
    split_ifs at h <;> omega
  have hz := pre z _ rfl
  have hw := pre w _ a
  have hu := pre u _ b
  have hv := pre v _ c
  omega

/-- Equality in the two entropy inequalities at or above the benchmark.
Here t is the slope of the common affine majorant in CONTACTS. -/
theorem equality {F : Type*} [Field F] [LinearOrder F] [IsStrictOrderedRing F]
    (E A B v g t θ d u h e : F)
    (hE : A ≤ E) (hv : 0 < v) (hd : 0 ≤ d)
    (hk : 0 < 1-g*θ) (hu : θ-d ≤ u)
    (hb : 0 < t-v*(g*E+B)) (hc : t-v*(g*E+B) < B)
    (h₁ : E+B*d ≤ h) (h₂ : E*(1-g*u) ≤ e+B*(u-θ))
    (major : h+v*e+t*(u-θ) ≤ A+v*(1-g*θ)*A) :
    E = A ∧ d = 0 ∧ u = θ ∧ h = A ∧ e = (1-g*θ)*A := by
  have comb : (1+v*(1-g*θ))*(E-A) + (B-(t-v*(g*E+B)))*d +
      (t-v*(g*E+B))*(u+d-θ) ≤ 0 := by
    linarith only [h₁, mul_le_mul_of_nonneg_left h₂ hv.le, major]
  have hk' : 0 < 1+v*(1-g*θ) := by
    have := mul_pos hv hk
    linarith
  have hu' : 0 ≤ u+d-θ := by linarith
  have hc' := sub_pos.mpr hc
  have e₁ := mul_nonneg hk'.le (sub_nonneg.mpr hE)
  have e₂ := mul_nonneg hc'.le hd
  have e₃ := mul_nonneg hb.le hu'
  have eq : E = A := by
    by_contra hne
    have ht := mul_pos hk' (sub_pos.mpr (lt_of_le_of_ne hE (Ne.symm hne)))
    linarith only [ht, comb, e₂, e₃]
  have dz : d = 0 := by
    by_contra hne
    have ht := mul_pos hc' (lt_of_le_of_ne hd (Ne.symm hne))
    linarith only [ht, comb, e₁, e₃]
  have eq' : u = θ := by
    by_contra hne
    have ht := mul_pos hb (show 0 < u+d-θ by rcases lt_or_gt_of_ne hne <;> linarith)
    linarith only [ht, comb, e₁, e₂]
  subst E d u
  have he : e = (1-g*θ)*A := by
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt|hgt
    · linarith only [hlt,h₂]
    · linarith only [mul_lt_mul_of_pos_left hgt hv,major,h₁]
  rw [he] at major
  exact ⟨rfl,rfl,rfl, by linarith only [major,h₁], he⟩

/-- A physical word beginning at x and ending at y. -/
inductive Segment : ℤ → ℤ → ℕ → ℕ → ℤ → Prop where
  | stop (x) : Segment x x 0 0 0
  | even {x y n j d} : x % 2 = 0 → Segment (shortcut x) y n j d →
      Segment x y (n+1) j (2*d)
  | odd {x y n j d} : x % 2 ≠ 0 → Segment (shortcut x) y n j d →
      Segment x y (n+1) (j+1) (3^j+2*d)

lemma affine {x y d : ℤ} {n j : ℕ} (h : Segment x y n j d) :
    2^n*y = 3^j*x + d := by
  induction h with
  | stop => simp
  | @even x _ _ j _ par _ ih =>
    have hx : 2*shortcut x = x := by simp [shortcut,par]; omega
    rw [pow_succ, mul_right_comm, ih]
    linarith only [congrArg (fun z => (3:ℤ)^j*z) hx]
  | @odd x _ _ j _ par _ ih =>
    have hx : 2*shortcut x = 3*x+1 := by simp [shortcut,par]; omega
    rw [pow_succ, mul_right_comm, ih, pow_succ 3]
    linarith only [congrArg (fun z => (3:ℤ)^j*z) hx]

/-- The two carries add to the intermediate state. Its trit class is
the one prescribed by the physical prefix. No positivity of S is needed. -/
theorem carries {x r y a b : ℤ} {i j k l : ℕ}
    (first : Segment x r i j a) (last : Segment r y k l b)
    (z h : ℤ) (split : y = z + 3^l*h) :
    ∃ S : ℤ, 3^l*S = 2^k*z-b ∧ S + 2^k*h = r ∧
      2^i*(S + 2^k*h) ≡ a [ZMOD (3:ℤ)^j] := by
  refine ⟨r-2^k*h, ?_, by ring, ?_⟩
  · have hz := affine last
    rw [split] at hz
    linarith only [hz]
  · rw [sub_add_cancel, affine first]
    rw [Int.modEq_iff_dvd]
    exact ⟨-x, by ring⟩

/-- In the tree growth argument, a chain of consecutive child hulls
covers the parent when all jumps fit within the preceding hull. -/
theorem hull (lo hi : ℕ → ℤ) (n : ℕ)
    (step : ∀ i < n, lo (i+1) ≤ hi i+1)
    (x : ℤ) (left : lo 0 ≤ x) (right : x ≤ hi n) :
    ∃ i ≤ n, lo i ≤ x ∧ x ≤ hi i := by
  induction n with
  | zero => exact ⟨0, le_rfl, left, right⟩
  | succ n ih =>
    by_cases hx : x ≤ hi n
    · obtain ⟨i, h, ht⟩ := ih (fun j hj => step j (by omega)) hx
      exact ⟨i, by omega, ht⟩
    · have := step n (by omega)
      exact ⟨n+1, le_rfl, by omega, right⟩

#print axioms two_ticks
#print axioms equality
#print axioms carries
#print axioms hull

end IntegralOrbits.MixtureCut
