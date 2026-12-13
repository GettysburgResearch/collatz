import Mathlib.Algebra.Order.BigOperators.Ring.Finset

/-!
Finite parts of EXTRA. A bounded zero-one test on the terminal
odd integer is arbitrary. Reduction of a trit common to numerator
and denominator costs no odd step on the rational trajectory.
-/

namespace CorrectionSampling.Extra

open Finset

def oddPart (a : ℕ) : ℕ :=
  if a = 0 then 0 else if 2 ∣ a then oddPart (a/2) else a
termination_by a
decreasing_by omega

theorem oddPart_double (a : ℕ) : oddPart (2*a) = oddPart a := by
  by_cases h : a = 0
  · simp [h]
  rw [oddPart, ite_eq_right (by omega), ite_eq_left (by omega), Nat.mul_div_cancel_left _ (by decide)]

theorem oddPart_single {a : ℕ} (h : a % 2 = 1) : oddPart a = a := by
  rw [oddPart, ite_eq_right (by omega), ite_eq_right (by omega)]

def mark (f : ℕ → ℤ) : ℕ → ℕ → ℤ
  | 0, a => f (oddPart a)
  | j+1, a =>
    if 3 ∣ a then mark f j (a/3)
    else mark f j ((oddPart a + 3^j)/2)

variable (f : ℕ → ℤ)

theorem trit (j a : ℕ) : mark f (j+1) (3*a) = mark f j a := by
  rw [mark, ite_eq_left (by omega), Nat.mul_div_cancel_left _ (by decide)]

theorem double (j a : ℕ) : mark f j (2*a) = mark f j a := by
  induction j generalizing a with
  | zero => simp [mark, oddPart_double]
  | succ j ih =>
    by_cases h : 3 ∣ a
    · rw [mark, ite_eq_left (by omega), show 2*a/3 = 2*(a/3) by omega, ih,
        mark.eq_2 f a j, ite_eq_left h]
    rw [mark, ite_eq_right (by omega), oddPart_double, mark.eq_2 f a j, ite_eq_right h]

theorem odd_step {j a : ℕ} (ho : a % 2 = 1) (h : ¬ 3^(j+1) ∣ a) :
    mark f (j+1) a = mark f j ((a + 3^j)/2) := by
  induction j generalizing a with
  | zero =>
    rw [pow_one] at h
    rw [mark.eq_2 f a 0, ite_eq_right h, oddPart_single ho]
  | succ j ih =>
    by_cases h3 : 3 ∣ a
    · obtain ⟨b,rfl⟩ := h3
      rw [pow_succ', Nat.mul_dvd_mul_iff_left (by decide)] at h
      have hp : 3^j % 2 = 1 := Nat.odd_iff.mp (Odd.pow (by decide : Odd (3:ℕ)))
      rw [trit, ih (by omega) h, pow_succ',
          show (3*b + 3*3^j)/2 = 3*((b+3^j)/2) by omega, trit]
    rw [mark, ite_eq_right h3, oddPart_single ho]

def mass (g : ℕ → ℤ) (n : ℕ) : ℤ := ∑ i ∈ range n, g (i+1)

theorem add_one (g : ℕ → ℤ) (n : ℕ) : mass g (n+1) = mass g n + g (n+1) :=
  sum_range_succ (fun i => g (i+1)) n

theorem extraTrit (j n : ℕ) :
    mass (fun a => ((if 3 ∣ a then 3 else 0) - 1) * mark f (j+1) a) n =
    3 * mass (mark f j) (n/3) - mass (mark f (j+1)) n := by
  induction n with
  | zero => simp [mass]
  | succ n ih =>
    rw [add_one, ih, add_one _ n]
    by_cases h : 3 ∣ n+1
    · rw [ite_eq_left h, show (n+1)/3 = n/3+1 by omega, add_one _ (n/3),
        show mark f (j+1) (n+1) = mark f j (n/3+1) by
          rw [← trit f j (n/3+1), show 3*(n/3+1) = n+1 by omega]]
      omega
    rw [ite_eq_right h, show (n+1)/3 = n/3 by omega]
    omega

theorem shifted_mass (g : ℕ → ℤ) (n s : ℕ) :
    mass (fun a => g (s+a)) n = mass g (n+s) - mass g s := by
  rw [Nat.add_comm n s]
  unfold mass
  rw [sum_range_add]
  simp only [Nat.add_assoc, add_sub_cancel_left]

theorem bounded (hf : ∀ x, 0 ≤ f x ∧ f x ≤ 1) (j a : ℕ) :
    0 ≤ mark f j a ∧ mark f j a ≤ 1 := by
  induction j generalizing a with
  | zero => exact hf _
  | succ j ih =>
    simp only [mark]
    split <;> exact ih _

theorem bounded_mass (g : ℕ → ℤ) (hg : ∀ x, 0 ≤ g x ∧ g x ≤ 1) (n : ℕ) :
    0 ≤ mass g n ∧ mass g n ≤ n := by
  induction n with
  | zero => simp [mass]
  | succ n ih =>
    rw [add_one]
    have := hg (n+1)
    omega

theorem branches (hf : ∀ x, 0 ≤ f x ∧ f x ≤ 1) (j n : ℕ) :
    |mass (mark f (j+1)) (2*n) - mass (mark f (j+1)) n -
        mass (fun a => mark f j (3^j/2+a)) n| ≤ (↑(2*n/3^(j+1) : ℕ) : ℤ) := by
  induction n with
  | zero => simp [mass]
  | succ n ih =>
    rw [show 2*(n+1) = 2*n+1+1 by omega, add_one, add_one _ (2*n),
        show 2*n+1+1 = 2*(n+1) by omega, double, add_one _ n, add_one _ n]
    rw [abs_le] at ih ⊢
    by_cases h : 3^(j+1) ∣ (2*n+1)
    · have hl := Nat.div_lt_div_of_lt_of_dvd h (show 2*n < 2*n+1 by omega)
      have hr : (2*n+1)/3^(j+1) ≤ 2*(n+1)/3^(j+1) :=
        Nat.div_le_div_right (by omega)
      have hp := bounded f hf (j+1) (2*n+1)
      have hq := bounded f hf j (3^j/2+(n+1))
      omega
    have hp : 3^j % 2 = 1 := Nat.odd_iff.mp (Odd.pow (by decide : Odd (3:ℕ)))
    rw [odd_step f (by omega) h, show (2*n+1+3^j)/2 = 3^j/2+(n+1) by omega]
    have hr : 2*n/3^(j+1) ≤ 2*(n+1)/3^(j+1) := Nat.div_le_div_right (by omega)
    omega

theorem recurrence (hf : ∀ x, 0 ≤ f x ∧ f x ≤ 1) (j n : ℕ) :
    |mass (mark f (j+1)) (2*n) - mass (mark f (j+1)) n -
        mass (mark f j) n| ≤ (↑(2*n/3^(j+1) + 3^j/2 : ℕ) : ℤ) := by
  have hb := branches f hf j n
  rw [shifted_mass, abs_le] at hb
  have hs := bounded_mass (mark f j) (bounded f hf j) (3^j/2)
  have hn := bounded_mass (fun a => mark f j (n+a))
    (fun _ => bounded f hf j _) (3^j/2)
  rw [shifted_mass, Nat.add_comm _ n] at hn
  rw [abs_le]
  omega

#print axioms extraTrit
#print axioms recurrence

end CorrectionSampling.Extra
