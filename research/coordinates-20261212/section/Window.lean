import Section
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! Individual terms of the projected density on a real ray.
The ray parameter is p / q and the integer seed label is x. -/
namespace Erasure.Window

def w : ℕ → ℕ → ℕ
  | 0, _ => 1
  | n+1, x => (if x%2=0 then 1 else 3) * w n (T x)

def entry (n x p q : ℕ) : Prop :=
  w n x*(x-1)*q < 2^n*p ∧ 2^n*p ≤ w n x*x*q

def lap (n x : ℕ) : Prop := steps T n x = 1 ∨ steps T n x = 2

lemma onCycle (n : ℕ) : lap n 1 ∧ lap n 2 := by
  induction n with
  | zero => simp [lap,steps]
  | succ n ih =>
    exact ⟨ih.2,ih.1⟩

lemma miss (n x : ℕ) (hx : 0 < x) (hm : ¬ lap n x) :
    2^n*9^n ≤ w n x*x*10^n := by
  induction n generalizing x with
  | zero => simpa [w] using (show 1 ≤ x from hx)
  | succ n ih =>
    have h1 : x ≠ 1 := by
      rintro rfl
      exact hm (onCycle (n+1)).1
    have hp : 0 < T x := by unfold T; split <;> omega
    have hstep : 18*T x ≤ (if x%2=0 then 1 else 3)*x*10 := by
      unfold T
      split <;> omega
    specialize ih (T x) hp hm
    rw [w, pow_succ, pow_succ, pow_succ]
    calc
      _ = (2^n*9^n)*18 := by ring
      _ ≤ w n (T x)*T x*10^n*18 := Nat.mul_le_mul_right _ ih
      _ = w n (T x)*10^n*(18*T x) := by ring
      _ ≤ _ := (Nat.mul_le_mul_left (w n (T x)*10^n) hstep).trans_eq (by ring)

lemma lower (n x : ℕ) (hx : 0 < x) (hm : ¬ lap n x) :
    2^n*9^n ≤ 2*w n x*(x-1)*10^n := by
  have h1 : x ≠ 1 := by
    rintro rfl
    exact hm (onCycle n).1
  apply (miss n x hx hm).trans
  apply Nat.mul_le_mul_right
  have h := Nat.mul_le_mul_left (w n x) (show x ≤ 2*(x-1) by omega)
  exact h.trans_eq (by ring)

lemma grow (n x : ℕ) : w n x ≤ w (n+2) x ∧
    (lap n x → w (n+2) x = 3*w n x) := by
  induction n generalizing x with
  | zero =>
    constructor
    · simp only [w]; split <;> split <;> decide
    · intro h
      change x = 1 ∨ x = 2 at h
      rcases h with rfl | rfl <;> decide
  | succ n ih =>
    obtain ⟨hl,he⟩ := ih (T x)
    change (if x%2=0 then 1 else 3)*w n (T x) ≤ (if x%2=0 then 1 else 3)*w (n+2) (T x) ∧ (lap (n+1) x → (if x%2=0 then 1 else 3)*w (n+2) (T x) = 3*((if x%2=0 then 1 else 3)*w n (T x)))
    exact ⟨Nat.mul_le_mul_left _ hl, fun h => by rw [he h]; ring⟩

theorem cutoff (n x p q : ℕ) (hx : 0 < x)
    (hu : 6*10^n*p ≤ 9^n*q)
    (h : entry n x p q ∨ entry (n+2) x (3*p) (4*q)) : lap n x := by
  by_contra hm
  have h0 := Nat.mul_le_mul_left (2^n) hu
  have h1 := Nat.mul_le_mul_right q (lower n x hx hm)
  have h2 := Nat.mul_le_mul_right q
    (Nat.mul_le_mul_right (x-1) (grow n x).1)
  rcases h with h|h
  · have l := Nat.mul_lt_mul_of_pos_right h.1 (show 0 < 10^n by positivity)
    have h3 : 0 ≤ w n x * (x - 1) * q * 10^n := Nat.zero_le _
    linarith only [h0,h1,l,h3]
  · have hp := h.1
    rw [pow_add] at hp
    have l := Nat.mul_lt_mul_of_pos_right hp (show 0 < 10^n by positivity)
    have t := Nat.mul_le_mul_right (10^n) h2
    linarith

theorem freeze (n x p q : ℕ) (hx : 0 < x)
    (hu : 6*10^n*p ≤ 9^n*q) :
    entry (n+2) x (3*p) (4*q) ↔ entry n x p q := by
  by_cases hm : lap n x
  · unfold entry
    rw [(grow n x).2 hm, pow_add]
    constructor <;> rintro ⟨ha,hb⟩ <;> constructor <;> linarith
  · constructor
    · intro h
      exact False.elim (hm (cutoff n x p q hx hu (.inr h)))
    · intro h
      exact False.elim (hm (cutoff n x p q hx hu (.inl h)))

#print axioms freeze
end Erasure.Window
