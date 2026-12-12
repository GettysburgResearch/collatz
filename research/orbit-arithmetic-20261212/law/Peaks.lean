import Reciprocal

/-!
Deterministic likelihood theorem for the stationary affine experiment.
The final inequality is uniform over a whole real interval of initial
offsets. The random law and the identity over histories are separate
written arguments.
-/
namespace Peak
open Finset
noncomputable section

def u (b : ℝ) : ℝ :=
  if b < 2 then 0
  else if ⌊b⌋₊ % 2 = 0 then b - ↑⌊b⌋₊ else (↑⌊b⌋₊ + 1) - b

def p (b : ℝ) : ℝ := 1/2 + u b / (6*b)

theorem u_bounds {b : ℝ} (hb : 0 ≤ b) : 0 ≤ u b ∧ u b ≤ 1 ∧ 3*u b ≤ b := by
  have hlo := Nat.floor_le hb
  have hhi := Nat.lt_floor_add_one b
  by_cases h : b < 2
  · rw [u, ite_eq_left h]
    constructor <;> [exact le_rfl; constructor <;> linarith]
  rw [u, ite_eq_right h]
  rcases lt_or_ge b 3 with h3 | h3
  · have he : ⌊b⌋₊ = 2 := (Nat.floor_eq_iff hb).mpr (by push_cast; constructor <;> linarith)
    rw [he, ite_eq_left (by decide)]
    push_cast
    constructor <;> [linarith; constructor <;> linarith]
  split <;> constructor <;> [linarith; constructor <;> linarith; linarith; constructor <;> linarith]

theorem p_bounds {b : ℝ} (hb : 0 < b) : 1/2 ≤ p b ∧ p b ≤ 5/9 := by
  obtain ⟨h0, _, h3⟩ := u_bounds hb.le
  unfold p
  constructor
  · exact le_add_of_nonneg_right (by positivity)
  · have h : u b / (6*b) ≤ 1/18 := (div_le_iff₀ (by positivity)).mpr (by linarith)
    linarith

theorem triangular {y : ℕ} {d : ℝ} (hy : 2 ≤ y) (hd : 0 ≤ d) :
    (if y%2 = 0 then u (y+d) else 1 - u (y+d)) ≤ d := by
  have hy' : (2:ℝ) ≤ y := by exact_mod_cast hy
  rcases le_or_gt 1 d with h | h
  · obtain ⟨hl, hh, _⟩ := u_bounds (show 0 ≤ y+d by positivity)
    split <;> linarith
  · have he : ⌊(y:ℝ)+d⌋₊ = y :=
      (Nat.floor_eq_iff (by positivity)).mpr (by constructor <;> linarith)
    unfold u
    have h2 : ¬(y:ℝ)+d < 2 := by linarith
    simp only [ite_eq_right h2, he]
    split <;> linarith

def mult (y : ℕ) : ℝ := if y%2 = 0 then 2 else 6*y/(3*y+1)
def branch (y : ℕ) (d : ℝ) := if y%2 = 0 then 1 - p (y+d) else p (y+d)
def fee (y : ℕ) (d : ℝ) : ℝ :=
  if y%2 = 0 then u (y+d) / (3*(y+d))
  else ((y+d) - y*u (y+d))/((3*y+1)*(y+d))

theorem rate (y : ℕ) {d : ℝ} (hy : 0 < y) (hd : 0 ≤ d) :
    mult y * branch y d = 1 - fee y d := by
  have hp : (0:ℝ) < y+d := by positivity
  unfold mult branch p fee
  split <;> field_simp <;> ring

