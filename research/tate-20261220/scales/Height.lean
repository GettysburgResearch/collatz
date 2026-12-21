import scales.Eliminate
import flux.Scales

/-! The nonzero replacement minor and the part of its valuation that
survives after division of all minors by a common factor. -/
open Matrix Finset ScaleCount
namespace MinorHeight

theorem oddCancel (u b : ℤ) (n : ℕ) (h : (2:ℤ)^n ∣ (2*u+1)*b) :
    (2:ℤ)^n ∣ b := by
  induction n generalizing b with
  | zero => simp
  | succ n ih =>
    have even : (2:ℤ) ∣ (2*u+1)*b := by
      simpa using dvd_trans (pow_dvd_pow 2 (by omega : 1 ≤ n+1)) h
    rw [add_mul, one_mul, mul_assoc] at even
    obtain ⟨c,rfl⟩ : (2:ℤ) ∣ b := by omega
    rw [pow_succ', mul_left_comm] at h
    have h' := (mul_dvd_mul_iff_left (by decide : (2:ℤ) ≠ 0)).mp h
    rw [pow_succ']
    exact mul_dvd_mul_left _ (ih _ h')

theorem survive {a b g p s : ℤ} (v gap : ℕ)
    (ord : OrderTwo a v) (big : (2:ℤ)^(v+gap) ∣ b)
    (ha : a = g*p) (hb : b = g*s) : (2:ℤ)^gap ∣ s := by
  have eq : a*s = b*p := by rw [ha,hb]; ring
  have dv := dvd_mul_of_dvd_left big p
  rw [← eq] at dv
  obtain ⟨u,rfl⟩ := ord
  rw [pow_add,mul_assoc] at dv
  exact oddCancel u s gap
    ((mul_dvd_mul_iff_left (by positivity : (2:ℤ)^v ≠ 0)).mp dv)

variable {k d : ℕ}

theorem replace (A : Matrix (Fin k) (Fin k) ℤ) (w : Fin k → ℤ)
    (ns : A.det ≠ 0) (nz : w ≠ 0) :
    ∃ i, (A.updateRow i w).det ≠ 0 := by
  by_contra! h
  have z : Aᵀ.cramer w = 0 := by ext i; rw [cramer_transpose_apply]; exact h i
  have e := Matrix.mulVec_cramer Aᵀ w
  rw [z,mulVec_zero,det_transpose] at e
  apply nz
  ext j
  have e' : 0 = A.det * w j := congrFun e j
  exact (mul_eq_zero.mp e'.symm).resolve_left ns

/-- A is a fixed minor. R lists all rows. Assume every replacement
by the sum has the indicated divisibility. The normalized signed
minors, including zeros, are supplied with their common factor g. -/
theorem height (A : Matrix (Fin k) (Fin k) ℤ)
    (R : Fin d → Fin k → ℤ) (g p B : ℤ) (s : Fin k → Fin d → ℤ)
    (v gap : ℕ) (ns : A.det ≠ 0) (nz : (∑ j, R j) ≠ 0)
    (ord : OrderTwo A.det v)
    (big : ∀ i, (2:ℤ)^(v+gap) ∣ (A.updateRow i (∑ j, R j)).det)
    (orig : A.det = g*p)
    (norm : ∀ i j, (A.updateRow i (R j)).det = g*s i j)
    (bound : ∀ i j, |s i j| ≤ B) : (2:ℤ)^gap ≤ d*B := by
  obtain ⟨i,hi⟩ := replace A _ ns nz
  have eq : (A.updateRow i (∑ j, R j)).det = g * ∑ j, s i j := by
    rw [← cramer_transpose_apply, map_sum,Finset.sum_apply,mul_sum]
    exact sum_congr rfl fun j _ => by rw [cramer_transpose_apply, norm]
  have div := survive v gap ord (big i) orig eq
  have ne : ∑ j, s i j ≠ 0 := by
    intro e
    rw [e,mul_zero] at eq
    contradiction
  calc
    _ ≤ |∑ j, s i j| := Int.le_of_dvd (abs_pos.mpr ne) (by
      rcases abs_choice (∑ j, s i j) with e|e <;> rw [e] <;> simpa using div)
    _ ≤ ∑ j, |s i j| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ _j : Fin d, B := sum_le_sum (fun j _ => bound i j)
    _ = _ := by simp

#print axioms height
end MinorHeight
