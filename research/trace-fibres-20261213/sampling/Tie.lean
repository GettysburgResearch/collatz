import Mathlib.Data.Int.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
The five fair decisions in OVERLAP §4. The signed shortcut map starts at
x and 3*x+c with a grade lead of one on the second walk. For every offset c
some residue class of x modulo 32 forces equal grades but unequal states
by date five. The statement is purely finite.
-/
namespace CorrectionSampling.Tie

def bit (x : ℤ) : ℕ := (x % 2).toNat

def T (x : ℤ) : ℤ := (3^bit x * x + bit x) / 2

def state (x : ℤ) : ℕ → ℤ
  | 0 => x
  | t+1 => state (T x) t

def count (x : ℤ) : ℕ → ℕ
  | 0 => 0
  | t+1 => bit x + count (T x) t

def Split (n j : ℕ) (c x : ℤ) :=
  ∃ t ≤ n, count x t = j + count (3^j*x+c) t ∧ state x t ≠ state (3^j*x+c) t

inductive Reach : ℕ → ℕ → ℤ → Prop where
  | done {n : ℕ} {c : ℤ} (hc : c ≠ 0) : Reach n 0 c
  | step {n j j' : ℕ} {c c' : ℤ} (e f : ℕ) (he : e ≤ 1)
      (hf : (e+c) % 2 = f) (hj : j'+e = j+f)
      (hc : 2*c' = 3^f*c + f - 3^j'*e)
      (next : Reach n j' c') : Reach (n+1) j c

private theorem odd_offset (c : ℤ) (ho : c%2 = 1) : Reach 4 1 c := by
  by_cases h : c = 1
  · subst c
    apply Reach.step (j' := 2) (c' := 2) 0 1 (by decide) (by decide)
      (by decide) (by decide)
    apply Reach.step (j' := 2) (c' := 1) 0 0 (by decide) (by decide)
      (by decide) (by decide)
    apply Reach.step (j' := 1) (c' := -1) 1 0 (by decide) (by decide)
      (by decide) (by decide)
    apply Reach.step (j' := 0) (c' := -1) 1 0 (by decide) (by decide)
      (by decide) (by decide)
    exact Reach.done (by decide)
  · apply Reach.step (j' := 0) (c' := (c-1)/2) 1 0 (by decide) (by omega)
      (by decide) (by norm_num; omega)
    exact Reach.done (by omega)

theorem steer (c : ℤ) : Reach 5 1 c := by
  by_cases h : c%2 = 1
  · have hr := odd_offset c h
    cases hr with
    | step e f he hf hj hc hnext =>
      apply Reach.step e f he hf hj hc
      have extend {n j : ℕ} {d : ℤ} (ha : Reach n j d) : Reach (n+1) j d := by
        induction ha with
        | done hd => exact Reach.done hd
        | step u v hu hv hj' hc' _ ih => exact Reach.step u v hu hv hj' hc' ih
      exact extend hnext
  · by_cases h0 : c % 4 = 0
    · apply Reach.step (j' := 1) (c' := (3*c-2)/2) 1 1 (by decide) (by omega)
        (by decide) (by norm_num; omega)
      exact odd_offset _ (by omega)
    · apply Reach.step (j' := 1) (c' := c/2) 0 0 (by decide) (by omega)
        (by decide) (by norm_num; omega)
      exact odd_offset _ (by omega)

private theorem double_T (x : ℤ) : 2*T x = 3^bit x*x + bit x := by
  unfold T
  have h : (bit x = 0 ∧ x%2 = 0) ∨ (bit x = 1 ∧ x%2 = 1) := by
    unfold bit
    omega
  rcases h with ⟨h,hx⟩ | ⟨h,hx⟩ <;> rw [h] <;> norm_num <;> omega

private theorem odd_pow (j : ℕ) : (3:ℤ)^j % 2 = 1 := by
  induction j with
  | zero => decide
  | succ j ih =>
    rw [pow_succ]
    omega

private theorem branch {n j j' e f : ℕ} {c c' x : ℤ}
    (hx : x % 2 = e) (hf : (e+c) % 2 = f) (hj : j'+e = j+f)
    (hc : 2*c' = 3^f*c + f - 3^j'*e)
    (hs : Split n j' c' (T x)) : Split (n+1) j c x := by
  have hb : bit x = e := by unfold bit; omega
  have hy : bit (3^j*x+c) = f := by
    have hm : ((3:ℤ)^j*x+c)%2 = (e+c)%2 := by
      rw [Int.add_emod, Int.mul_emod, odd_pow j, one_mul, hx]
      rw [Int.add_emod (e:ℤ) c]
    unfold bit
    omega
  have heq : T (3^j*x+c) = 3^j'*T x+c' := by
    apply Int.eq_of_mul_eq_mul_left (by decide : (2:ℤ) ≠ 0)
    rw [double_T, hy]
    calc
      _ = 3^(j+f)*x + 3^f*c + f := by rw [pow_add]; ring
      _ = 3^j'*(3^e*x + e) + 2*c' := by rw [← hj, pow_add, hc]; ring
      _ = _ := by rw [← hb, ← double_T]; ring
  obtain ⟨t,ht,hcount,hstate⟩ := hs
  refine ⟨t+1, Nat.succ_le_succ ht, ?_, ?_⟩
  · rw [count, count, hb, hy, heq]
    omega
  · rw [state, state, heq]
    exact hstate

private theorem realize (e n : ℕ) (p : ℤ) (he : e ≤ 1) (hn : n < 5) :
    ∃ r : ℤ, ∀ l : ℤ, let x := r+2^(n+1)*l;
                        x % 2 = e ∧ ∃ u : ℤ, T x = p+2^n*u := by
  have he' : e = 0 ∨ e = 1 := by omega
  rcases he' with rfl | rfl
  · refine ⟨2*p, fun l => ?_⟩
    dsimp
    rw [pow_succ]
    have hb : bit (2*p+2^n*2*l) = 0 := by
      unfold bit
      rw [mul_right_comm ((2:ℤ)^n) 2 l]
      omega
    refine ⟨?_, l, ?_⟩
    · rw [mul_right_comm ((2:ℤ)^n) 2 l]
      omega
    · rw [T,hb]
      norm_num
      rw [mul_right_comm ((2:ℤ)^n) 2 l]
      omega
  · refine ⟨43*(2*p-1), fun l => ?_⟩
    dsimp
    rw [pow_succ]
    have hb : bit (43*(2*p-1)+2^n*2*l) = 1 := by
      unfold bit
      rw [mul_right_comm ((2:ℤ)^n) 2 l]
      omega
    refine ⟨?_, 2^(6-n)*(2*p-1)+3*l, ?_⟩
    · rw [mul_right_comm ((2:ℤ)^n) 2 l]
      omega
    · apply Int.eq_of_mul_eq_mul_left (by decide : (2:ℤ) ≠ 0)
      rw [double_T, hb, mul_add ((2:ℤ)^n), ← mul_assoc ((2:ℤ)^n), ← pow_add,
        Nat.add_sub_of_le (by omega : n ≤ 6)]
      norm_num
      ring

theorem cylinder {n j : ℕ} {c : ℤ} (h : Reach n j c) (hn : n ≤ 5) :
    ∃ r : ℤ, ∀ l : ℤ, Split n j c (r+2^n*l) := by
  induction h with
  | done hc =>
    refine ⟨0, fun l => ⟨0, Nat.zero_le _, rfl, ?_⟩⟩
    simp [state, hc]
  | @step n j j' c c' e f he hf hj hc _ ih =>
    obtain ⟨p,hp⟩ := ih (by omega)
    obtain ⟨r,hr⟩ := realize e n p he (by omega)
    refine ⟨r, fun l => ?_⟩
    obtain ⟨hx,u,hu⟩ := hr l
    apply branch hx hf hj hc
    rw [hu]
    exact hp u

theorem five (c : ℤ) :
    ∃ r : ℤ, ∀ l : ℤ, ∃ t ≤ 5, count (r+32*l) t = 1 + count (3*(r+32*l)+c) t ∧
      state (r+32*l) t ≠ state (3*(r+32*l)+c) t := by
  simpa [Split] using cylinder (steer c) (by decide)

end CorrectionSampling.Tie
