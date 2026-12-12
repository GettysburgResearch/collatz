import Mathlib.Data.Int.ModEq
import Mathlib.Tactic.Ring

/-!
At date n+1 three specified starts still have no pair equal in both
state and grade iff the first arm is -1 modulo 2^n. This is the
deterministic exceptional family in TRIPLES.md.
-/

namespace TripleTrap

abbrev Arm := ℤ × ℤ

def step (a : Arm) : Arm :=
  if a.1 % 2 = 0 then (a.1 / 2, a.2) else ((3*a.1 + 1)/2, a.2+1)

def run : ℕ → Arm → Arm
  | 0, a => a
  | n+1, a => run n (step a)

def Alive (n : ℕ) (a b c : Arm) : Prop :=
  run n a ≠ run n b ∧ run n a ≠ run n c ∧ run n b ≠ run n c

def Delay (n : ℕ) (x g : ℤ) : Prop :=
  Alive n (x,g) (3*x+2,g+1) (9*x+8,g+2)

theorem immediate (n : ℕ) (x g : ℤ) :
    ¬Alive (n+1) (x,g) (3*x+1,g+1) (9*x+4,g+2) := by
  intro h
  have h₁ : x % 2 = 0 ∨ x % 2 = 1 := by omega
  rcases h₁ with h₁|h₁
  · apply h.2.2
    simp only [run]
    apply congrArg (run n)
    simp only [step]
    split <;> split <;> simp only [Prod.mk.injEq] <;> omega
  · apply h.1
    simp only [run]
    apply congrArg (run n)
    simp only [step]
    split <;> split <;> simp only [Prod.mk.injEq] <;> omega

theorem delay_even (n : ℕ) (x g : ℤ) (h : x % 2 = 0) :
    Delay (n+1) x g ↔ Alive n (x/2,g) (3*(x/2)+1,g+1) (9*(x/2)+4,g+2) := by
  have h₁ : step (x,g) = (x/2,g) := by simp [step,h]
  have h₂ : step (3*x+2,g+1) = (3*(x/2)+1,g+1) := by
    simp only [step]; split <;> simp only [Prod.mk.injEq, and_true] <;> omega
  have h₃ : step (9*x+8,g+2) = (9*(x/2)+4,g+2) := by
    simp only [step]; split <;> simp only [Prod.mk.injEq, and_true] <;> omega
  simp only [Delay, Alive, run, h₁, h₂, h₃]

theorem delay_odd (n : ℕ) (x g : ℤ) (h : x % 2 = 1) :
    Delay (n+1) x g ↔ Delay n ((3*x+1)/2) (g+1) := by
  have h₁ : step (x,g) = ((3*x+1)/2,g+1) := by simp [step,h]
  have h₂ : step (3*x+2,g+1) = (3*((3*x+1)/2)+2,g+1+1) := by
    simp only [step]; split <;> simp only [Prod.mk.injEq, and_true] <;> omega
  have h₃ : step (9*x+8,g+2) = (9*((3*x+1)/2)+8,g+1+2) := by
    simp only [step]; split <;> simp only [Prod.mk.injEq] <;> omega
  simp only [Delay, Alive, run, h₁, h₂, h₃]

theorem cancel_three (n : ℕ) (z : ℤ) :
    (2:ℤ)^n ∣ 3*z ↔ (2:ℤ)^n ∣ z := by
  induction n generalizing z with
  | zero => simp
  | succ n ih =>
    constructor
    · intro h
      have he := dvd_trans (dvd_pow_self (2:ℤ) (Nat.succ_ne_zero n)) h
      obtain ⟨t,rfl⟩ : (2:ℤ) ∣ z := by omega
      rw [pow_succ', mul_left_comm] at h
      rw [pow_succ']
      exact mul_dvd_mul_left _ ((ih t).mp ((Int.mul_dvd_mul_iff_left (by decide : (2:ℤ) ≠ 0)).mp h))
    · exact fun h => dvd_mul_of_dvd_right h _

theorem survival (n : ℕ) (x g : ℤ) :
    Delay (n+1) x g ↔ (2:ℤ)^n ∣ x+1 := by
  induction n generalizing x g with
  | zero =>
    rcases (show x % 2 = 0 ∨ x % 2 = 1 by omega) with he|ho
    · rw [delay_even 0 x g he]; simp [Alive, run]
    · rw [delay_odd 0 x g ho]; simp [Delay, Alive, run]
  | succ n ih =>
    rcases (show x % 2 = 0 ∨ x % 2 = 1 by omega) with he|ho
    · rw [delay_even (n+1) x g he]
      have h₁ := immediate n (x/2) g
      have h₂ : ¬ (2:ℤ)^(n+1) ∣ x+1 := by
        intro h
        have := dvd_trans (dvd_pow_self (2:ℤ) (Nat.succ_ne_zero n)) h
        omega
      simp [h₁,h₂]
    · rw [delay_odd (n+1) x g ho, ih]
      let z := (x+1)/2
      rw [show (3*x+1)/2+1 = 3*z by dsimp [z]; omega,
          show x+1 = 2*z by dsimp [z]; omega, pow_succ', cancel_three]
      exact (Int.mul_dvd_mul_iff_left (by decide : (2:ℤ) ≠ 0)).symm

theorem mersenne (m : ℕ) (g : ℤ) :
    Delay (m+1) (2^m-1) g ∧ ¬Delay (m+2) (2^m-1) g := by
  rw [survival, survival (m+1), sub_add_cancel, pow_succ]
  have hp : (2:ℤ)^m ≠ 0 := pow_ne_zero _ (by decide)
  refine ⟨dvd_refl _, ?_⟩
  intro h
  have h₁ : (2:ℤ) ∣ 1 := (Int.mul_dvd_mul_iff_left hp).mp (by simpa using h)
  omega

#print axioms immediate
#print axioms survival
#print axioms mersenne

end TripleTrap
