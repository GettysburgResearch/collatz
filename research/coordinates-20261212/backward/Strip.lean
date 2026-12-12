import Mathlib.Data.Nat.ModEq
import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
Odd inverse gaps, an ordinary decoding of the trit condition, and a
pointwise reduction using a thin strip. See STRIP.md for the random law.
All lists are in outermost-first order. A gap contains at least one bit.
-/

namespace OddStrip

noncomputable section

theorem exists_gap (x : ℕ) : ∃ k y : ℕ, Odd y ∧ 3 * x + 1 = 2 ^ k * y :=
  Nat.exists_eq_two_pow_mul_odd (by omega)

def gap (x : ℕ) := (exists_gap x).choose

def step (x : ℕ) := (exists_gap x).choose_spec.choose

theorem step_odd (x : ℕ) : Odd (step x) := (exists_gap x).choose_spec.choose_spec.1

theorem step_eq (x : ℕ) : 3 * x + 1 = 2 ^ gap x * step x :=
  (exists_gap x).choose_spec.choose_spec.2

theorem gap_pos {x : ℕ} (hx : Odd x) : 0 < gap x := by
  have h := step_eq x
  have ho := step_odd x
  rw [Nat.odd_iff] at hx ho
  by_contra! hv
  rw [show gap x = 0 by omega, pow_zero, one_mul] at h
  omega

theorem no_shift {k l u v : ℕ} (hu : Odd u) (h : 2^k*u = 2^l*v) : l ≤ k := by
  by_contra! hlt
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hlt
  rw [pow_add, pow_succ, mul_assoc, mul_assoc] at h
  have e := Nat.mul_left_cancel (Nat.pow_pos (by decide : 0 < 2)) h
  apply hu.not_two_dvd_nat
  rw [e]
  exact dvd_mul_right 2 _

theorem exact_gap {x y k : ℕ} (hy : Odd y) (h : 2 ^ k * y = 1 + 3 * x) :
    gap x = k ∧ step x = y := by
  have h' : 2 ^ gap x * step x = 2 ^ k * y := by rw [← step_eq, h, add_comm]
  have hk := le_antisymm (no_shift hy h'.symm) (no_shift (step_odd x) h')
  rw [hk] at h'
  exact ⟨hk, Nat.mul_left_cancel (by positivity) h'⟩

def state (x : ℕ) : ℕ → ℕ
  | 0 => x
  | n + 1 => step (state x n)

def word (x : ℕ) : ℕ → List ℕ
  | 0 => []
  | n + 1 => gap (state x n) :: word x n

def legal (w : List ℕ) := ∀ k ∈ w, 0 < k

def clk : List ℕ → ℕ
  | [] => 0
  | k :: w => k + clk w

def intercept : List ℕ → ℕ
  | [] => 0
  | _ :: w => 3 * intercept w + 2 ^ clk w

def trit (w : List ℕ) (m : ℕ) := 2 ^ clk w * m ≡ intercept w [MOD 3 ^ w.length]

@[simp] theorem word_length (x n : ℕ) : (word x n).length = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [word, ih]

theorem state_odd {x : ℕ} (hx : Odd x) (n : ℕ) : Odd (state x n) := by
  cases n with
  | zero => exact hx
  | succ n => exact step_odd _

theorem word_legal {x : ℕ} (hx : Odd x) (n : ℕ) : legal (word x n) := by
  induction n with
  | zero => simp [word, legal]
  | succ n ih =>
    intro k hk
    rcases List.mem_cons.mp hk with rfl | hh
    · exact gap_pos (state_odd hx _)
    · exact ih k hh

theorem aligned (x n : ℕ) :
    2 ^ clk (word x n) * state x n = intercept (word x n) + 3 ^ n * x := by
  induction n with
  | zero => simp [word, clk, state, intercept]
  | succ n ih =>
    simp only [word, state, clk, intercept]
    rw [pow_add, mul_comm (2 ^ gap _), mul_assoc, ← step_eq, pow_succ]
    calc
      _ = 3 * (2 ^ clk (word x n) * state x n) + 2 ^ clk (word x n) := by ring
      _ = _ := by rw [ih]; ring

