import Mathlib.Basic.Real.Basic
import Mathlib.Data.Int.ModEq
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! Finite arithmetic for the real-frequency and Q-adic lift arguments. -/
namespace OrdinaryDescent.Rounding

def num (M Q : ℕ) (a : ℕ → ℤ) : ℕ → ℤ
  | 0 => 0
  | n+1 => (M:ℤ)^n * a 0 + Q * num M Q (fun i => a (i+1)) n

def Labels (M Q : ℕ) (a : ℕ → ℤ) (N : ℕ → ℤ) (n : ℕ) : Prop :=
  ∀ i < n, (Q:ℤ) * N (i+1) = M * N i - a i

def Phases (M Q : ℕ) (a : ℕ → ℤ) (x : ℕ → ℝ) (n : ℕ) : Prop :=
  ∀ i < n, (Q:ℝ) * x (i+1) = M * x i + a i

variable {M Q n : ℕ} {N a : ℕ → ℤ} {x : ℕ → ℝ}

theorem integer_transport (h : Labels M Q a N n) :
    (Q:ℤ)^n * N n = (M:ℤ)^n * N 0 - num M Q a n := by
  induction n generalizing a N with
  | zero => simp [num]
  | succ n ih =>
    have t := ih (N := fun i => N (i+1)) (a := fun i => a (i+1))
      (fun i hi => h (i+1) (by omega))
    rw [num, pow_succ, pow_succ]
    linear_combination (Q:ℤ) * t + (M:ℤ)^n * h 0 (by omega)

theorem phase_transport (h : Phases M Q a x n) :
    (Q:ℝ)^n * x n = (M:ℝ)^n * x 0 + (num M Q a n : ℝ) := by
  induction n generalizing a x with
  | zero => simp [num]
  | succ n ih =>
    have t := ih (x := fun i => x (i+1)) (a := fun i => a (i+1))
      (fun i hi => h (i+1) (by omega))
    rw [num, pow_succ, pow_succ]
    push_cast
    linear_combination (Q:ℝ) * t + (M:ℝ)^n * h 0 (by omega)

