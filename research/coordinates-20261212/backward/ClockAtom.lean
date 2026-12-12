import Strip

/-!
Finite clock estimates in CLOCK_ATOM.md.
The weighted estimate below uses the elementary 7/4 in place of log₂(10/3).
All time indices here count odd transitions.
-/

open OddStrip
namespace ClockAtom
noncomputable section

def time (x n : ℕ) := clk (word x n)

def rate (x n : ℕ) : ℝ := 2 ^ time x n / 4 ^ n

def residual (x n : ℕ) : ℝ := rate x n * state x n

theorem time_succ (x n : ℕ) : time x (n+1) = gap (state x n) + time x n := rfl

theorem rate_pos (x n : ℕ) : 0 < rate x n := by unfold rate; positivity

theorem state_pos {x : ℕ} (hx : Odd x) (n : ℕ) : 1 ≤ (state x n : ℝ) := by
  have ho := Nat.odd_iff.mp (state_odd hx n)
  exact_mod_cast (show 1 ≤ state x n by omega)

theorem rate_le {x : ℕ} (hx : Odd x) (n : ℕ) : rate x n ≤ residual x n := by
  exact le_mul_of_one_le_right (rate_pos x n).le (state_pos hx n)

theorem next_residual (x n : ℕ) :
    residual x (n+1) = rate x n * (3 * state x n + 1) / 4 := by
  have h : (3:ℝ) * state x n + 1 = 2 ^ gap (state x n) * state x (n+1) := by
    exact_mod_cast step_eq (state x n)
  rw [h]
  simp only [residual, rate, time_succ, pow_add, pow_succ]
  field_simp

theorem residual_mono {x : ℕ} (hx : Odd x) (n : ℕ) :
    residual x (n+1) ≤ residual x n := by
  rw [next_residual, residual]
  nlinarith [rate_pos x n, state_pos hx n]

theorem residual_le {x : ℕ} (hx : Odd x) {m n : ℕ} (hm : m ≤ n) :
    residual x n ≤ residual x m := by
  induction n, hm using Nat.le_induction with
  | base => exact le_rfl
  | succ n _ ih => exact (residual_mono hx n).trans ih

theorem bound_before {x n : ℕ} (hx : Odd x)
    (h : ∀ i < n, state x i ≠ 1) :
    residual x n ≤ x * (5/6 : ℝ)^n := by
  induction n with
  | zero => simp [residual, rate, time, word, clk, state]
  | succ n ih =>
    have hn := h n (by omega)
    have ho := Nat.odd_iff.mp (state_odd hx n)
    have hl : 3 ≤ (state x n : ℝ) := by exact_mod_cast (show 3 ≤ state x n by omega)
    have hstep : residual x (n+1) ≤ residual x n * (5/6 : ℝ) := by
      rw [next_residual, residual]
      nlinarith [rate_pos x n]
    rw [pow_succ, ← mul_assoc]
    exact hstep.trans (mul_le_mul_of_nonneg_right (ih (fun i hi => h i (by omega)))
      (by norm_num))

theorem fixed_after {x n : ℕ} (h : state x n = 1) (r : ℕ) :
    state x (n+r) = 1 ∧ rate x (n+r) = rate x n := by
  induction r with
  | zero => simp [h]
  | succ r ih =>
    have hs : state x (n+r+1) = 1 := (OddStrip.trivial h (r+1)).1
    have hr := next_residual x (n+r)
    rw [residual, hs, ih.1, ih.2] at hr
    rw [← Nat.add_assoc]
    exact ⟨hs, by linarith⟩

open Classical in
def atom (x : ℕ) : ℝ :=
  if h : ∃ i, state x i = 1 then rate x h.choose else 0

theorem atom_zero {x : ℕ} : atom x = 0 ↔ avoids x := by
  unfold atom avoids
  split
  · rename_i h
    exact iff_of_false (rate_pos _ _).ne' (fun hc => hc h.choose h.choose_spec)
  · rename_i h
    exact iff_of_true rfl (fun i hi => h ⟨i, hi⟩)

theorem atom_eq {x n : ℕ} (h : state x n = 1) : atom x = rate x n := by
  have he : ∃ i, state x i = 1 := ⟨n,h⟩
  unfold atom
  rw [dite_eq_left he]
  have h₁ := (fixed_after he.choose_spec n).2
  have h₂ := (fixed_after h he.choose).2
  rw [Nat.add_comm] at h₁
  exact h₁.symm.trans h₂

theorem atom_error {x : ℕ} (hx : Odd x) (n : ℕ) :
    |rate x n - atom x| ≤ x * (5/6 : ℝ)^n := by
  by_cases h : ∃ i ≤ n, state x i = 1
  · obtain ⟨i, hi, hs⟩ := h
    obtain ⟨r, rfl⟩ := Nat.exists_eq_add_of_le hi
    rw [atom_eq (fixed_after hs r).1, sub_self, abs_zero]
    positivity
  have hb : residual x n ≤ x * (5/6 : ℝ)^n :=
    bound_before hx (fun i hi hs => h ⟨i,hi.le,hs⟩)
  have hat : 0 ≤ atom x ∧ atom x ≤ residual x n := by
    unfold atom
    split
    · rename_i he
      have ht : n ≤ he.choose := by
        by_contra! hh
        exact h ⟨he.choose,hh.le,he.choose_spec⟩
      exact ⟨(rate_pos _ _).le, (rate_le hx _).trans (residual_le hx ht)⟩
    · exact ⟨le_rfl,(rate_pos x n).le.trans (rate_le hx n)⟩
  exact abs_le.mpr ⟨by linarith [rate_pos x n], by linarith [rate_le hx n]⟩