theorem fee_bounds {y : ℕ} {d : ℝ} (hy : 0 < y) (hd : 0 ≤ d) :
    0 ≤ fee y d ∧ fee y d ≤ 1/(3*y : ℝ) := by
  have hp : (0:ℝ) < y+d := by positivity
  have hh : (0:ℝ) < y := by exact_mod_cast hy
  obtain ⟨hu, h1, _⟩ := u_bounds hp.le
  unfold fee
  split
  · exact ⟨by positivity, div_le_div₀ (by norm_num) h1 (by positivity) (by linarith)⟩
  · constructor
    · exact div_nonneg (by nlinarith) (by positivity)
    · apply (div_le_iff₀ (by positivity)).mpr
      calc
        _ ≤ (y:ℝ)+d := by exact sub_le_self _ (by positivity)
        _ ≤ _ := by field_simp; linarith

theorem fee_delta {y : ℕ} {d : ℝ} (hy : 2 ≤ y) (hd : 0 ≤ d) :
    fee y d ≤ d := by
  have hh : (2:ℝ) ≤ y := by exact_mod_cast hy
  have hp : (0:ℝ) < y+d := by linarith
  have h := triangular hy hd
  unfold fee
  split
  · rename_i he
    rw [ite_eq_left he] at h
    exact (div_le_iff₀ (by positivity)).mpr (by nlinarith)
  · rename_i he
    rw [ite_eq_right he] at h
    apply (div_le_iff₀ (by positivity)).mpr
    have h1 : (y:ℝ) + 1 ≤ (3*y+1)*(y+d) := by nlinarith
    have h2 := mul_le_mul_of_nonneg_left h1 hd
    nlinarith [mul_le_mul_of_nonneg_left h (Nat.cast_nonneg y)]

theorem factor_bounds {y : ℕ} {d : ℝ} (hy : 0 < y) (hd : 0 ≤ d) :
    1/2 ≤ 1 - fee y d ∧ 1 - fee y d ≤ 1 := by
  obtain ⟨hl, hh⟩ := fee_bounds hy hd
  have hy' : (1:ℝ) ≤ y := by exact_mod_cast hy
  have he : 1/(3*y:ℝ) ≤ 1/2 := (div_le_iff₀ (by positivity)).mpr (by linarith)
  constructor <;> linarith

theorem fee_one {d : ℝ} (hd : 0 ≤ d) :
    1 - fee 1 d ≤ 5/6 := by
  rw [← rate 1 (by decide) hd]
  have h := (p_bounds (show (0:ℝ) < (1:ℕ)+d by positivity)).2
  norm_num [mult, branch] at *
  linarith

theorem exp_floor {y : ℕ} {d a : ℝ} (hy : 0 < y) (hd : 0 ≤ d) (ha : fee y d ≤ a) :
    Real.exp (-(2*a)) ≤ 1 - fee y d := by
  have hh := (factor_bounds hy hd).1
  have hpos := (fee_bounds hy hd).1.trans ha
  rw [Real.exp_neg, inv_le_iff_one_le_mul₀ (Real.exp_pos _)]
  calc
    _ ≤ (1-fee y d) * (2*a+1) := by nlinarith
    _ ≤ _ := mul_le_mul_of_nonneg_left (Real.add_one_le_exp _) (by linarith)

theorem grade_last (x n : ℕ) : grade (n+1) x = grade n x + (T^[n] x)%2 := by
  induction n generalizing x with
  | zero => simp [grade]
  | succ n ih =>
    rw [grade, ih (T x), Function.iterate_succ_apply, grade, add_assoc]

def offset (x : ℕ) (d : ℝ) (n : ℕ) : ℝ := 3 ^ grade n x / 2^n * d

theorem offset_pos (x : ℕ) {d : ℝ} (hd : 0 ≤ d) (n : ℕ) :
    0 ≤ offset x d n := by unfold offset; positivity

theorem offset_next (x : ℕ) (d : ℝ) (n : ℕ) :
    offset x d (n+1) = (3:ℝ)^((T^[n] x)%2)/2 * offset x d n := by
  unfold offset
  rw [grade_last, pow_add, pow_succ]
  ring

def height (x n : ℕ) : ℝ := 3 ^ grade n x / (T^[n] x)

