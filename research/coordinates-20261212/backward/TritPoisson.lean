import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
The one-sided finite feasibility test of TRIT_POISSON §2. Here the
representative is x = a - 1, hence 0 ≤ x < 3^k. The two successors
are obtained by applying the shortcut on x and x+3^k. The result is
an implication from arbitrarily deep feasibility at one fixed cap.
-/
namespace TritPoisson

noncomputable section

def T (x : ℕ) : ℕ := if x % 2 = 0 then x / 2 else (3*x+1)/2

def L (k : ℕ) : ℕ := 3 ^ k

def level (k x : ℕ) : ℕ := k + x % 2

def cell (k x : ℕ) := x < L k

def cap (C : ℝ) (k x : ℕ) (r : ℝ) := (x+1 : ℝ) * r ≤ C * (L k : ℝ)

structure Feasible (C : ℝ) (R : ℕ → ℕ → ℝ) (N : ℕ) : Prop where
  root : R 0 0 = 0
  upper : ∀ k ≤ N, ∀ x, cell k x → cap C k x (R k x)
  drift : ∀ k < N, ∀ x, cell k x →
    2 * (R k x + 1) ≤ R (level k x) (T x) + R (level k (x+L k)) (T (x+L k))

theorem Lpos (k : ℕ) : 0 < L k := by unfold L; positivity

theorem Lmono {i j : ℕ} (h : i ≤ j) : L i ≤ L j :=
  Nat.pow_le_pow_right (by decide) h

theorem level_le (k x : ℕ) : level k x ≤ k + 1 := by unfold level; omega

theorem Llevel (k x : ℕ) : L (level k x) = 3 ^ (x % 2) * L k := by
  simp only [L, level, pow_add, mul_comm]

