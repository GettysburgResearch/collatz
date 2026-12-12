import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-!
The two energy statements in WIENER (5), in raw normalization.
Rows are integer grades.  The transform uses the endpoint form with
terminal phase u and ordinary complex Fourier kernels z for its lifts.
-/

namespace TerminalWiener

noncomputable section
open Finset Complex
open scoped ComplexConjugate

def T (x : ℕ) : ℕ := if x % 2 = 0 then x/2 else (3*x+1)/2

def X : ℕ → ℕ → ℕ
  | 0, x => x
  | m+1, x => X m (T x)

def Q : ℕ → ℕ → ℕ
  | 0, _ => 0
  | m+1, x => x%2 + Q m (T x)

theorem Q_le (m x : ℕ) : Q m x ≤ m := by
  induction m generalizing x with
  | zero => simp [Q]
  | succ m ih =>
    rw [Q]
    have := ih (T x)
    omega

theorem lift_step (x y : ℕ) :
    T (x+2*y) = T x + 3^(x%2)*y := by
  rw [T, T, Nat.add_mul_mod_self_left]
  rcases Nat.mod_two_eq_zero_or_one x with hx | hx
  · simp only [hx, ite_true, pow_zero, one_mul]
    omega
  · simp only [hx, one_ne_zero, ite_false, pow_one]
    omega