theorem cast_T (y : ℕ) :
    (T y : ℝ) = if y%2 = 0 then (y:ℝ)/2 else (3*y+1)/2 := by
  split
  · rename_i h
    rw [eq_div_iff (by norm_num)]
    exact_mod_cast (show T y * 2 = y by unfold T; rw [ite_eq_left h]; omega)
  · rename_i h
    rw [eq_div_iff (by norm_num)]
    exact_mod_cast (show T y * 2 = 3*y+1 by unfold T; rw [ite_eq_right h]; omega)

theorem height_next {x : ℕ} (hx : 0 < x) (n : ℕ) :
    height x (n+1) = height x n * mult (T^[n] x) := by
  have hp := iterate_pos hx n
  have hh : (0:ℝ) < T^[n] x := by exact_mod_cast hp
  unfold height mult
  rw [grade_last, Function.iterate_succ_apply', cast_T, pow_add]
  rcases Nat.mod_two_eq_zero_or_one (T^[n] x) with h | h <;>
    rw [h] <;> norm_num <;> field_simp; ring

def likelihood (x : ℕ) (d : ℝ) (n : ℕ) : ℝ :=
  ∏ i ∈ range n, branch (T^[i] x) (offset x d i)

def weighted (x : ℕ) (d : ℝ) (n : ℕ) := height x n * likelihood x d n

theorem weighted_succ {x : ℕ} {d : ℝ} (hx : 0 < x) (hd : 0 ≤ d) (n : ℕ) :
    weighted x d (n+1) = weighted x d n * (1 - fee (T^[n] x) (offset x d n)) := by
  rw [← rate _ (iterate_pos hx n) (offset_pos x hd n)]
  unfold weighted likelihood
  rw [height_next hx, prod_range_succ]
  ring

theorem weighted_zero (x : ℕ) (d : ℝ) : weighted x d 0 = 1/(x:ℝ) := by
  simp [weighted, height, likelihood, grade]

theorem weighted_bounds {x : ℕ} {d : ℝ} (hx : 0 < x) (hd : 0 ≤ d) (n : ℕ) :
    0 < weighted x d n ∧ weighted x d n ≤ 1/(x:ℝ) := by
  induction n with
  | zero => rw [weighted_zero]; exact ⟨by positivity, le_rfl⟩
  | succ n ih =>
    have h := factor_bounds (iterate_pos hx n) (offset_pos x hd n)
    rw [weighted_succ hx hd]
    exact ⟨mul_pos ih.1 (by linarith [h.1]),
      (mul_le_of_le_one_right ih.1.le h.2).trans ih.2⟩

theorem weighted_floor {x : ℕ} {d : ℝ} (hx : 0 < x) (hd : 0 ≤ d) (n : ℕ) :
    (1/(x:ℝ)) * Real.exp (-(2*∑ i ∈ range n,
      fee (T^[i] x) (offset x d i))) ≤ weighted x d n := by
  induction n with
  | zero => simp [weighted_zero]
  | succ n ih =>
    rw [sum_range_succ, mul_add, neg_add, Real.exp_add, ← mul_assoc, weighted_succ hx hd]
    exact mul_le_mul ih (exp_floor (iterate_pos hx n) (offset_pos x hd n) le_rfl)
      (Real.exp_pos _).le (weighted_bounds hx hd n).1.le

def reserve (D : ℝ) (y : ℕ) (d : ℝ) := 2*d + 2*D*(3*D+1)*d/y

/-- The reserve drops by at least the real offset, covering an entire
bounded orbit without estimating its period or its entrance time. -/
theorem reserve_step {y : ℕ} {D d : ℝ} (hy : 0 < y) (hD : y ≤ D) (hd : 0 ≤ d) :
    d + reserve D (T y) ((3:ℝ)^(y%2)/2*d) ≤ reserve D y d := by
  have hpy : (0:ℝ) < y := Nat.cast_pos.mpr hy
  have hp : 0 < D := hpy.trans_le hD
  have hq : (y:ℝ)*(3*y+1) ≤ D*(3*D+1) := by gcongr
  unfold reserve
  rw [cast_T]
  rcases Nat.mod_two_eq_zero_or_one y with he | he
  · rw [he]
    norm_num
    field_simp
    linarith
  · rw [he]
    norm_num
    field_simp
    linarith [mul_le_mul_of_nonneg_right hq hd]

theorem bounded_cost {x : ℕ} {d D : ℝ}
    (hx : 0 < x) (hd : 0 ≤ d) (hD : ∀ i, (T^[i] x:ℝ) ≤ D) (n : ℕ) :
    ∑ i ∈ range n, offset x d i ≤ reserve D x d := by
  let R (i : ℕ) := reserve D (T^[i] x) (offset x d i)
  have hdp : 0 < D := (Nat.cast_pos.mpr (iterate_pos hx 0)).trans_le (hD 0)
  have h0 : R 0 = reserve D x d := by simp [R, offset, grade]
  have hp : 0 ≤ R n := by
    have ho := offset_pos x hd n
    unfold R reserve
    positivity
  calc
    _ ≤ ∑ i ∈ range n, (R i - R (i+1)) := by
      apply sum_le_sum
      intro i _
      rw [le_sub_iff_add_le]
      unfold R
      rw [Function.iterate_succ_apply', offset_next]
      exact reserve_step (iterate_pos hx i) (hD i) (offset_pos x hd i)
    _ ≤ _ := by rw [sum_range_sub', h0]; linarith

theorem bounded_of_repeat {x : ℕ} (h : ¬Function.Injective (fun i : ℕ => T^[i] x)) :
    ∃ D : ℝ, ∀ i, (T^[i] x:ℝ) ≤ D := by
  obtain ⟨a,b,he,hne⟩ := Function.not_injective_iff.mp h
  have hr : ∃ i j, i < j ∧ T^[i] x = T^[j] x := by
    rcases lt_or_gt_of_ne hne with hh | hh
    · exact ⟨a,b,hh,he⟩
    · exact ⟨b,a,hh,he.symm⟩
  obtain ⟨i,j,hij,hij'⟩ := hr
  let f := fun t : ℕ => T^[t] x
  refine ⟨↑((range j).sup f), fun n => Nat.cast_le.mpr ?_⟩
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    by_cases hn : n < j
    · exact le_sup (f := f) (mem_range.mpr hn)
    obtain ⟨l, rfl⟩ := Nat.exists_eq_add_of_le (le_of_not_gt hn)
    rw [Nat.add_comm, Function.iterate_add_apply, ← hij', ← Function.iterate_add_apply]
    exact ih _ (by omega)

theorem resident_cost {x : ℕ} {B : ℝ} (hx : 0 < x)
    (hmiss : ∀ i, T^[i] x ≠ 1) (_hB : 0 ≤ B) :
    ∃ C : ℝ, ∀ d : ℝ, 0 ≤ d → d ≤ B → ∀ n,
        ∑ i ∈ range n, fee (T^[i] x) (offset x d i) ≤ C := by
  by_cases hs : Function.Injective (fun i : ℕ => T^[i] x)
  · refine ⟨134, fun d hd _ n => ?_⟩
    apply le_trans _ (path_reciprocal hx hs n)
    apply sum_le_sum
    intro i _
    have hpos := iterate_pos hx i
    exact (fee_bounds hpos (offset_pos x hd i)).2.trans
      (one_div_le_one_div_of_le (by positivity) (by linarith [Nat.cast_nonneg (α:=ℝ) (T^[i] x)]))
  · obtain ⟨D,hD⟩ := bounded_of_repeat hs
    have hdp : 0 < D := (Nat.cast_pos.mpr (iterate_pos hx 0)).trans_le (hD 0)
    refine ⟨reserve D x B, fun d hd h n => ?_⟩
    apply le_trans _ ((bounded_cost hx hd hD n).trans
      (show reserve D x d ≤ reserve D x B by unfold reserve; gcongr))
    apply sum_le_sum
    intro i _
    exact fee_delta (by have := hmiss i; have := iterate_pos hx i; omega) (offset_pos x hd i)

/-- Uniform lower bound on the likelihood times the height, for any
bounded interval of nonnegative initial offsets. -/
theorem persistent {x : ℕ} (hx : 0 < x) (hmiss : ∀ i, T^[i] x ≠ 1) :
    ∀ B : ℝ, 0 ≤ B → ∃ c : ℝ, 0 < c ∧
      ∀ d : ℝ, 0 ≤ d → d ≤ B → ∀ n, c ≤ weighted x d n := by
  intro B hB
  obtain ⟨C,hC⟩ := resident_cost hx hmiss hB
  refine ⟨1/(x:ℝ)*Real.exp (-(2*C)), by positivity, fun d hd h n => ?_⟩
  apply le_trans _ (weighted_floor hx hd n)
  exact mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr (by linarith [hC d hd h n]))
    (by positivity)

theorem weighted_mono {x : ℕ} {d : ℝ} (hx : 0 < x) (hd : 0 ≤ d) :
    Antitone (weighted x d) := by
  apply antitone_nat_of_succ_le
  intro n
  rw [weighted_succ hx hd]
  exact mul_le_of_le_one_right (weighted_bounds hx hd n).1.le
    (factor_bounds (iterate_pos hx n) (offset_pos x hd n)).2

theorem paired_decay {x n : ℕ} {d : ℝ} (hx : 0 < x) (hd : 0 ≤ d)
    (hhit : T^[n] x = 1) (k : ℕ) :
    T^[n+2*k] x = 1 ∧ weighted x d (n+2*k) ≤ (5/6:ℝ)^k := by
  induction k with
  | zero =>
    simp only [mul_zero, add_zero, pow_zero]
    refine ⟨hhit, (weighted_bounds hx hd n).2.trans ?_⟩
    exact (div_le_iff₀ (by positivity)).mpr (by rw [one_mul]; exact_mod_cast hx)
  | succ k ih =>
    rw [Nat.mul_succ, ← add_assoc]
    constructor
    · rw [show n + 2*k + 2 = 2 + (n + 2*k) by omega, Function.iterate_add_apply, ih.1]
      rfl
    · calc
        _ ≤ weighted x d (n+2*k+1) := weighted_mono hx hd (by omega)
        _ ≤ _ := by
          rw [weighted_succ hx hd, ih.1, pow_succ]
          exact mul_le_mul ih.2 (fee_one (offset_pos x hd _))
            (le_trans (by norm_num) (factor_bounds (y:=1) (by decide) (offset_pos x hd _)).1)
            (by positivity)

theorem likelihood_criterion {x : ℕ} (hx : 0 < x) :
    (∃ i, T^[i] x = 1) ↔
    ∀ ε : ℝ, 0 < ε → ∃ n, ∀ d : ℝ, 0 ≤ d → weighted x d n < ε := by
  constructor
  · rintro ⟨i,hi⟩ ε he
    obtain ⟨k, hk⟩ := exists_pow_lt_of_lt_one he (show (5/6:ℝ) < 1 by norm_num)
    exact ⟨i+2*k, fun _ hd => (paired_decay hx hd hi k).2.trans_lt hk⟩
  · intro h
    by_contra hm
    obtain ⟨c,hc,hpos⟩ := persistent hx (fun i hi => hm ⟨i,hi⟩) 0 le_rfl
    obtain ⟨n,hn⟩ := h c hc
    exact (hn 0 le_rfl).not_ge (hpos 0 le_rfl le_rfl n)

#print axioms p_bounds
#print axioms weighted_succ
#print axioms persistent
#print axioms likelihood_criterion
end
end Peak