theorem flip (k x : ℕ) : (x+L k)%2 = 1 - x%2 := by
  have h : L k % 2 = 1 := by
    induction k with
    | zero => rfl
    | succ k ih =>
      rw [show L (k+1) = 3 * L k from pow_succ' _ _, Nat.mul_mod, ih]
  omega

theorem low {k x : ℕ} (h : cell k x) : cell (level k x) (T x) := by
  unfold cell at *
  rw [Llevel]
  by_cases he : x % 2 = 0
  · simp only [he, pow_zero, one_mul, T, ite_true]
    omega
  · simp only [show x%2 = 1 by omega, pow_one, T, one_ne_zero, ite_false]
    omega

theorem high {k x : ℕ} (h : cell k x) :
    cell (level k (x+L k)) (T (x+L k)) ∧
    L (level k (x+L k)) ≤ 2 * (T (x+L k) + 1) := by
  unfold cell at *
  rw [Llevel]
  unfold T
  by_cases he : (x+L k) % 2 = 0
  · simp only [he, pow_zero, one_mul, ite_true]
    omega
  · simp only [show (x+L k)%2 = 1 by omega, pow_one, one_ne_zero, ite_false]
    omega

theorem positive {x : ℕ} (h : 0 < x) : 0 < T x := by unfold T; split <;> omega

variable {C : ℝ} {R : ℕ → ℕ → ℝ} {N k x : ℕ}

theorem high_bound (hf : Feasible C R N) (hc : 0 < C)
    (hk : k < N) (h : cell k x) : R (level k (x+L k)) (T (x+L k)) ≤ 2 * C := by
  obtain ⟨hy, hb⟩ := high h
  have ha := hf.upper _ ((level_le k _).trans hk) _ hy
  unfold cap at ha
  have hh : (L (level k (x + L k)) : ℝ) ≤
      2 * ((T (x+L k) : ℝ) + 1) := by exact_mod_cast hb
  apply le_of_mul_le_mul_left _ (show (0:ℝ) < (T (x+L k) : ℝ) + 1 by positivity)
  linarith [mul_le_mul_of_nonneg_left hh hc.le]

theorem forced (hf : Feasible C R N) (hc : 0 < C)
    (hk : k < N) (h : cell k x) :
    2 * (R k x - 2*C) + 2 ≤ R (level k x) (T x) - 2*C := by
  linarith [high_bound hf hc hk h, hf.drift k hk x h]

theorem seed (hf : Feasible C R N) (m : ℕ) (hm : m ≤ N) :
    ∃ k ≤ m, ∃ x, cell k x ∧ (m : ℝ) ≤ R k x := by
  induction m with
  | zero => exact ⟨0, le_rfl, 0, by exact Lpos 0, by simp [hf.root]⟩
  | succ m ih =>
    obtain ⟨k, hk, x, hx, hr⟩ := ih (by omega)
    have hd := hf.drift k (by omega) x hx
    by_cases hb : (m : ℝ) + 1 ≤ R (level k x) (T x)
    · exact ⟨_, (level_le _ _).trans (by omega), _, low hx, by simpa⟩
    · exact ⟨_, (level_le _ _).trans (by omega), _, (high hx).1, by push_cast; linarith⟩

theorem seed_pos (hf : Feasible C R N) (hc : 0 < C) (hk : k < N)
    (h : cell k x) (hr : 2*C < R k x) : 0 < x := by
  by_contra! hn
  have hz : x = 0 := by omega
  subst x
  have hh := forced hf hc hk h
  change 2 * (R k 0 - 2*C) + 2 ≤ R k 0 - 2*C at hh
  linarith

def mass (C : ℝ) (R : ℕ → ℕ → ℝ) (k x : ℕ) :=
  (R k x - 2*C) * x / (L k : ℝ)

def fee (x : ℕ) : ℝ := if x % 2 = 0 then 0 else 1 / (3 * (x : ℝ))

def bill (x : ℕ) : ℕ → ℝ
  | 0 => 1
  | t+1 => bill (T x) t + fee x

theorem fee_nonneg (x : ℕ) : 0 ≤ fee x := by unfold fee; split <;> positivity

theorem bill_one (x t : ℕ) : 1 ≤ bill x t := by
  induction t generalizing x with
  | zero => exact le_rfl
  | succ t ih =>
    rw [bill]
    exact (ih (T x)).trans (le_add_of_nonneg_right (fee_nonneg x))

theorem bill_mono (x : ℕ) {t r : ℕ} (h : t ≤ r) : bill x t ≤ bill x r := by
  induction t generalizing x r with
  | zero => exact bill_one x r
  | succ t ih =>
    cases r with
    | zero => omega
    | succ r =>
      rw [bill, bill]
      exact add_le_add_left (ih (T x) (by omega)) _

theorem mass_pos (hr : 2*C < R k x) (hx : 0 < x) : 0 < mass C R k x := by
  have := Lpos k
  have := sub_pos.mpr hr
  unfold mass
  positivity

theorem mass_cap (hf : Feasible C R N) (hc : 0 < C)
    (hk : k ≤ N) (h : cell k x) (hr : 2*C < R k x) : mass C R k x ≤ C := by
  have hu := hf.upper _ hk _ h
  unfold cap at hu
  unfold mass
  apply (div_le_iff₀ (show 0 < (L k : ℝ) by exact_mod_cast Lpos k)).mpr
  linarith [mul_nonneg hc.le (show 0 ≤ (x : ℝ) by positivity)]

theorem ratio (hx : 0 < x) :
    2 * (T x : ℝ) = (3:ℝ) ^ (x%2) * x * (1 + fee x) := by
  unfold fee
  split
  next he =>
    have ht : 2 * (T x : ℝ) = x := by
      exact_mod_cast (show 2 * T x = x by unfold T; split <;> omega)
    rw [ht, he]
    ring
  next he =>
    have ht : 2 * (T x : ℝ) = 3 * x + 1 := by
      exact_mod_cast (show 2 * T x = 3*x+1 by unfold T; split <;> omega)
    rw [ht, show x%2 = 1 by omega]
    field_simp

theorem mass_grows (hf : Feasible C R N) (hc : 0 < C)
    (hk : k < N) (h : cell k x) (hx : 0 < x) :
    mass C R k x * (1 + fee x) ≤ mass C R (level k x) (T x) := by
  have hd := forced hf hc hk h
  have hl : (L (level k x) : ℝ) = 3 ^ (x % 2) * L k := by exact_mod_cast Llevel k x
  have hp : 0 < (L (level k x) : ℝ) := by exact_mod_cast Lpos _
  calc
    _ = 2 * (R k x - 2*C) * T x / (L (level k x) : ℝ) := by
      have := Lpos k
      unfold mass
      rw [hl]
      field_simp
      linarith [congrArg (fun z : ℝ => (R k x - 2*C)*z) (ratio hx)]
    _ ≤ _ := by
      unfold mass
      exact div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_right
        (by linarith) (Nat.cast_nonneg _)) hp.le