theorem word_trit (x n : ℕ) : trit (word x n) (state x n) := by
  unfold trit
  rw [aligned, word_length, Nat.add_modulus_mul_modEq_iff]

theorem split_trit {w : List ℕ} {k m : ℕ} (hk : 0 < k) (hm : Odd m)
    (h : trit (k :: w) m) :
    ∃ z, Odd z ∧ 2 ^ k * m = 1 + 3 * z ∧ trit w z := by
  simp only [trit, clk, intercept, List.length_cons] at h
  rw [pow_add (2 : ℕ) k, mul_comm (2 ^ k), mul_assoc, pow_succ', add_comm (3 * intercept w)] at h
  have hp : 2 ^ k * m ≡ 1 [MOD 3] := by
    have h1 := Nat.ModEq.of_mul_right (3 ^ w.length) h
    rw [Nat.modEq_add_modulus_mul_iff] at h1
    apply Nat.ModEq.cancel_left_of_coprime (show Nat.gcd 3 (2 ^ clk w) = 1 from
      (show Nat.Coprime 3 2 by decide).pow_right _)
    simpa using h1
  have hpos : 1 ≤ 2 ^ k * m := by
    have hm' := Nat.odd_iff.mp hm
    have : 0 < m := by omega
    exact Nat.mul_pos (by positivity) this
  obtain ⟨z, hz⟩ := (Nat.modEq_iff_exists_eq_add hpos).mp hp.symm
  refine ⟨z, ?_, hz, ?_⟩
  · rw [Nat.odd_iff]
    obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hk.ne'
    rw [pow_succ', mul_assoc] at hz
    omega
  · rw [hz, show 2 ^ clk w * (1 + 3 * z) = 2 ^ clk w + 3 * (2 ^ clk w * z) by ring] at h
    exact Nat.ModEq.mul_left_cancel' (by decide : (3:ℕ) ≠ 0)
      (Nat.ModEq.add_left_cancel' (2 ^ clk w) h)

theorem decode {w : List ℕ} {m : ℕ} (hw : legal w) (hm : Odd m) (h : trit w m) :
    ∃ x, Odd x ∧ word x w.length = w ∧ state x w.length = m := by
  induction w generalizing m with
  | nil => exact ⟨m, hm, rfl, rfl⟩
  | cons k w ih =>
    obtain ⟨z, hz, e, ht⟩ := split_trit (hw k List.mem_cons_self) hm h
    have hl : legal w := fun i hi => hw i (List.mem_cons_of_mem _ hi)
    obtain ⟨x, hx, ew, es⟩ := ih hl hz ht
    obtain ⟨ek, em⟩ := exact_gap hm e
    exact ⟨x, hx, by simp [word, es, ew, ek], by simp [state, es, em]⟩

theorem unique {x y n : ℕ} (hw : word x n = word y n) (hm : state x n = state y n) :
    x = y := by
  have h := aligned x n
  rw [hw, hm, aligned] at h
  exact Nat.mul_left_cancel (by positivity) (Nat.add_left_cancel h.symm)

/-- Real slope and continuation. -/
def slope (w : List ℕ) : ℝ := 3 ^ w.length / 2 ^ clk w

def value (w : List ℕ) (t : ℝ) : ℝ :=
  (intercept w + 3 ^ w.length * t) / 2 ^ clk w

theorem slope_pos (w : List ℕ) : 0 < slope w := by unfold slope; positivity

theorem affine (x n : ℕ) (t : ℝ) :
    value (word x n) t = state x n + slope (word x n) * (t - x) := by
  have h : (2 : ℝ) ^ clk (word x n) * state x n =
      intercept (word x n) + (3 : ℝ) ^ n * x := by exact_mod_cast aligned x n
  unfold value slope
  rw [word_length]
  field_simp
  linarith

theorem scaled (x n : ℕ) :
    slope (word x (n + 1)) * (3 * state x n + 1) =
      3 * slope (word x n) * state x (n + 1) := by
  have h : (3 : ℝ) * state x n + 1 = 2 ^ gap (state x n) * state x (n+1) := by
    exact_mod_cast step_eq (state x n)
  rw [h]
  simp only [slope, word, List.length_cons, clk, pow_succ, pow_add]
  field_simp

/-- No derivative or multiplicity assumptions, just ordinary gaps. -/
def avoids (x : ℕ) := ∀ n, state x n ≠ 1

theorem greater {x : ℕ} (hx : Odd x) (he : avoids x) (n : ℕ) : (3 : ℝ) ≤ state x n := by
  have ho := Nat.odd_iff.mp (state_odd hx n)
  have hn := he n
  exact_mod_cast (show 3 ≤ state x n by omega)

theorem lower {x : ℕ} (hx : Odd x) (he : avoids x) (n : ℕ) :
    (9/10 : ℝ) ^ n * state x n ≤ x * slope (word x n) := by
  induction n with
  | zero => simp [state, slope, word, clk]
  | succ n ih =>
    have h := greater hx he n
    have hp : (0:ℝ) ≤ state x (n+1) := by positivity
    apply le_of_mul_le_mul_right _ (show 0 < 3 * (state x n : ℝ) + 1 by positivity)
    rw [pow_succ, mul_assoc (x : ℝ), scaled]
    have hh : (9 / 10 : ℝ) * (3 * state x n + 1) ≤ 3 * state x n := by linarith
    calc
      _ = (9/10 : ℝ) ^ n * state x (n+1) * (9/10 * (3 * state x n + 1)) := by ring
      _ ≤ (9/10 : ℝ) ^ n * state x (n+1) * (3 * state x n) :=
        mul_le_mul_of_nonneg_left hh (by positivity)
      _ = ((9/10 : ℝ)^n * state x n) * (3 * state x (n+1)) := by ring
      _ ≤ (x * slope (word x n)) * (3 * state x (n+1)) :=
        mul_le_mul_of_nonneg_right ih (by positivity)
      _ = _ := by ring

theorem trivial {x t : ℕ} (ht : state x t = 1) (r : ℕ) :
    state x (t+r) = 1 ∧ slope (word x (t+r)) = slope (word x t) * (3/4) ^ r := by
  induction r with
  | zero => exact ⟨ht, by simp⟩
  | succ r ih =>
    have h1 := (exact_gap (x := 1) (y := 1) (k := 2) (by decide) (by decide)).2
    have hy : state x (t+r+1) = 1 := by rw [state, ih.1, h1]
    refine ⟨hy, ?_⟩
    have h := scaled x (t+r)
    rw [hy, ih.1, ih.2] at h
    rw [pow_succ, ← Nat.add_assoc]
    norm_num at h
    linarith

/-- The lower edge has parameter a and the upper edge b.
    K is an exclusive cap on the independent real seed t. -/
def seen (K : ℕ) (q a b : ℝ) (n : ℕ) :=
  ∃ w m, w.length = n ∧ legal w ∧ Odd m ∧ trit w m ∧
    ∃ t : ℝ, 0 < t ∧ t < K ∧
      m + q^n * a < value w t ∧ value w t < m + q^n * b

def fits (K x : ℕ) (q a : ℝ) (n : ℕ) :=
  q^n * a < slope (word x n) * (K - (x : ℝ))

theorem seen_iff {K n : ℕ} {q a b : ℝ} (hq : 0 < q) (ha : 0 < a) (hab : a < b) :
    seen K q a b n ↔ ∃ x < K, Odd x ∧ fits K x q a n := by
  constructor
  · rintro ⟨w, m, hn, hw, hm, hc, t, _, hK, h1, _⟩
    obtain ⟨x, hx, ew, es⟩ := decode hw hm hc
    rw [hn] at ew es
    rw [← ew, ← es, affine] at h1
    have hp := slope_pos (word x n)
    have h0 : 0 < q ^ n * a := by positivity
    have h : q^n * a < slope (word x n) * (K - (x:ℝ)) :=
      lt_trans (by linarith : q^n * a < slope (word x n) * (t - x))
        (mul_lt_mul_of_pos_left (sub_lt_sub_right hK _) hp)
    refine ⟨x, ?_, hx, h⟩
    by_contra! hle
    have hle' : (K:ℝ) ≤ x := by exact_mod_cast hle
    exact (not_lt_of_ge (mul_nonpos_of_nonneg_of_nonpos hp.le
      (sub_nonpos.mpr hle'))) (h0.trans h)
  · rintro ⟨x, _, hx, hc⟩
    refine ⟨word x n, state x n, word_length _ _, word_legal hx _, state_odd hx _,
      word_trit _ _, ?_⟩
    unfold fits at hc
    obtain ⟨r, h1, h2⟩ := exists_between (lt_min hc
      (mul_lt_mul_of_pos_left hab (show 0 < q^n by positivity)))
    have hp := slope_pos (word x n)
    have hr : 0 < r := lt_trans (by positivity) h1
    refine ⟨x + r / slope (word x n), by positivity, ?_, ?_⟩
    · have h := (div_lt_iff₀ hp).mpr (by
        rw [mul_comm]
        exact lt_of_lt_of_le h2 (min_le_left _ _))
      linarith
    · rw [affine, add_sub_cancel_left, mul_div_cancel₀ _ hp.ne']
      exact ⟨by linarith, by linarith [lt_of_lt_of_le h2 (min_le_right _ _)]⟩

theorem small_ratio {r d : ℝ} (hr : 0 < r) (hr1 : r < 1) (hd : 0 < d) :
    ∃ N : ℕ, ∀ n ≥ N, r^n < d := by
  obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one hd hr1
  exact ⟨N, fun _ hn => lt_of_le_of_lt (pow_le_pow_of_le_one hr.le hr1.le hn) hN⟩

theorem decided {x K : ℕ} (hx : Odd x) (hK : x < K) {q a : ℝ} (ha : 0 < a)
    (hq : 3/4 < q) (hq' : q < 9/10) :
    ∃ N : ℕ, ∀ n ≥ N, fits K x q a n ↔ avoids x := by
  have hK' : 0 < (K : ℝ) - x := sub_pos.mpr (by exact_mod_cast hK)
  have hx' : (0:ℝ) < x := by
    have := Nat.odd_iff.mp hx
    exact_mod_cast (show 0 < x by omega)
  have hq0 : 0 < q := by linarith
  by_cases he : avoids x
  · obtain ⟨N, hN⟩ := small_ratio (r := q/(9/10)) (by positivity)
      (by rw [div_lt_one (by norm_num : (0:ℝ)<9/10)]; exact hq')
      (show 0 < 3 * ((K:ℝ) - x) / (x * a) by positivity)
    refine ⟨N, fun n hn => ⟨fun _ => he, fun _ => ?_⟩⟩
    have h := hN n hn
    rw [div_pow, div_lt_div_iff₀ (by positivity) (by positivity)] at h
    have h3 := mul_le_mul_of_nonneg_left (greater hx he n)
      (show 0 ≤ (9/10:ℝ)^n by positivity)
    have h4 := mul_le_mul_of_nonneg_right (h3.trans (lower hx he n)) hK'.le
    unfold fits
    apply lt_of_mul_lt_mul_left _ hx'.le
    linarith
  · unfold avoids at he
    push Not at he
    obtain ⟨t, ht⟩ := he
    have hp := slope_pos (word x t)
    obtain ⟨N, hN⟩ := small_ratio (r := (3/4)/q) (by positivity)
      ((div_lt_one hq0).mpr hq)
      (show 0 < q^t * a / (slope (word x t) * ((K:ℝ) - x)) by positivity)
    refine ⟨t+N, fun n hn => ⟨fun h => ?_, fun h => False.elim (h t ht)⟩⟩
    obtain ⟨r, rfl⟩ := Nat.exists_eq_add_of_le (show t ≤ n by omega)
    have hh := hN r (by omega)
    rw [div_pow, div_lt_div_iff₀ (by positivity) (by positivity)] at hh
    unfold fits at h
    rw [(trivial ht r).2, pow_add] at h
    exfalso
    linarith

/-- Simultaneous stabilization at every fixed real cap K. -/
theorem uniform_decision (K : ℕ) {q a : ℝ} (ha : 0 < a)
    (hq : 3/4 < q) (hq' : q < 9/10) :
    ∃ N : ℕ, ∀ n ≥ N, ∀ x < K, Odd x → (fits K x q a n ↔ avoids x) := by
  suffices h : ∀ k ≤ K, ∃ N : ℕ, ∀ n ≥ N, ∀ x < k, Odd x →
      (fits K x q a n ↔ avoids x) from h K le_rfl
  intro k
  induction k with
  | zero => exact fun _ => ⟨0, by intros; omega⟩
  | succ k ih =>
    intro hk
    obtain ⟨M, hM⟩ := ih (by omega)
    by_cases he : Odd k
    · obtain ⟨N, hN⟩ := decided he (show k < K by omega) ha hq hq'
      refine ⟨max M N, ?_⟩
      intro n hn x hx ho
      rcases Nat.eq_or_lt_of_le (show x ≤ k by omega) with rfl | h
      · exact hN n (by omega)
      · exact hM n (by omega) x h ho
    · refine ⟨M, ?_⟩
      intro n hn x hx ho
      have : x ≠ k := fun h => he (h ▸ ho)
      exact hM n hn x (by omega) ho

theorem eventual_strip (K : ℕ) {q a b : ℝ} (ha : 0 < a) (hab : a < b)
    (hq : 3/4 < q) (hq' : q < 9/10) :
    ∃ N : ℕ, ∀ n ≥ N, seen K q a b n ↔ ∃ x < K, Odd x ∧ avoids x := by
  obtain ⟨N,hN⟩ := uniform_decision K ha hq hq'
  refine ⟨N, fun n hn => ?_⟩
  rw [seen_iff (by linarith) ha hab]
  constructor
  · rintro ⟨x,hx,ho,h⟩
    exact ⟨x,hx,ho,(hN n hn x hx ho).mp h⟩
  · rintro ⟨x,hx,ho,h⟩
    exact ⟨x,hx,ho,(hN n hn x hx ho).mpr h⟩

theorem criterion {q a b : ℝ} (ha : 0 < a) (hab : a < b)
    (hq : 3/4 < q) (hq' : q < 9/10) :
    (∀ x, Odd x → ∃ n, state x n = 1) ↔
    (∀ K M : ℕ, ∃ n ≥ M, ¬ seen K q a b n) := by
  constructor
  · intro conv K M
    obtain ⟨N, hN⟩ := eventual_strip K ha hab hq hq'
    refine ⟨max N M, by omega, fun h => ?_⟩
    obtain ⟨x, _, hx, he⟩ := (hN _ (le_max_left N M)).mp h
    obtain ⟨n, hn⟩ := conv x hx
    exact he n hn
  · intro h x hx
    obtain ⟨N, hN⟩ := eventual_strip (x+1) ha hab hq hq'
    obtain ⟨n, hn, e⟩ := h (x+1) N
    by_contra! hno
    exact e ((hN n hn).mpr ⟨x, by omega, hx, hno⟩)

end

#print axioms decode
#print axioms unique
#print axioms seen_iff
#print axioms uniform_decision
#print axioms criterion

end OddStrip
