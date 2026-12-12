import Mathlib.Data.Int.ModEq
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
Integer lift histories for the random-clock analysis. The phase
x i below has a common scale d, so the actual phase is (x i)/d.
Only integer statements are used.
-/
namespace OrdinaryDescent.ClockLift

def total (r : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | n + 1 => total r n + r n

def shift (L : ℕ) (r : ℕ → ℕ) (a : ℕ → ℤ) : ℕ → ℤ
  | 0 => 0
  | n + 1 => 2^L * shift L r a n + 3^(total r n) * a n

def Hist (d : ℤ) (L : ℕ) (r : ℕ → ℕ) (a x : ℕ → ℤ) (n : ℕ) : Prop :=
  ∀ i < n, (3:ℤ)^(r i)*x (i+1)=2^L*x i+d*a i

theorem transport {d : ℤ} {L n : ℕ} {r : ℕ → ℕ} {a x : ℕ → ℤ}
    (hx : Hist d L r a x n) :
    (3:ℤ)^(total r n)*x n=2^(L*n)*x 0+d*shift L r a n := by
  induction n with
  | zero => simp [total, shift]
  | succ n ih =>
    have h := ih (fun i hi => hx i (by omega))
    rw [total, pow_add, mul_assoc, hx n (by omega), shift, Nat.mul_succ, pow_add]
    linear_combination 2^L * h

theorem total_pos (r : ℕ → ℕ) {n : ℕ} (h : 0<n) : r 0 ≤ total r n := by
  induction n with
  | zero => omega
  | succ n ih =>
    rw [total]
    by_cases hn : n = 0
    · subst n; simp [total]
    · have := ih (by omega)
      omega

theorem shift_mod (L : ℕ) (r : ℕ → ℕ) (a : ℕ → ℤ) (n : ℕ) :
    shift L r a (n+1) ≡ 2^(L*n)*a 0 [ZMOD (3:ℤ)^(r 0)] := by
  induction n with
  | zero => simp [shift,total]
  | succ n ih =>
    rw [shift, Nat.mul_succ, pow_add, mul_comm ((2:ℤ)^(L*n)),mul_assoc]
    have h : (3:ℤ)^(total r (n+1))*a (n+1) ≡ 0 [ZMOD (3:ℤ)^(r 0)] :=
      Int.modEq_zero_iff_dvd.mpr (dvd_mul_of_dvd_left
        (pow_dvd_pow 3 (total_pos r (by omega))) _)
    simpa only [add_zero] using (ih.mul_left (2^L)).add h

theorem cancel_two {u v : ℤ} {l r : ℕ}
    (h : (2:ℤ)^l*u ≡ 2^l*v [ZMOD (3:ℤ)^r]) : u ≡ v [ZMOD (3:ℤ)^r] := by
  obtain ⟨w,hw⟩ : ∃ w : ℤ, (2:ℤ)^l*w ≡ 1 [ZMOD (3:ℤ)^r] := by
    simpa using Int.mod_coprime ((show Nat.Coprime 2 3 by decide).pow l r)
  have t := h.mul_left w
  rw [← mul_assoc, ← mul_assoc, mul_comm w] at t
  simpa using ((hw.mul_right u).symm.trans (t.trans (hw.mul_right v)))

/-- Even with different clocks after step zero, the integer difference
used in CUTS cannot vanish, or be zero modulo the first denominator. -/
theorem persist (L n : ℕ) (r s : ℕ → ℕ) (a b : ℕ → ℤ)
    (h : r 0 = s 0) (ha : ¬ a 0 ≡ b 0 [ZMOD (3:ℤ)^(r 0)]) :
    ¬ shift L r a (n+1) ≡ shift L s b (n+1) [ZMOD (3:ℤ)^(r 0)] := by
  intro hi
  have hl := shift_mod L r a n
  have hr := shift_mod L s b n
  rw [← h] at hr
  exact ha (cancel_two (hl.symm.trans (hi.trans hr)))

theorem two_futures {d : ℤ} {L n : ℕ} {r s : ℕ → ℕ} {a b x y : ℕ → ℤ}
    (hd : d ≠ 0) (h0 : x 0 = y 0) (h : r 0 = s 0)
    (hx : Hist d L r a x (n+1)) (hy : Hist d L s b y (n+1))
    (ha : ¬ a 0 ≡ b 0 [ZMOD (3:ℤ)^(r 0)]) :
    (3:ℤ)^(total r (n+1))*x (n+1) ≠ 3^(total s (n+1))*y (n+1) := by
  rw [transport hx, transport hy,h0]
  intro he
  have heq := mul_left_cancel₀ hd (add_left_cancel he)
  exact persist L n r s a b h ha (heq ▸ Int.ModEq.rfl)

#print axioms transport
#print axioms total_pos
#print axioms shift_mod
#print axioms cancel_two
#print axioms persist
#print axioms two_futures
end OrdinaryDescent.ClockLift
