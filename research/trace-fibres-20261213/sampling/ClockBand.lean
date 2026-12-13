import Mathlib.Data.Nat.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
Finite scale exclusion and the clock test in ASYMMETRY §3.
The real-scale hypothesis is written as the exact integer inequality
2^n * 3^J > 10^J. No convergence or analytic estimate is assumed.
-/
namespace CorrectionSampling.ClockBand

def bit (x : ℕ) := x % 2

def T (x : ℕ) := (3^bit x * x + bit x) / 2

def state (x : ℕ) : ℕ → ℕ
  | 0 => x
  | t+1 => T (state x t)

def grade (x : ℕ) : ℕ → ℕ
  | 0 => 0
  | t+1 => grade x t + bit (state x t)

def first (x t : ℕ) := state x t = 1 ∧ ∀ u < t, state x u ≠ 1

theorem positive {x : ℕ} (hx : 0 < x) (t : ℕ) : 0 < state x t := by
  induction t with
  | zero => exact hx
  | succ t ih =>
    rw [state, T, bit]
    rcases (show state x t % 2 = 0 ∨ state x t % 2 = 1 by omega) with h|h <;>
      rw [h] <;> norm_num <;> omega

theorem prehit {x t : ℕ} (hx : 0 < x) (h : ∀ u < t, state x u ≠ 1) :
    2^t * 3^grade x t * state x t ≤ 10^grade x t * x := by
  induction t with
  | zero => simp [state, grade]
  | succ t ih =>
    have hi := ih (fun u hu => h u (by omega))
    have hp := positive hx t
    have hn := h t (by omega)
    have hs : 2 * 3^bit (state x t) * T (state x t) ≤
        10^bit (state x t) * state x t := by
      unfold T bit
      rcases (show state x t % 2 = 0 ∨ state x t % 2 = 1 by omega) with h|h <;>
        rw [h] <;> norm_num <;> omega
    rw [state, grade, pow_add, pow_add, pow_succ]
    calc
      _ = 2^t * 3^grade x t * (2 * 3^bit (state x t) * T (state x t)) := by ring
      _ ≤ _ := Nat.mul_le_mul_left _ hs
      _ = 10^bit (state x t) * (2^t * 3^grade x t * state x t) := by ring
      _ ≤ _ := Nat.mul_le_mul_left _ hi
      _ = _ := by ring

private theorem scaled_pre {x n s J t : ℕ} (hx : 0 < x) (hu : x ≤ 2^s)
    (hn : 10^J < 2^n * 3^J) (ht : ∀ u < t, state x u ≠ 1) :
    t < n+s + 2*(grade x t-J) := by
  have hp := positive hx t
  have hu' := (prehit hx ht).trans (Nat.mul_le_mul_left _ hu)
  by_contra! h
  let q := grade x t
  let d := q-J
  let e := J-q
  have he : q+e=J+d := by unfold d e; omega
  have hl : n+s + 2*d ≤ t := h
  have ha : 2^t * 3^q ≤ 10^q * 2^s :=
    (Nat.le_mul_of_pos_right _ hp).trans hu'
  have hb : 2^(n+s+2*d) * 3^(J+d) ≤ 10^(J+d) * 2^s := by
    rw [← he, pow_add (3:ℕ), pow_add (10:ℕ)]
    calc
      _ = 2^(n+s+2*d) * 3^q * 3^e := by ring
      _ ≤ 2^t * 3^q * 3^e := Nat.mul_le_mul_right _
        (Nat.mul_le_mul_right _ (Nat.pow_le_pow_right (by decide) hl))
      _ ≤ _ := Nat.mul_le_mul_right _ ha
      _ ≤ 10^q * 2^s * 10^e :=
        Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (by decide) e)
      _ = _ := by ring
  have ho : 0 < 10^d * 2^s := Nat.mul_pos (Nat.pow_pos (by decide)) (Nat.pow_pos (by decide))
  have hc : 10^(J+d) * 2^s < 2^(n+s+2*d) * 3^(J+d) := by
    calc
      _ = 10^J * (10^d * 2^s) := by rw [pow_add]; ring
      _ < 2^n * 3^J * (10^d * 2^s) := Nat.mul_lt_mul_of_pos_right hn ho
      _ ≤ 2^n * 3^J * (12^d * 2^s) := Nat.mul_le_mul_left _
        (Nat.mul_le_mul_right _ (Nat.pow_le_pow_left (by decide) d))
      _ = _ := by
        rw [pow_add, pow_add, pow_add (3:ℕ), pow_mul]
        rw [show (12:ℕ) = 2^2*3 by decide, mul_pow]
        ring
  exact (Nat.not_lt.mpr hb) hc

theorem detect {x n s J : ℕ} (hx : 0 < x) (hu : x ≤ 2^s)
    (hn : 10^J < 2^n * 3^J) (hq : grade x (n+s) ≤ J) :
    ∃ t < n+s, state x t = 1 := by
  by_contra! h
  have hi := scaled_pre hx hu hn h
  omega

private theorem cycle (x t d : ℕ) (h : state x t = 1) :
    (state x (t+d) = 1 ∧ 2*grade x (t+d) = 2*grade x t+d) ∨
    (state x (t+d) = 2 ∧ 2*grade x (t+d) = 2*grade x t+d+1) := by
  induction d with
  | zero => exact Or.inl ⟨h, rfl⟩
  | succ d ih =>
    rw [← Nat.add_assoc, state, grade]
    rcases ih with ⟨hs,hg⟩|⟨hs,hg⟩
    · right
      rw [hs, show T 1 = 2 by decide, show bit 1 = 1 by decide]
      omega
    · left
      rw [hs, show T 2 = 1 by decide, show bit 2 = 0 by decide]
      omega

private theorem clock {x h t J : ℕ} (ht : t ≤ h) (hs : state x t = 1) :
    grade x h ≤ J ↔ h + 2 * grade x t ≤ 2*J + t := by
  obtain ⟨d,rfl⟩ := Nat.exists_eq_add_of_le ht
  rcases cycle x t d hs with ⟨_,hg⟩ | ⟨_,hg⟩ <;> omega

/-- The unbounded first-hit test is equivalent to a single finite parity
grade. The expression on the right is D(x) ≥ s-l for n=2*J-l. -/
theorem exact_test {x n s J : ℕ} (hx : 0 < x) (hu : x ≤ 2^s)
    (hn : 10^J < 2^n * 3^J) :
    grade x (n+s) ≤ J ↔
      ∃ t, first x t ∧ n+s + 2*grade x t ≤ 2*J + t := by
  constructor
  · intro h
    have hhit := detect hx hu hn h
    let t := Nat.find hhit
    obtain ⟨ht,hs⟩ := Nat.find_spec hhit
    refine ⟨t, ⟨hs, ?_⟩, (clock ht.le hs).mp h⟩
    intro u hu' hsu
    have hm := Nat.find_min hhit hu'
    exact hm ⟨hu'.trans ht, hsu⟩
  · rintro ⟨t,⟨hs,hpre⟩,hc⟩
    have hi := scaled_pre hx hu hn hpre
    exact (clock (by omega : t ≤ n+s) hs).mpr hc

end CorrectionSampling.ClockBand