theorem clock_upper {x B : ℕ} (hx : Odd x) (hB : x ≤ 2^B) (n : ℕ) :
    time x n ≤ 2*n + B := by
  have hr := (rate_le hx n).trans (residual_le hx (Nat.zero_le n))
  have hz : residual x 0 = (x:ℝ) := by simp [residual, rate, time, word, clk, state]
  rw [hz, rate, div_le_iff₀ (by positivity)] at hr
  have hb : (x:ℝ) ≤ 2^B := by exact_mod_cast hB
  apply (pow_le_pow_iff_right₀ (show (1:ℝ) < 2 by norm_num)).mp
  rw [pow_add, pow_mul, show (2:ℝ)^2 = 4 by norm_num, mul_comm]
  exact hr.trans (mul_le_mul_of_nonneg_right hb (by positivity))

theorem clock_avoids {x B : ℕ} (hx : Odd x) (hB : x ≤ 2^B) (he : avoids x) (n : ℕ) :
    4*time x n ≤ 7*n + 4*B := by
  have hr := (rate_le hx n).trans (bound_before hx (fun i _ => he i))
  rw [rate, div_le_iff₀ (by positivity), mul_assoc, ← mul_pow] at hr
  have hb : (x:ℝ) ≤ 2^B := by exact_mod_cast hB
  have e := pow_le_pow_left₀ (by positivity) hr 4
  apply (pow_le_pow_iff_right₀ (show (1:ℝ) < 2 by norm_num)).mp
  rw [Nat.mul_comm 4, pow_mul, pow_add, pow_mul, Nat.mul_comm 4, pow_mul, mul_comm (((2:ℝ)^7)^n)]
  rw [mul_pow, ← pow_mul ((5/6:ℝ)*4) n 4, Nat.mul_comm n 4, pow_mul] at e
  exact e.trans (mul_le_mul (pow_le_pow_left₀ (by positivity) hb 4)
    (pow_le_pow_left₀ (by positivity) (show ((5/6:ℝ)*4)^4 ≤ 2^7 by norm_num) n)
    (by positivity) (by positivity))


def weighted (p f : ℕ → ℝ) : ℕ → ℝ
  | 0 => 0
  | n+1 => weighted p f n + p n * f n

theorem abel {s p : ℕ → ℝ} {B : ℝ} (h0 : s 0 = 0) (hb : ∀ i, s i ≤ B)
    (hp : ∀ i, 0 ≤ p i) (hd : ∀ i, p (i+1) ≤ p i) (n : ℕ) :
    weighted p (fun i => s (i+1) - s i) n ≤ p 0 * B := by
  have h : ∀ j, weighted p (fun i => s (i+1) - s i) j ≤
      p 0 * B + p j * (s j - B) := by
    intro j
    induction j with
    | zero => simp [weighted, h0]
    | succ j ih =>
      rw [weighted]
      have e := mul_le_mul_of_nonpos_right (hd j) (sub_nonpos.mpr (hb (j+1)))
      linarith
  have hneg := mul_nonpos_of_nonneg_of_nonpos (hp n) (sub_nonpos.mpr (hb n))
  exact (h n).trans (by linarith)

theorem sample_bound {x B : ℕ} (hx : Odd x) (hB : x ≤ 2^B)
    {p : ℕ → ℝ} (hp : ∀ i, 0 ≤ p i) (hd : ∀ i, p (i+1) ≤ p i)
    (n : ℕ) {d : ℝ} (h : d = 0 ∨ (avoids x ∧ d = 1/4)) :
    weighted p (fun i => (gap (state x i) : ℝ) - 2 + d) n ≤ p 0 * B := by
  let s : ℕ → ℝ := fun i => (time x i : ℝ) - (2-d)*i
  have hz : s 0 = 0 := by simp [s, time, word, clk]
  have hb : ∀ i, s i ≤ (B : ℝ) := by
    intro i
    dsimp [s]
    rcases h with h|⟨hf,h⟩
    · have e : (time x i : ℝ) ≤ 2*i + B := by exact_mod_cast clock_upper hx hB i
      rw [h]
      linarith
    · have e : 4*(time x i : ℝ) ≤ 7*i + 4*B := by exact_mod_cast clock_avoids hx hB hf i
      rw [h]
      linarith
  have eq : (fun i => (gap (state x i) : ℝ) - 2 + d) =
      (fun i => s (i+1) - s i) := by
    funext i
    dsimp [s]
    rw [time_succ]
    push_cast
    ring
  rw [eq]
  exact abel hz hb hp hd n

end
#print axioms atom_error
#print axioms atom_zero
#print axioms clock_upper
#print axioms clock_avoids
#print axioms sample_bound
end ClockAtom
