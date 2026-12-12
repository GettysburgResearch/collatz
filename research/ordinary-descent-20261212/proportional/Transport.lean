import Mathlib.Data.Int.ModEq
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
Finite arithmetic for the short descriptions in FREQUENCIES.
An edge carries the count increment k, an outgoing modulus D and a
signed carry z. A whole black run can be condensed to one edge with
zero carry. The statement about a finite set of exceptional lines from
the p-adic Subspace Theorem is an external input.
-/
namespace OrdinaryDescent.Transport

theorem short_dvd {x D : ℤ} (hd : D ∣ x) (hs : x.natAbs < D.natAbs) :
    x = 0 := by
  by_contra h
  exact hs.not_ge (Nat.le_of_dvd (Int.natAbs_pos.mpr h)
    (Int.natAbs_dvd_natAbs.mpr hd))

/-- Adjacent black vertices in four-bit time have zero carry. -/
theorem black_step {k : ℕ} {r s D : ℤ} (hk : k ≤ 4)
    (hD : D ≠ 0)
    (hr : 4096 * r.natAbs ≤ 16 * D.natAbs)
    (hs : 4096 * s.natAbs ≤ D.natAbs)
    (hc : r ≡ 3^k * s [ZMOD D]) :
    r = 3^k * s := by
  apply sub_eq_zero.mp
  apply short_dvd (Int.modEq_iff_dvd.mp hc.symm)
  have h := Int.natAbs_sub_le r (3^k * s)
  rw [Int.natAbs_mul, Int.natAbs_pow, show (3:ℤ).natAbs = 3 by decide] at h
  have hu : 3 ^ k * s.natAbs ≤ 81 * s.natAbs :=
    Nat.mul_le_mul_right _ (Nat.pow_le_pow_right (by decide : 0 < 3) hk)
  have := Int.natAbs_pos.mpr hD
  omega

structure Edge where
  k : ℕ
  D : ℤ
  z : ℤ

def total : List Edge → ℕ
  | [] => 0
  | e :: es => e.k + total es

inductive Reads : List Edge → ℤ → ℤ → Prop
  | nil (r : ℤ) : Reads [] r r
  | step {e : Edge} {es : List Edge} {r s t : ℤ}
      (h : 3^e.k * s - r = e.z * e.D)
      (tail : Reads es s t) : Reads (e :: es) r t

theorem compress {es : List Edge} {r s : ℤ} (path : Reads es r s)
    (quiet : ∀ e ∈ es, e.z = 0) :
    r = 3 ^ total es * s := by
  induction path with
  | nil => simp [total]
  | @step e es r t s h _ ih =>
    rw [quiet e (by simp), zero_mul] at h
    rw [← sub_eq_zero.mp h, ih (fun f hf => quiet f (by simp [hf])),
      total, pow_add, mul_assoc]

/-- Two paths need not use the same letters inside a piece. -/
theorem diff {es : List Edge} {r r' s s' : ℤ}
    (path : Reads es r s) (other : Reads es r' s') :
    r-r' = 3 ^ total es * (s-s') := by
  induction path generalizing r' with
  | nil => cases other; simp [total]
  | @step e es r t s h _ ih =>
    cases other with
    | @step _ _ _ u _ h' tail =>
      have aux := ih tail
      rw [total, pow_add, mul_assoc, ← aux]
      linear_combination h' - h

def X (p : ℤ) (a : ℕ) (r r' : ℤ) := p * 3^a * (r-r')

theorem end_dvd {es : List Edge} {r r' s s' : ℤ}
    (path : Reads es r s) (other : Reads es r' s') (p : ℤ) (a : ℕ) :
    (3:ℤ) ^ (a + total es) ∣ X p a r r' := by
  refine ⟨p * (s-s'), ?_⟩
  rw [X, diff path other, pow_add]
  ring

theorem source_dvd {p r r' b b' : ℤ} {a d : ℕ}
    (left : b ≡ p * 3^a * r [ZMOD 2^d])
    (right : b' ≡ p * 3^a * r' [ZMOD 2^d]) :
    (2:ℤ)^d ∣ X p a r r' - (b-b') := by
  rw [X, mul_sub]
  exact Int.modEq_iff_dvd.mp (left.sub right)

/-- Archimedean size bound on the first coordinate. -/
theorem size {p r r' : ℤ} {d : ℕ} (a : ℕ)
    (h : 2*r.natAbs ≤ 2^d) (h' : 2*r'.natAbs ≤ 2^d) :
    (X p a r r').natAbs ≤ p.natAbs * 3^a * 2^d := by
  have hsub := Int.natAbs_sub_le r r'
  simp only [X, Int.natAbs_mul, Int.natAbs_pow,
    show (3:ℤ).natAbs = 3 by decide]
  exact Nat.mul_le_mul_left _ (by omega)

/-- Finite replacement for taking a limit off the diagonal.
B bounds the second coefficient of any exceptional line in integral form. -/
theorem same_on_line {x e : ℤ} {L d B : ℕ}
    (hd : (2:ℤ)^d ∣ x-e) (ht : (3:ℤ)^L ∣ x)
    (hs : e.natAbs < 2^d) (hm : B * e.natAbs < 3^L)
    (line : ∃ u v : ℤ, (u ≠ 0 ∨ v ≠ 0) ∧ v.natAbs ≤ B ∧
      u*x + v*(x-e) = 0) : e = 0 := by
  by_cases hx : x = 0
  · rw [hx, zero_sub, dvd_neg] at hd
    apply short_dvd hd
    simpa only [Int.natAbs_pow, show (2:ℤ).natAbs = 2 by decide] using hs
  obtain ⟨u,v,nz,hv,h⟩ := line
  have eq : v*e = (u+v)*x := by linear_combination -h
  have hdiv : (3:ℤ)^L ∣ v*e := eq.symm ▸ dvd_mul_of_dvd_right ht (u+v)
  have z : v*e = 0 := by
    apply short_dvd hdiv
    rw [Int.natAbs_mul, Int.natAbs_pow, show (3:ℤ).natAbs = 3 by decide]
    exact lt_of_le_of_lt (Nat.mul_le_mul_right _ hv) hm
  rcases mul_eq_zero.mp z with zz|zz
  · rw [zz, zero_mul, add_zero] at h
    have hu := (mul_eq_zero.mp h).resolve_right hx
    exact False.elim (nz.elim (fun ne => ne hu) (fun ne => ne zz))
  · exact zz

theorem identify {es : List Edge} {r r' s s' b b' p : ℤ} {a d B : ℕ}
    (path : Reads es r s) (other : Reads es r' s')
    (left : b ≡ p * 3^a * r [ZMOD 2^d])
    (right : b' ≡ p * 3^a * r' [ZMOD 2^d])
    (hs : (b-b').natAbs < 2^d)
    (hm : B * (b-b').natAbs < 3^(a+total es))
    (line : b ≠ b' → ∃ u v : ℤ, (u ≠ 0 ∨ v ≠ 0) ∧ v.natAbs ≤ B ∧
      u * X p a r r' + v * (X p a r r' - (b-b')) = 0) :
    b = b' := by
  by_contra h
  exact h (sub_eq_zero.mp (same_on_line (source_dvd left right)
    (end_dvd path other p a) hs hm (line h)))

#print axioms black_step
#print axioms compress
#print axioms diff
#print axioms end_dvd
#print axioms source_dvd
#print axioms size
#print axioms same_on_line
#print axioms identify
end OrdinaryDescent.Transport
