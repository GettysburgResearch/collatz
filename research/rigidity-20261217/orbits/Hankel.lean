import Mathlib.LinearAlgebra.Matrix.ToLinearEquiv
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith

/-!
Arithmetic and algebraic parts of the natural boundary argument.

For real profiles of the form y(k) = a^k B^u(k), with positive integer
base B and integer exponents, every nonzero leading Hankel determinant
is at least the least unsigned Leibniz monomial in magnitude.
A strict upper bound below all those monomials, at every large order,
implies a single recurrence at every date. The estimates from complex
analysis are separate inputs.
-/

open Matrix Finset

namespace HankelRigidity

noncomputable def H (y : ℕ → ℝ) (n : ℕ) : Matrix (Fin n) (Fin n) ℝ :=
  Matrix.of fun i j => y (i.val + j.val)

theorem product_zpow {n : ℕ} {B : ℝ} (hB : B ≠ 0)
    (u : Fin n → ℤ) (s : Finset (Fin n)) :
    (∏ i ∈ s, B ^ u i) = B ^ ∑ i ∈ s, u i := by
  induction s using Finset.induction_on with
  | empty => simp
  | @insert i s hi ih =>
    rw [prod_insert hi, sum_insert hi, ih, zpow_add₀ hB]

def cost {n : ℕ} (u : ℕ → ℤ) (σ : Equiv.Perm (Fin n)) : ℤ :=
  ∑ i, u ((σ i).val + i.val)

theorem monomial {n : ℕ} {y : ℕ → ℝ} {a B : ℝ} {u : ℕ → ℤ}
    (hB : B ≠ 0) (hy : ∀ i, y i = a^i * B^(u i))
    (σ : Equiv.Perm (Fin n)) :
    (∏ i, H y n (σ i) i) =
      a^((∑ i : Fin n, i.val) + ∑ i : Fin n, i.val) * B^cost u σ := by
  simp only [H, Matrix.of_apply, hy]
  rw [prod_mul_distrib, prod_pow_eq_pow_sum, product_zpow hB, sum_add_distrib,
      Equiv.sum_comp σ (fun i : Fin n => i.val)]
  rfl