theorem lift (m x y : ℕ) :
    Q m (x+2^m*y) = Q m x ∧
      X m (x+2^m*y) = X m x + 3^(Q m x)*y := by
  induction m generalizing x y with
  | zero => simp [Q,X]
  | succ m ih =>
    rw [pow_succ', mul_assoc, Q, X, Q, X, lift_step, Nat.add_mul_mod_self_left]
    have ht : T x + 3^(x%2)*(2^m*y) = T x + 2^m*(3^(x%2)*y) := by ring
    rw [ht]
    obtain ⟨hQ,hX⟩ := ih (T x) (3^(x%2)*y)
    rw [hQ, hX, pow_add]
    exact ⟨rfl, by ring⟩

def raw (M : ℕ) (z a : ℕ → ℂ) (j : ℕ) :=
  ∑ x ∈ range M, a x * (z j)^x

def Orthogonal (M : ℕ) (z : ℕ → ℂ) :=
  ∀ x ∈ range M, ∀ y ∈ range M,
    ∑ j ∈ range M, (z j)^x * conj ((z j)^y) =
      if x = y then (M : ℂ) else 0


theorem geometric_orthogonal {M : ℕ} {w r : ℂ}
    (hw : ‖w‖ = 1) (hr : ‖r‖ = 1) (hrM : r^M = 1)
    (hi : ∀ x ∈ range M, ∀ y ∈ range M, r^x = r^y → x = y) :
    Orthogonal M (fun j => w*r^j) := by
  intro x hx y hy
  by_cases hxy : x = y
  · subst y
    have h (j : ℕ) :
        (w*r^j)^x * conj ((w*r^j)^x) = 1 := by
      rw [Complex.mul_conj, ← Complex.sq_norm, norm_pow, norm_mul,
          norm_pow, hr, hw]
      simp
    simp only [h, ite_true, Finset.sum_const, Finset.card_range, nsmul_eq_mul, mul_one]
  · rw [ite_eq_right hxy]
    let c := r^x * conj (r^y)
    have hc : c^M = 1 := by
      unfold c
      rw [mul_pow, ← map_pow, ← pow_mul, ← pow_mul, mul_comm x M,
           mul_comm y M, pow_mul, pow_mul, hrM]
      simp
    have hc1 : c ≠ 1 := by
      intro h
      apply hxy
      apply hi x hx y hy
      have hr' : conj (r^y) * r^y = 1 := by
        rw [Complex.conj_mul', norm_pow, hr]
        simp
      calc
        r^x = r^x * (conj (r^y) * r^y) := by rw [hr', mul_one]
        _ = c * r^y := (mul_assoc _ _ _).symm
        _ = r^y := by rw [h, one_mul]
    have hc0 : ∑ j ∈ range M, c^j = 0 :=
      (mul_eq_zero.mp ((geom_sum_mul c M).trans (sub_eq_zero.mpr hc))).resolve_right
             (sub_ne_zero.mpr hc1)
    calc
      _ = (w^x * conj (w^y)) * ∑ j ∈ range M, c^j := by
            rw [Finset.mul_sum]
            apply Finset.sum_congr rfl
            intro j _
            unfold c
            rw [mul_pow, mul_pow, mul_pow, map_mul, ← map_pow,
                ← pow_mul, ← pow_mul, ← pow_mul, ← pow_mul,
                mul_comm j x, mul_comm j y]
            ring
      _ = 0 := by rw [hc0, mul_zero]

theorem raw_parseval {M : ℕ} {z : ℕ → ℂ} (hz : Orthogonal M z) (a : ℕ → ℂ) :
    ∑ j ∈ range M, ‖raw M z a j‖^2 = M * ∑ x ∈ range M, ‖a x‖^2 := by
  apply Complex.ofReal_injective
  simp only [Complex.ofReal_sum, Complex.ofReal_mul, Complex.ofReal_natCast,
             Complex.sq_norm, ← Complex.mul_conj, raw, map_sum, map_mul]
  simp only [Finset.sum_mul, Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro x hx
  rw [Finset.sum_comm]
  calc
    _ = ∑ y ∈ range M, (a y * conj (a x)) *
        (∑ j ∈ range M, (z j)^y * conj ((z j)^x)) := by
          simp only [Finset.mul_sum]
          apply Finset.sum_congr rfl
          intro y _
          apply Finset.sum_congr rfl
          intro j _
          ring
    _ = ∑ y ∈ range M, if x = y then (a y * conj (a x)) * M else 0 := by
          apply Finset.sum_congr rfl
          intro y hy
          rw [hz y hy x hx, mul_ite, mul_zero]
          by_cases h : x = y
          · subst y; rfl
          · rw [ite_eq_right h, ite_eq_right (Ne.symm h)]
    _ = _ := by
          rw [Finset.sum_ite_eq, ite_eq_left hx]
          ring

theorem periodic_sum {M : ℕ} {a : ℕ → ℂ} (ha : ∀ x, a (x+M) = a x) (d : ℕ) :
    ∑ x ∈ range M, a (x+d) = ∑ x ∈ range M, a x := by
  have h := Finset.sum_range_add a d M
  rw [add_comm d M, Finset.sum_range_add] at h
  have h1 : ∑ x ∈ range d, a (M+x) = ∑ x ∈ range d, a x := by
    exact Finset.sum_congr rfl (fun x _ => by rw [add_comm M x, ha])
  rw [h1, add_comm] at h
  simpa only [add_comm d] using (add_left_cancel h).symm

theorem raw_shift {M : ℕ} {z a : ℕ → ℂ} {j : ℕ} {c : ℂ}
    (ha : ∀ x, a (x+M) = a x * c) (hz : (z j)^M * c = 1) (d : ℕ) :
    (z j)^d * raw M z (fun x => a x - a (x+d)) j =
                      ((z j)^d - 1) * raw M z a j := by
  have ht : ∀ x, a (x+M) * (z j)^(x+M) = a x * (z j)^x := by
    intro x
    rw [ha, pow_add]
    calc
      _ = a x * (z j)^x * ((z j)^M * c) := by ring
      _ = _ := by rw [hz, mul_one]
  have shift : (z j)^d * (∑ x ∈ range M, a (x+d) * (z j)^x) = raw M z a j := by
    rw [Finset.mul_sum]
    refine Eq.trans ?_ (periodic_sum (a := fun x => a x * (z j)^x) ht d)
    exact Finset.sum_congr rfl (fun x _ => by rw [pow_add]; ring)
  simp only [raw, sub_mul, Finset.sum_sub_distrib, mul_sub, one_mul] at *
  rw [shift]

structure Phase (u : ℤ → ℂ) : Prop where
  unit : ∀ e, ‖u e‖ = 1
  cube : ∀ e, (u (e+1))^3 = u e

structure Lifts (M : ℕ) (u : ℤ → ℂ) (z : ℤ → ℕ → ℂ) : Prop where
  unit : ∀ e j, ‖z e j‖ = 1
  root : ∀ e j, (z e j)^M * u e = 1
  orth : ∀ e, Orthogonal M (z e)

variable {m : ℕ} {v u : ℤ → ℂ} {z : ℤ → ℕ → ℂ}

theorem Phase.link (hu : Phase u) (e : ℤ) (q : ℕ) :
    (u (e+q))^(3^q : ℕ) = u e := by
  induction q with
  | zero => simp
  | succ q ih =>
    rw [Nat.cast_succ, ← add_assoc, pow_succ', pow_mul, hu.cube, ih]

/-- Endpoint form. The terminal grade is e + Q m x. -/
def tape (m : ℕ) (v u : ℤ → ℂ) (e : ℤ) (x : ℕ) : ℂ :=
   v (e + Q m x) * (u (e + Q m x))^(X m x)

theorem tape_period (hu : Phase u) (v : ℤ → ℂ) (e : ℤ) (x : ℕ) :
    tape m v u e (x + 2^m) = tape m v u e x * u e := by
  obtain ⟨hq,hx⟩ := lift m x 1
  simp only [mul_one] at hq hx
  rw [tape, tape, hq, hx, pow_add, hu.link, mul_assoc]

def matrixRow (m : ℕ) (v u : ℤ → ℂ) (z : ℤ → ℕ → ℂ) (e : ℤ) (j : ℕ) :=
  raw (2^m) (z e) (tape m v u e) j

/-- A finite choice of rows covering the vector support at every possible grade. -/
structure Rows (m : ℕ) (v : ℤ → ℂ) (E P : Finset ℤ) : Prop where
  support : ∀ p, p ∉ P → v p = 0
  cover : ∀ p ∈ P, ∀ q : ℕ, q ≤ m → p - q ∈ E

variable {E P : Finset ℤ}

theorem tape_norm (hr : Rows m v E P) (hu : Phase u) (x : ℕ) :
    ∑ e ∈ E, ‖tape m v u e x‖^2 = ∑ p ∈ P, ‖v p‖^2 := by
  simp only [tape, norm_mul, norm_pow, hu.unit, one_pow, mul_one]
  let f : ℤ ↪ ℤ := (Equiv.addRight (Q m x : ℤ)).toEmbedding
  have hsub : P ⊆ E.map f := by
    intro p hp
    apply Finset.mem_map.mpr
    exact ⟨p - Q m x, hr.cover p hp (Q m x) (Q_le m x), sub_add_cancel _ _⟩
  have he := Finset.sum_subset (f := fun p => ‖v p‖^2) hsub
                   (fun p _ hp => by rw [hr.support p hp]; simp)
  rw [Finset.sum_map] at he
  exact he.symm

theorem energy (hr : Rows m v E P) (hu : Phase u) (hz : Lifts (2^m) u z) :
    ∑ e ∈ E, ∑ j ∈ range (2^m), ‖matrixRow m v u z e j‖^2 =
      ((2^m : ℕ) : ℝ)^2 * ∑ p ∈ P, ‖v p‖^2 := by
  simp only [matrixRow, raw_parseval (hz.orth _), ← Finset.mul_sum]
  rw [Finset.sum_comm]
  simp only [tape_norm hr hu, Finset.sum_const, Finset.card_range, nsmul_eq_mul]
  ring

theorem energy_difference (hu : Phase u) (hz : Lifts (2^m) u z) (v : ℤ → ℂ)
    (e : ℤ) (d : ℕ) :
    ∑ j ∈ range (2^m), ‖((z e j)^d - 1) * matrixRow m v u z e j‖^2 =
        ((2^m : ℕ) : ℝ) * ∑ x ∈ range (2^m),
                        ‖tape m v u e x - tape m v u e (x+d)‖^2 := by
  refine Eq.trans ?_ (raw_parseval (hz.orth e)
               (fun x => tape m v u e x - tape m v u e (x+d)))
  apply Finset.sum_congr rfl
  intro j _
  rw [matrixRow, ← raw_shift (tape_period hu v e) (hz.root e j) d,
      norm_mul, norm_pow, hz.unit, one_pow, one_mul]

def miss (m d x : ℕ) : ℝ :=
  if Q m x = Q m (x+d) ∧ X m x = X m (x+d) then 0 else 1

theorem one_pair_bound (hr : Rows m v E P) (hu : Phase u) (x d : ℕ) :
    ∑ e ∈ E, ‖tape m v u e x - tape m v u e (x+d)‖^2 ≤
          4 * miss m d x * ∑ p ∈ P, ‖v p‖^2 := by
  unfold miss
  split
  · next h => simp [tape, h.1, h.2]
  · calc
      _ ≤ ∑ e ∈ E, (2 * ‖tape m v u e x‖^2 + 2 * ‖tape m v u e (x+d)‖^2) := by
            apply Finset.sum_le_sum
            intro e _
            set a := tape m v u e x
            set b := tape m v u e (x+d)
            have hab := norm_sub_le a b
            have h2 := mul_self_le_mul_self (norm_nonneg _) hab
            nlinarith [sq_nonneg (‖a‖ - ‖b‖)]
      _ = _ := by
            rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum,
                tape_norm hr hu, tape_norm hr hu]
            ring

theorem difference_bound (hr : Rows m v E P) (hu : Phase u)
    (hz : Lifts (2^m) u z) (d : ℕ) :
    ∑ e ∈ E, ∑ j ∈ range (2^m),
                    ‖((z e j)^d - 1) * matrixRow m v u z e j‖^2 ≤
      4 * ((2^m : ℕ) : ℝ) * (∑ x ∈ range (2^m), miss m d x) *
                    ∑ p ∈ P, ‖v p‖^2 := by
  simp only [energy_difference hu hz, ← Finset.mul_sum]
  rw [Finset.sum_comm]
  calc
    _ ≤ ((2^m : ℕ) : ℝ) * ∑ x ∈ range (2^m),
                           4 * miss m d x * ∑ p ∈ P, ‖v p‖^2 := by
      apply mul_le_mul_of_nonneg_left _ (by positivity)
      exact Finset.sum_le_sum fun x _ => one_pair_bound hr hu x d
    _ = _ := by rw [← Finset.sum_mul, ← Finset.mul_sum]; ring



/-- The numerator of the additive correction. -/
def C : ℕ → ℕ → ℕ
  | 0, _ => 0
  | m+1, x => 3^(Q m (T x)) * (x%2) + 2 * C m (T x)

theorem affine (m x : ℕ) :
    2^m * X m x = 3^(Q m x) * x + C m x := by
  induction m generalizing x with
  | zero => simp [Q,X,C]
  | succ m ih =>
    have ht : 2*T x = 3^(x%2)*x + x%2 := by
      rw [T]
      rcases Nat.mod_two_eq_zero_or_one x with h | h
      · simp only [h, ite_true, pow_zero, one_mul]; omega
      · simp only [h, one_ne_zero, ite_false, pow_one]; omega
    rw [pow_succ', X, Q, C, mul_assoc, ih, pow_add]
    calc
      _ = 3^(Q m (T x)) * (2*T x) + 2*C m (T x) := by ring
      _ = _ := by rw [ht]; ring

theorem concatenate (m n x : ℕ) :
    Q (m+n) x = Q m x + Q n (X m x) ∧
    C (m+n) x = 3^(Q n (X m x)) * C m x + 2^m * C n (X m x) := by
  induction m generalizing x with
  | zero => simp [Q,X,C]
  | succ m ih =>
    obtain ⟨hq,hc⟩ := ih (T x)
    rw [Nat.succ_add, Q, Q, X, C, C, hq, hc, pow_add, pow_succ]
    exact ⟨by omega, by ring⟩

/--
Endpoint and word forms of the raw matrix agree for the lifts.
Here w at grade e is the positive phase of the lifted character
on 3^(-e), z its conjugate, and u the 2^m-th power of w.
-/
theorem matrix_word (w : ℤ → ℂ) (hw : Phase w)
    (hum : ∀ p, u p = (w p)^(2^m : ℕ))
    (j : ℕ) (hz : ∀ e, z e j = conj (w e)) (v : ℤ → ℂ) (e : ℤ) :
    matrixRow m v u z e j =
    ∑ x ∈ range (2^m), v (e + Q m x) * (w (e + Q m x))^(C m x) := by
  unfold matrixRow raw
  apply Finset.sum_congr rfl
  intro x _
  have hc : w e * conj (w e) = 1 := by
    rw [Complex.mul_conj, ← Complex.sq_norm, hw.unit]
    simp
  rw [tape, hum, hz, ← pow_mul, affine, pow_add, pow_mul, hw.link]
  calc
    _ = v (e + Q m x) * (w (e + Q m x))^(C m x) *
           (w e * conj (w e))^x := by rw [mul_pow]; ring
    _ = _ := by rw [hc, one_pow, mul_one]

end

end TerminalWiener