theorem start_mod (hc : Nat.Coprime M Q)
    (hz : num M Q a (n+1) = 0) : (Q:ℤ) ∣ a 0 := by
  have h : (M:ℤ)^n * a 0 ≡ 0 [ZMOD (Q:ℤ)] := by
    rw [num] at hz
    exact Int.add_modulus_mul_modEq_iff.mp (show _ + (Q:ℤ) * num M Q (fun i => a (i+1)) n ≡ 0 [ZMOD (Q:ℤ)] from (by rw [hz]))
  obtain ⟨z,hz'⟩ : ∃ z : ℤ, (M:ℤ)^n * z ≡ 1 [ZMOD (Q:ℤ)] := by
    simpa using Int.mod_coprime (hc.pow_left n)
  have t := h.mul_left z
  rw [← mul_assoc, mul_comm z, mul_zero] at t
  exact Int.modEq_zero_iff_dvd.mp (by simpa using (hz'.mul_right (a 0)).symm.trans t)

/-- A nonzero first rounding change cannot be lost in the integral numerator.
The proof permits ties and a composite denominator. -/
theorem jump_survives (hq : 0 < Q) (hm : Q < M) (hc : Nat.Coprime M Q)
    (h : Phases M Q a x (n+1)) (hb : ∀ i ≤ n+1, |2*x i| ≤ 1)
    (ha : a 0 ≠ 0) : num M Q a (n+1) ≠ 0 := by
  intro hz
  by_cases hn : n = 0
  · subst n
    exact ha (by simpa [num] using hz)
  have hr : (0:ℝ) < Q := by exact_mod_cast hq
  have hmr : (Q:ℝ) < M := by exact_mod_cast hm
  have hp := phase_transport h
  rw [hz,Int.cast_zero,add_zero] at hp
  have hstep : (M:ℝ)^n * (2*M*x 0) = (Q:ℝ)^n * Q * (2*x (n+1)) := by
    rw [pow_succ,pow_succ] at hp
    linear_combination -2 * hp
  have hlt : (Q:ℝ)^n < (M:ℝ)^n := pow_lt_pow_left₀ hmr hr.le hn
  have hmul : |(2:ℝ)*M*x 0| < Q := by
    have hu := congrArg (fun r : ℝ => |r|) hstep
    simp only [abs_mul, abs_pow, abs_of_nonneg hr.le, abs_of_nonneg
      (le_trans hr.le hmr.le)] at hu
    have hmp : 0 < (M:ℝ)^n := pow_pos (hr.trans hmr) _
    apply lt_of_mul_lt_mul_left _ hmp.le
    have ht := mul_le_mul_of_nonneg_left (hb (n+1) (by omega))
      (show 0 ≤ (Q:ℝ)^n * Q by positivity)
    simp only [abs_mul, abs_of_nonneg (le_trans hr.le hmr.le)] at ht ⊢
    nlinarith only [hu,ht,mul_lt_mul_of_pos_right hlt hr]
  have ht : |(a 0:ℝ)| < Q := by
    have h1 := abs_le.mp (hb 1 (by omega))
    have h2 := abs_lt.mp hmul
    apply abs_lt.mpr
    constructor <;> nlinarith [h 0 (by omega),mul_le_mul_of_nonneg_left h1.1 hr.le,
      mul_le_mul_of_nonneg_left h1.2 hr.le]
  have he : |a 0| < (Q:ℤ) := by exact_mod_cast ht
  exact (not_le_of_gt he) (Int.le_of_dvd (abs_pos.mpr ha)
    (by rcases le_total 0 (a 0) with hp₀|hn₀
        · rw [abs_of_nonneg hp₀]; exact start_mod hc hz
        · rw [abs_of_nonpos hn₀]; exact dvd_neg.mpr (start_mod hc hz)))

theorem numerator_bound (hq : 0 < Q) (hm : Q < M)
    (h : Phases M Q a x n) (hb : ∀ i ≤ n, |2*x i| ≤ 1) :
    (num M Q a n).natAbs ≤ M^n := by
  have hp := phase_transport h
  have hq' : (0:ℝ) < Q := by exact_mod_cast hq
  have hm' : (Q:ℝ) ≤ M := by exact_mod_cast hm.le
  have hqM := pow_le_pow_left₀ hq'.le hm' n
  have hmp : 0 ≤ (M:ℝ) := hq'.le.trans hm'
  have he : |(num M Q a n : ℝ)| ≤ (M:ℝ)^n := by
    obtain ⟨h0l,h0r⟩ := abs_le.mp (hb 0 (by omega))
    obtain ⟨hnl,hnr⟩ := abs_le.mp (hb n (by omega))
    apply abs_le.mpr
    constructor <;> nlinarith only [hp,hqM,
      mul_le_mul_of_nonneg_left h0l (pow_nonneg hmp n),
      mul_le_mul_of_nonneg_left h0r (pow_nonneg hmp n),
      mul_le_mul_of_nonneg_left hnl (pow_nonneg hq'.le n),
      mul_le_mul_of_nonneg_left hnr (pow_nonneg hq'.le n)]
  have hi : |num M Q a n| ≤ (M:ℤ)^n := by exact_mod_cast he
  rw [← Int.natCast_natAbs] at hi
  exact_mod_cast hi

/-- If the initial Q-adic depth is high, no jump can leave a second
deep point nearby. In particular Q^(n+1+d) ≤ M^(n+1) whenever
that many initial powers of Q and d final powers are available. -/
theorem depth (hq : 0 < Q) (hm : Q < M) (hc : Nat.Coprime M Q)
    (h : Phases M Q a x (n+1)) (hb : ∀ i ≤ n+1, |2*x i| ≤ 1)
    (ha : a 0 ≠ 0) (hN : Labels M Q a N (n+1)) {d : ℕ}
    (h0 : (Q:ℤ)^(n+1+d) ∣ N 0) (hd : (Q:ℤ)^d ∣ N (n+1)) :
    Q^(n+1+d) ≤ M^(n+1) := by
  have ht := integer_transport hN
  have hs : (Q:ℤ)^(n+1+d) ∣ num M Q a (n+1) := by
    rw [show num M Q a (n+1) = (M:ℤ)^(n+1)*N 0 - (Q:ℤ)^(n+1)*N (n+1)
        from by linear_combination ht]
    refine dvd_sub (dvd_mul_of_dvd_right h0 _) ?_
    rw [pow_add]
    exact mul_dvd_mul_left _ hd
  have ls := Nat.le_of_dvd (Int.natAbs_pos.mpr (jump_survives hq hm hc h hb ha))
    (Int.natAbs_dvd_natAbs.mpr hs)
  simp only [Int.natAbs_pow,Int.natAbs_natCast] at ls
  exact ls.trans (numerator_bound hq hm h hb)

theorem zero_run (hc : Nat.Coprime M Q) (h : Labels M Q a N n)
    (hz : ∀ i < n, a i = 0) : (Q:ℤ)^n ∣ N 0 := by
  have he : num M Q a n = 0 := by
    clear h
    induction n generalizing a with
    | zero => rfl
    | succ n ih =>
      rw [num, hz 0 (by omega), ih (a := fun i => a (i+1))
        (fun i hi => hz (i+1) (by omega)),mul_zero,mul_zero,add_zero]
  have ht := integer_transport h
  rw [he,sub_zero] at ht
  have hm : (M:ℤ)^n * N 0 ≡ 0 [ZMOD (Q:ℤ)^n] :=
    Int.modEq_zero_iff_dvd.mpr ⟨N n, ht.symm⟩
  obtain ⟨z,hz'⟩ : ∃ z : ℤ, (M:ℤ)^n * z ≡ 1 [ZMOD (Q:ℤ)^n] := by
    simpa using Int.mod_coprime (hc.pow n n)
  have t := hm.mul_left z
  rw [← mul_assoc, mul_comm z, mul_zero] at t
  exact Int.modEq_zero_iff_dvd.mp (by simpa using (hz'.mul_right (N 0)).symm.trans t)

#print axioms integer_transport
#print axioms phase_transport
#print axioms start_mod
#print axioms jump_survives
#print axioms numerator_bound
#print axioms depth
#print axioms zero_run
end OrdinaryDescent.Rounding