theorem mass_bill (hf : Feasible C R N) (hc : 0 < C)
    (h : cell k x) (hx : 0 < x) (hr : 2*C < R k x)
    (t : ℕ) (hk : k + t ≤ N) : mass C R k x * bill x t ≤ C := by
  induction t generalizing k x with
  | zero =>
    rw [bill,mul_one]
    exact mass_cap hf hc (by omega) h hr
  | succ t ih =>
    have hnext : 2*C < R (level k x) (T x) := by
      linarith [forced hf hc (by omega : k < N) h]
    have hbt : 1 ≤ bill (T x) t := bill_one _ _
    calc
      _ ≤ mass C R k x * ((1 + fee x) * bill (T x) t) := by
        apply mul_le_mul_of_nonneg_left _ (mass_pos hr hx).le
        rw [bill]
        nlinarith [fee_nonneg x]
      _ ≤ mass C R (level k x) (T x) * bill (T x) t := by
        rw [← mul_assoc]
        exact mul_le_mul_of_nonneg_right (mass_grows hf hc (by omega) h hx) (by linarith)
      _ ≤ _ := ih (low h) (positive hx) hnext (by have := level_le k x; omega)

def bound (C : ℝ) (m : ℕ) := C * (L m : ℝ) / (m - 2*C)