theorem multiple {n : ℕ} {y : ℕ → ℝ} {a : ℝ} {B : ℕ} {u : ℕ → ℤ}
    (hB : 0 < B) (hy : ∀ i, y i = a^i * (B : ℝ)^(u i)) :
    ∃ σ : Equiv.Perm (Fin n), ∃ m : ℤ,
        (H y n).det = (∏ i, H y n (σ i) i) * (m : ℝ) := by
  classical
  have hn : (B : ℝ) ≠ 0 := by positivity
  obtain ⟨σ, _, hmin⟩ := exists_min_image (univ : Finset (Equiv.Perm (Fin n)))
    (cost u) univ_nonempty
  let d (τ : Equiv.Perm (Fin n)) := (cost u τ - cost u σ).toNat
  refine ⟨σ, ∑ τ : Equiv.Perm (Fin n), (Equiv.Perm.sign τ : ℤ) * (B : ℤ)^d τ, ?_⟩
  rw [det_apply', Int.cast_sum, mul_sum]
  apply sum_congr rfl
  intro τ hτ
  have hc : cost u τ = cost u σ + (d τ : ℤ) := by
    dsimp [d]
    rw [Int.toNat_of_nonneg (sub_nonneg.mpr (hmin τ hτ))]
    omega
  rw [monomial hn hy τ, monomial hn hy σ, hc, zpow_add₀ hn, zpow_natCast,
      Int.cast_mul, Int.cast_pow, Int.cast_natCast]
  ac_rfl

theorem small_det {n : ℕ} {y : ℕ → ℝ} {a : ℝ} {B : ℕ} {u : ℕ → ℤ}
    (hB : 0 < B) (hy : ∀ i, y i = a^i * (B : ℝ)^(u i))
    {d : ℝ} (hd : 0 ≤ d)
    (low : ∀ i < 2*n, d ≤ y i)
    (high : |(H y n).det| < d^n) :
    (H y n).det = 0 := by
  obtain ⟨σ, m, hm⟩ := multiple (n := n) hB hy
  by_cases he : m = 0
  · simp [hm, he]
  have ho : (1 : ℝ) ≤ |(m : ℝ)| := by
    rw [← Int.cast_abs]
    exact_mod_cast Int.one_le_abs he
  have hp : d^n ≤ ∏ i, H y n (σ i) i := by
    have hi : (∏ _i : Fin n, d) ≤ ∏ i, H y n (σ i) i := by
      apply prod_le_prod (fun _ _ => hd)
      intro i _
      exact low _ (by have := (σ i).isLt; omega)
    simpa using hi
  exfalso
  apply (not_le.mpr high)
  rw [hm, abs_mul]
  exact hp.trans ((le_abs_self _).trans (le_mul_of_one_le_right (abs_nonneg _) ho))

end HankelRigidity

namespace HankelRigidity

noncomputable def applyRow (y : ℕ → ℝ) {n : ℕ} (v : Fin n → ℝ) (t : ℕ) : ℝ :=
  ∑ i, y (t+i.val) * v i

/-- A vector with last occupied index d annihilating its first n translates. -/
def Witness (y : ℕ → ℝ) (n d : ℕ) : Prop :=
  ∃ v : Fin n → ℝ, ∃ j : Fin n, j.val = d ∧ v j ≠ 0 ∧
    (∀ i : Fin n, v i ≠ 0 → i.val ≤ d) ∧ (∀ t < n, applyRow y v t = 0)

theorem witnesses (y : ℕ → ℝ) (n : ℕ) (hs : (H y n).det = 0) :
    ∃ d, Witness y n d := by
  classical
  obtain ⟨v, hv, hz⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hs
  let s := (univ : Finset (Fin n)).filter (fun j => v j ≠ 0)
  have hne : s.Nonempty := by
    by_contra h
    apply hv
    funext j
    by_contra h'
    exact h ⟨j, mem_filter.mpr ⟨mem_univ _, h'⟩⟩
  obtain ⟨i, hi, hmax⟩ := exists_max_image s (fun j => j.val) hne
  refine ⟨i.val, v, i, rfl, (mem_filter.mp hi).2, ?_, ?_⟩
  · intro j hj
    exact hmax j (mem_filter.mpr ⟨mem_univ _, hj⟩)
  · intro t ht
    exact congrFun hz ⟨t, ht⟩

theorem commute (y : ℕ → ℝ) {n m : ℕ} (v : Fin n → ℝ) (w : Fin m → ℝ)
    (t : ℕ) :
    (∑ j, applyRow y v (t+j.val) * w j) =
    (∑ i, applyRow y w (t+i.val) * v i) := by
  simp only [applyRow, sum_mul]
  rw [sum_comm]
  apply sum_congr rfl
  intro i _
  apply sum_congr rfl
  intro j _
  rw [Nat.add_right_comm, mul_right_comm]

/-- A least-degree null vector among all sufficiently large square
Hankel sections annihilates the entire sequence. -/
theorem recurrence {y : ℕ → ℝ} {N : ℕ}
    (hs : ∀ n ≥ N, (H y n).det = 0) :
    ∃ (n : ℕ) (v : Fin n → ℝ), v ≠ 0 ∧ ∀ t, applyRow y v t = 0 := by
  classical
  have hw : ∃ d, ∃ n ≥ N, Witness y n d := by
    obtain ⟨d, hd⟩ := witnesses y N (hs N le_rfl)
    exact ⟨d, N, le_rfl, hd⟩
  let d := Nat.find hw
  obtain ⟨n, hn, v, i, hi, hvi, hsupp, hrow⟩ := Nat.find_spec hw
  change i.val = d at hi
  change ∀ j : Fin n, v j ≠ 0 → j.val ≤ d at hsupp
  refine ⟨n, v, fun e => hvi (by rw [e]; rfl), ?_⟩
  intro t
  induction t using Nat.strong_induction_on with
  | h t ih =>
    by_cases ht : t < n
    · exact hrow t ht
    have hN : t+1 ≥ N := by omega
    obtain ⟨e, he⟩ := witnesses y (t+1) (hs (t+1) hN)
    have hde : d ≤ e := Nat.find_min' hw ⟨t+1, hN, he⟩
    obtain ⟨w, j, hj, hwj, hwsupp, hwrow⟩ := he
    have he' : e ≤ t := by omega
    have heq := commute y v w (t-e)
    have hr : (∑ k, applyRow y w (t-e+k.val) * v k) = 0 := by
      apply sum_eq_zero
      intro k _
      by_cases hk : v k = 0
      · rw [hk, mul_zero]
      have hkd := hsupp k hk
      rw [hwrow _ (by omega), zero_mul]
    rw [hr, sum_eq_single j] at heq
    · rw [show t-e+j.val = t by omega] at heq
      exact (mul_eq_zero.mp heq).resolve_right hwj
    · intro k _ hkj
      by_cases hk : w k = 0
      · rw [hk, mul_zero]
      have hke := hwsupp k hk
      have hne : k.val ≠ j.val := fun h => hkj (Fin.ext h)
      rw [ih _ (by omega), zero_mul]
    · exact fun h => False.elim (h (mem_univ _))

theorem from_bounds {y : ℕ → ℝ} {a : ℝ} {B : ℕ} {u : ℕ → ℤ}
    (hB : 0 < B) (hy : ∀ i, y i = a^i * (B : ℝ)^(u i)) {N : ℕ}
    (h : ∀ n ≥ N, ∃ d : ℝ, 0 ≤ d ∧ (∀ i < 2*n, d ≤ y i) ∧
      |(H y n).det| < d^n) :
    ∃ (n : ℕ) (v : Fin n → ℝ), v ≠ 0 ∧ ∀ t, applyRow y v t = 0 := by
  apply recurrence (N := N)
  intro n hn
  obtain ⟨d, hd, hl, hu⟩ := h n hn
  exact small_det hB hy hd hl hu

#print axioms from_bounds

end HankelRigidity

namespace HankelRigidity

/-- Uniform bounds on the logarithms, with slope as small as desired. -/
def Slow (y : ℕ → ℝ) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ C : ℝ, ∀ i : ℕ, |Real.log (y i)| ≤ C + ε * i

theorem geometric_tail {y : ℕ → ℝ} (hy : ∀ i, 0 < y i)
    {A : Finset ℝ} (ha : ∀ i, y (i+1) / y i ∈ A)
    {n : ℕ} {v : Fin n → ℝ} (hv : v ≠ 0) (hr : ∀ t, applyRow y v t = 0) :
    ∃ (s p : ℕ) (L : ℝ), 0 < p ∧ 0 < L ∧
        ∀ k, y (s+p+k) = L * y (s+k) := by
  classical
  let w : ℕ → Fin n → ↥A :=
    fun t i => ⟨y (t+i.val+1) / y (t+i.val), ha _⟩
  have he : ∃ s t, s < t ∧ w s = w t := by
    obtain ⟨s,t,hst,h⟩ := Finite.exists_ne_map_eq_of_infinite w
    rcases hst.lt_or_gt with hst' | hst'
    · exact ⟨s,t,hst',h⟩
    · exact ⟨t,s,hst',h.symm⟩
  obtain ⟨s, t, hst, hw⟩ := he
  let L := y t / y s
  refine ⟨s,t-s,L,by omega,div_pos (hy t) (hy s),?_⟩
  rw [show s+(t-s) = t by omega]
  let S := univ.filter (fun i => v i ≠ 0)
  have hne : S.Nonempty := by
    by_contra h
    apply hv
    funext j
    by_contra h'
    exact h ⟨j, mem_filter.mpr ⟨mem_univ _, h'⟩⟩
  obtain ⟨j, hj, hmax⟩ := exists_max_image S (fun i => i.val) hne
  have hvj := (mem_filter.mp hj).2
  have hinit : ∀ k ≤ n, y (t+k) = L * y (s+k) := by
    intro k hk
    induction k with
    | zero =>
      simpa only [Nat.add_zero, L] using (div_mul_cancel₀ (y t) (hy s).ne').symm
    | succ k ih =>
      have hh : y (s+k+1) / y (s+k) = y (t+k+1) / y (t+k) :=
        congrArg Subtype.val (congrFun hw ⟨k, by omega⟩)
      have hm := (div_eq_div_iff (hy _).ne' (hy _).ne').mp hh
      rw [ih (by omega)] at hm
      rw [← Nat.add_assoc, ← Nat.add_assoc]
      apply mul_right_cancel₀ (hy (s+k)).ne'
      rw [← hm]
      ac_rfl
  intro k
  induction k using Nat.strong_induction_on with
  | h k ih =>
    by_cases hkn : k ≤ n
    · exact hinit k hkn
    let b := k-j.val
    have hb : b + j.val = k := by unfold b; omega
    have e : applyRow y v (t+b) - L * applyRow y v (s+b) = 0 := by
      rw [hr, hr, mul_zero, sub_zero]
    unfold applyRow at e
    rw [mul_sum, ← sum_sub_distrib] at e
    rw [sum_eq_single_of_mem j (mem_univ _)] at e
    · rw [Nat.add_assoc, Nat.add_assoc, hb, ← mul_assoc, ← sub_mul] at e
      exact sub_eq_zero.mp ((mul_eq_zero.mp e).resolve_right hvj)
    · intro i _ hij
      by_cases hvi : v i = 0
      · simp [hvi]
      have hle := hmax i (mem_filter.mpr ⟨mem_univ _, hvi⟩)
      have hne' : i.val ≠ j.val := fun he => hij (Fin.ext he)
      rw [Nat.add_assoc, Nat.add_assoc, ih (b+i.val) (by omega), mul_assoc, sub_self]

theorem unit_ratio {y : ℕ → ℝ} (hy : ∀ i, 0 < y i) (hs : Slow y)
    {s p : ℕ} {L : ℝ} (hp : 0 < p) (hL : 0 < L)
    (hg : ∀ k, y (s+p+k) = L * y (s+k)) : L = 1 := by
  have step : ∀ k : ℕ, Real.log (y (s+k*p)) = k * Real.log L + Real.log (y s) := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
      rw [Nat.succ_mul, show s+(k*p+p) = s+p+k*p by omega, hg,
          Real.log_mul hL.ne' (hy _).ne', ih, Nat.cast_succ]
      ring
  have hl : Real.log L = 0 := by
    by_contra h
    have hl' := abs_pos.mpr h
    let ε := |Real.log L|/(2*p : ℝ)
    have hε : 0 < ε := by unfold ε; positivity
    have eps_id : ε * p = |Real.log L|/2 := by
      have hp' : (p : ℝ) ≠ 0 := by positivity
      unfold ε
      rw [div_mul_eq_div_div, div_mul_cancel₀ _ hp']
    obtain ⟨C, hC⟩ := hs ε hε
    obtain ⟨k, hk⟩ := exists_nat_gt ((C + ε*s + |Real.log (y s)|)/(|Real.log L|/2))
    have hbig := (div_lt_iff₀ (half_pos hl')).mp hk
    have hc := hC (s+k*p)
    rw [step, Nat.cast_add, Nat.cast_mul, mul_add ε, mul_left_comm ε, eps_id] at hc
    have hu := abs_sub_le (k * Real.log L + Real.log (y s)) 0 (Real.log (y s))
    rw [add_sub_cancel_right, sub_zero, zero_sub, abs_neg, abs_mul,
        abs_of_nonneg (Nat.cast_nonneg k)] at hu
    linarith
  simpa [Real.exp_log hL] using congrArg Real.exp hl

end HankelRigidity

namespace HankelRigidity

/-- The analytic estimates are the sublinear logarithm and the
quadratic exponential determinant bound. -/
theorem profile_periodic {y : ℕ → ℝ} {a : ℝ} {B : ℕ} {u : ℕ → ℤ}
    (hB : 0 < B) (hy : ∀ i, y i = a^i * (B : ℝ)^(u i))
    (hp : ∀ i, 0 < y i) {A : Finset ℝ} (ha : ∀ i, y (i+1) / y i ∈ A)
    (hs : Slow y) {N : ℕ} {c : ℝ} (hc : 0 < c)
    (hh : ∀ n ≥ N, |(H y n).det| ≤ Real.exp (-c * n^2)) :
    ∃ (s p : ℕ), 0 < p ∧ ∀ k, y (s+p+k) = y (s+k) := by
  obtain ⟨C, hC⟩ := hs (c/4) (by positivity)
  obtain ⟨K,hK⟩ := exists_nat_gt (C / (c/2))
  have hk := (div_lt_iff₀ (half_pos hc)).mp hK
  have hx : ∀ n ≥ max N (K+1), ∃ d : ℝ, 0 ≤ d ∧ (∀ i < 2*n, d ≤ y i) ∧
      |(H y n).det| < d^n := by
    intro n hn
    have hkn : K < n := by omega
    have hn' : (K : ℝ) < n := by exact_mod_cast hkn
    have hcn := mul_lt_mul_of_pos_right hn' (half_pos hc)
    have hnp : 0 < (n : ℝ) := by exact_mod_cast (show 0 < n by omega)
    refine ⟨Real.exp (-(C + c/2*n)), Real.exp_nonneg _, ?_, ?_⟩
    · intro i hi
      have hi' : (i : ℝ) < 2*n := by exact_mod_cast hi
      have hb := mul_lt_mul_of_pos_left hi' hc
      have hl := (abs_le.mp (hC i)).1
      calc
        _ ≤ Real.exp (Real.log (y i)) := Real.exp_le_exp.mpr (by linarith)
        _ = _ := Real.exp_log (hp _)
    · rw [← Real.exp_nat_mul]
      apply lt_of_le_of_lt (hh n (by omega))
      apply Real.exp_lt_exp.mpr
      have hb := mul_lt_mul_of_pos_left (hk.trans hcn) hnp
      linarith
  obtain ⟨_, _, hv, hr⟩ := from_bounds hB hy hx
  obtain ⟨s,p,L,hp',hL,hg⟩ := geometric_tail hp ha hv hr
  rw [unit_ratio hp hs hp' hL hg] at hg
  exact ⟨s,p,hp',fun k => by simpa using hg k⟩

#print axioms profile_periodic

end HankelRigidity

namespace HankelRigidity

theorem no_shortcut_gap {y : ℕ → ℝ} {u : ℕ → ℤ}
    (hy : ∀ i, y i = ((1:ℝ)/2)^i * (3 : ℝ)^(u i))
    (hu : ∀ i, u (i+1) = u i ∨ u (i+1) = u i + 1) (hs : Slow y)
    {N : ℕ} {c : ℝ} (hc : 0 < c)
    (hh : ∀ n ≥ N, |(H y n).det| ≤ Real.exp (-c * n^2)) : False := by
  classical
  have hp : ∀ i, 0 < y i := by intro i; rw [hy]; positivity
  have ht : ∀ i, 2 * y (i+1) = y i ∨ 2 * y (i+1) = 3 * y i := by
    intro i
    rw [hy (i+1), hy i, pow_succ]
    rcases hu i with h | h
    · left
      rw [h]
      ring
    · right
      rw [h, zpow_add₀ (by norm_num : (3:ℝ) ≠ 0), zpow_one]
      ring
  have ha : ∀ i, y (i+1) / y i ∈ ({1/2,3/2} : Finset ℝ) := by
    intro i
    rw [mem_insert, mem_singleton, div_eq_iff (hp _).ne', div_eq_iff (hp _).ne']
    rcases ht i with h | h
    · left; linarith
    · right; linarith
  have clock : ∀ (s p : ℕ), ∃ q : ℕ, (2:ℝ)^p * y (s+p) = 3^q * y s := by
    intro s p
    induction p with
    | zero => exact ⟨0, by simp⟩
    | succ p ih =>
      obtain ⟨q,hq⟩ := ih
      rcases ht (s+p) with h | h
      · exact ⟨q, by rw [← Nat.add_assoc, pow_succ, mul_assoc, h, hq]⟩
      · refine ⟨q+1, ?_⟩
        rw [← Nat.add_assoc, pow_succ, mul_assoc, h, mul_left_comm, hq, pow_succ]
        ring
  obtain ⟨s,p,hp',hper⟩ := profile_periodic (B := 3) (by decide) hy hp ha hs hc hh
  obtain ⟨q, hq⟩ := clock s p
  have hl := hper 0
  simp only [Nat.add_zero] at hl
  rw [hl] at hq
  have he : (2 : ℕ)^p = 3^q := by exact_mod_cast mul_right_cancel₀ (hp s).ne' hq
  have ho : Odd (3^q : ℕ) := Odd.pow (by decide : Odd (3 : ℕ))
  rw [← he] at ho
  obtain ⟨p, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hp'.ne'
  rw [pow_succ] at ho
  obtain ⟨m, hm⟩ := ho
  omega

#print axioms no_shortcut_gap

end HankelRigidity
