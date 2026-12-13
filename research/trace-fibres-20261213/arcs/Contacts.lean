import Mathlib.Data.Nat.ModEq
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! Finite steps of CONTACTS. The ring R in the first two results
can be the ring modulo the common divisor, with t = 2^(t_i).
The Diophantine and selection steps are written arguments. -/
namespace ArcContacts

section
variable {R : Type*} [CommRing R]
variable {x x' y y' E F t w : R} {a b c d u : ℕ}

/-- Both pairs are increasing. x and y are 3^i c_i and 3^j c_j,
with the primed version at i' and j'. -/
theorem positive (ht : w*t = 1)
    (hi : x' = 3^a*x + t*E) (hj : y' = 3^b*y + 2^u*t*F)
    (hl : y = 3^c*x) (hr : y' = 3^d*x') (he : d+a = b+c) :
    3^d*E = 2^u*F := by
  have hu : t * (3^d*E - 2^u*F) = 0 := by
    rw [hl] at hj
    rw [hi] at hr
    have h := hr.symm.trans hj
    rw [mul_add, ← mul_assoc, ← mul_assoc ((3:R)^b), ← pow_add, ← pow_add, he] at h
    linear_combination h
  have h := congrArg (w * ·) hu
  rwa [← mul_assoc, ht, one_mul, mul_zero, sub_eq_zero] at h

/-- The second indices run in reverse order. The mixed exponents are
j - i' = b+d and time(j') - time(i) = u. -/
theorem negative (ht : w*t = 1)
    (hi : x' = 3^a*x + t*E) (hj : y = 3^b*y' + 2^u*t*F)
    (hl : y = 3^c*x) (hr : y' = 3^d*x') (he : c = b+d+a) :
    3^(b+d)*E = -(2^u*F) := by
  have hu : t * (3^(b+d)*E + 2^u*F) = 0 := by
    rw [hl, hr, hi, ← mul_assoc, ← pow_add, mul_add, ← mul_assoc, ← pow_add, he] at hj
    linear_combination -hj
  have h := congrArg (w * ·) hu
  rw [← mul_assoc, ht, one_mul, mul_zero] at h
  linear_combination h

end

/-- Comparison of mixed exponents for a triple after equal rational
fractions have been forced. Time stamps v are in the order of j. -/
theorem ordered (j₁ j₂ j₃ v₁ v₂ v₃ : ℕ)
    (hne : j₁ ≠ j₂) (h13 : j₁ ≠ j₃) (h23 : j₂ ≠ j₃)
    (h12' : j₂ < j₁ → v₂ < v₁) (h13' : j₁ < j₃ → v₁ < v₃)
    (hr : max j₁ j₃ = max j₂ j₃)
    (hu : min v₁ v₂ = min v₁ v₃) : j₁ < j₂ ∧ j₂ < j₃ := by
  omega

/-- Each letter n records gap n+1. -/
def clock : List ℕ → ℕ
  | [] => 0
  | n :: l => (n+1) + clock l

def arc : List ℕ → ℕ
  | [] => 0
  | n :: l => 3^l.length + 2^(n+1) * arc l

theorem arc_odd (n : ℕ) (l : List ℕ) : arc (n :: l) % 2 = 1 := by
  have h (k : ℕ) : 3^k % 2 = 1 := by
    induction k with
    | zero => decide
    | succ k ih => rw [pow_succ, Nat.mul_mod, ih]
  rw [arc, pow_succ', mul_assoc, Nat.add_mul_mod_self_left, h]

theorem distinctOrder {a b x y : ℕ} (hx : x % 2 = 1)
    (he : 2^a * x = 2^b * y) : b ≤ a := by
  by_contra! hh
  obtain ⟨d, hd⟩ := Nat.exists_eq_add_of_le (show a+1 ≤ b by omega)
  rw [hd, add_assoc, pow_add, mul_assoc] at he
  have hm := Nat.eq_of_mul_eq_mul_left (show 0 < 2^a by positivity) he
  rw [add_comm 1, pow_succ', mul_assoc] at hm
  rw [hm, Nat.mul_mod_right] at hx
  contradiction

theorem sameWord {A B : List ℕ} (hl : A.length = B.length)
    (ht : clock A = clock B) (he : arc A = arc B) : A = B := by
  induction A generalizing B with
  | nil => cases B <;> simp_all
  | cons a A ih =>
    cases B with
    | nil => simp at hl
    | cons b B =>
      simp only [List.length_cons, Nat.succ.injEq] at hl
      rw [clock, clock] at ht
      have hh : a = b := by
        cases A with
        | nil =>
          have h : B = [] := by simpa using hl.symm
          rw [h] at ht
          omega
        | cons c A =>
          cases B with
          | nil => simp at hl
          | cons d B =>
            simp only [arc, hl] at he
            have h := Nat.add_left_cancel he
            have h₁ := distinctOrder (arc_odd c A) h
            have h₂ := distinctOrder (arc_odd d B) h.symm
            omega
      subst b
      rw [arc, arc, hl] at he
      have hc := Nat.eq_of_mul_eq_mul_left
        (show 0 < 2^(a+1) by positivity) (Nat.add_left_cancel he)
      exact congrArg (List.cons a) (ih hl (Nat.add_left_cancel ht) hc)

#print axioms positive
#print axioms negative
#print axioms ordered
#print axioms sameWord
end ArcContacts