theorem finite_test (hf : Feasible C R N) (hc : 0 < C) {m : ℕ} (hm : 2*C < m)
    (t : ℕ) (hn : m + t + 1 ≤ N) :
    ∃ x < L m, 0 < x ∧ bill x t ≤ bound C m := by
  obtain ⟨k, hk, x, h, hr⟩ := seed hf m (by omega)
  have hx := seed_pos hf hc (by omega : k < N) h (hm.trans_le hr)
  refine ⟨x, h.trans_le (Lmono hk), hx, ?_⟩
  have hb := mass_bill hf hc h hx (hm.trans_le hr) t (by omega)
  have hl : (0 : ℝ) < L k := by exact_mod_cast Lpos k
  have hlm : (L k : ℝ) ≤ L m := by exact_mod_cast Lmono hk
  have hxb : (1 : ℝ) ≤ x := by exact_mod_cast hx
  have hb' : 0 ≤ bill x t := le_trans zero_le_one (bill_one x t)
  have hmass : (m : ℝ) - 2*C ≤ (R k x - 2*C) * x := by nlinarith
  unfold bound
  apply (le_div_iff₀ (by linarith : 0 < (m:ℝ) - 2*C)).mpr
  unfold mass at hb
  rw [div_mul_eq_mul_div, div_le_iff₀ hl] at hb
  linarith [mul_le_mul_of_nonneg_right hmass hb', mul_le_mul_of_nonneg_left hlm hc.le]

def orbit (x : ℕ) : ℕ → ℕ
  | 0 => x
  | t+1 => T (orbit x t)

def escapes (x : ℕ) := ∀ B : ℕ, ∃ M : ℕ, ∀ t ≥ M, B < orbit x t

theorem orbit_pos (hx : 0 < x) (t : ℕ) : 0 < orbit x t := by
  induction t with
  | zero => exact hx
  | succ t ih => exact positive ih

theorem charge (x t : ℕ) :
    bill x (t+1) = bill x t + fee (orbit x t) := by
  induction t generalizing x with
  | zero => rfl
  | succ t ih =>
    have ht : orbit x (t+1) = orbit (T x) t := by
      clear ih
      induction t with
      | zero => rfl
      | succ t ih => rw [orbit, ih, orbit]
    rw [bill, ih, bill, ht]
    ring

theorem small_odd (hx : 0 < x) (s : ℕ) :
    ∃ t ≥ s, orbit x t ≤ orbit x s ∧ orbit x t % 2 = 1 := by
  suffices hh : ∀ b : ℕ, ∀ i : ℕ, orbit x i ≤ b →
      ∃ t ≥ i, orbit x t ≤ orbit x i ∧ orbit x t % 2 = 1 from hh _ s le_rfl
  intro b
  induction b with
  | zero => intro i hi; have := orbit_pos hx i; omega
  | succ b ih =>
    intro i hi
    by_cases hv : orbit x i % 2 = 1
    · exact ⟨i, le_rfl, le_rfl, hv⟩
    · have hp := orbit_pos hx i
      have hlt : orbit x (i+1) < orbit x i := by
        rw [orbit]; unfold T; split <;> omega
      obtain ⟨t, ht, hle, ho⟩ := ih (i+1) (by omega)
      exact ⟨t, by omega, by omega, ho⟩

theorem escape_of_bill (hx : 0 < x) {K : ℝ} (h : ∀ t, bill x t ≤ K) : escapes x := by
  intro B
  by_contra! hh
  let d := 1 / (3 * ((B : ℝ) + 1))
  have hd : 0 < d := by unfold d; positivity
  have grow : ∀ j : ℕ, ∃ t : ℕ, j*d ≤ bill x t := by
    intro j
    induction j with
    | zero => exact ⟨0, by simp [bill]⟩
    | succ j ih =>
      obtain ⟨r, hr⟩ := ih
      obtain ⟨s, hs, hu⟩ := hh r
      obtain ⟨t, ht, hle, ho⟩ := small_odd hx s
      have hp := orbit_pos hx t
      have hd' : d ≤ fee (orbit x t) := by
        have hu' : (orbit x t : ℝ) ≤ B := by exact_mod_cast hle.trans hu
        unfold d fee
        rw [ho]
        simp only [one_ne_zero, ite_false]
        exact one_div_le_one_div_of_le (by positivity) (by linarith)
      refine ⟨t+1, ?_⟩
      rw [charge]
      push_cast
      linarith [bill_mono x (hs.trans ht)]
  obtain ⟨j,hj⟩ := exists_nat_gt (K/d)
  obtain ⟨t,ht⟩ := grow j
  exact lt_irrefl K (((div_lt_iff₀ hd).mp hj).trans_le (ht.trans (h t)))

theorem finite_choices {b : ℕ} {K : ℝ}
    (h : ∀ t, ∃ x < b, 0 < x ∧ bill x t ≤ K) :
    ∃ x < b, 0 < x ∧ ∀ t, bill x t ≤ K := by
  by_contra! hh
  have big : ∀ j ≤ b, ∃ t, ∀ x < j, 0 < x → K < bill x t := by
    intro j
    induction j with
    | zero => exact fun _ => ⟨0, by intros; omega⟩
    | succ j ih =>
      intro hj
      obtain ⟨t,ht⟩ := ih (by omega)
      by_cases hz : 0 < j
      · obtain ⟨r,hr⟩ := hh j (by omega) hz
        refine ⟨max t r, ?_⟩
        intro x hx hx'
        by_cases he : x = j
        · subst x; exact hr.trans_le (bill_mono _ (le_max_right _ _))
        · exact (ht x (by omega) hx').trans_le (bill_mono _ (le_max_left _ _))
      · exact ⟨0, by intros; omega⟩
  obtain ⟨t, ht⟩ := big b le_rfl
  obtain ⟨x,hx,hxp,hbill⟩ := h t
  exact (ht _ hx hxp).not_ge hbill

theorem one_sided_test (hc : 0 < C)
    (h : ∀ n : ℕ, ∃ N ≥ n, ∃ R, Feasible C R N)
    (m : ℕ) (hm : 2*C < m) :
    ∃ x < L m, 0 < x ∧ escapes x := by
  have h' : ∀ t, ∃ x < L m, 0 < x ∧ bill x t ≤ bound C m := by
    intro t
    obtain ⟨N, hn, R, hf⟩ := h (m+t+1)
    exact finite_test hf hc hm t hn
  obtain ⟨x,hx,hxp,hbill⟩ := finite_choices h'
  exact ⟨x, hx, hxp, escape_of_bill hxp hbill⟩

end

#print axioms finite_test
#print axioms one_sided_test

end TritPoisson
