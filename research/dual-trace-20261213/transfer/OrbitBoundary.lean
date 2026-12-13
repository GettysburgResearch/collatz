import Std

/-!
Integer part of the centered phase-path argument in BOUNDARY.md.

A phase is written as m j / b^(j+1). Coherence says exactly that
b times the next phase differs from a times the current phase by an
integer. When this integer eventually has absolute value less than one,
the path represents the single parameter m J / a^J at *all* depths.
No limits or Fourier estimates are assumed to have been formalized.
-/

namespace OrbitBoundary

def Coherent (a b : Int) (m : Nat → Int) : Prop :=
  ∀ j, b ^ (j + 1) ∣ m (j + 1) - a * m j

def SmallTail (a b : Int) (m : Nat → Int) (J : Nat) : Prop :=
  ∀ j, J ≤ j →
    -(b ^ (j + 1)) < m (j + 1) - a * m j ∧
    m (j + 1) - a * m j < b ^ (j + 1)

private theorem multipleGap {d t : Int} (h : d ∣ t) (hne : t ≠ 0) :
    t ≤ -d ∨ d ≤ t := by
  by_cases hp : 0 < t
  · exact Or.inr (Int.le_of_dvd hp h)
  · have hn := Int.le_of_dvd (show 0 < -t by omega) (Int.dvd_neg.mpr h)
    omega

private theorem powDividesPow (b : Int) {i j : Nat} (h : i ≤ j) :
    b ^ i ∣ b ^ j := by
  have hx := Int.pow_add b i (j - i)
  rw [show i + (j - i) = j by omega] at hx
  exact ⟨_, hx⟩

/-- First distinct phases differ by at least 1/b on the circle.
The arbitrary integer t allows any lift of the difference. -/
theorem firstDifference {a b : Int} {m p : Nat → Int}
    (hm : Coherent a b m) (hp : Coherent a b p)
    (j : Nat) (same : ∀ i, i < j → m i = p i)
    (t : Int) (hne : m j - p j + t * b ^ (j + 1) ≠ 0) :
    m j - p j + t * b ^ (j + 1) ≤ -(b ^ j) ∨
    b ^ j ≤ m j - p j + t * b ^ (j + 1) := by
  have hd : b ^ j ∣ m j - p j := by
    cases j with
    | zero => rw [Int.pow_zero]; exact Int.one_dvd _
    | succ j =>
      have hh := Int.dvd_sub (hm j) (hp j)
      rw [same j (by omega)] at hh
      rw [show m (j + 1) - a * p j - (p (j + 1) - a * p j) =
        m (j + 1) - p (j + 1) by omega] at hh
      exact hh
  exact multipleGap (Int.dvd_add hd
    (Int.dvd_mul_of_dvd_right (powDividesPow b (Nat.le_succ j)))) hne

theorem exactTail {a b : Int} {m : Nat → Int} {J : Nat}
    (hm : Coherent a b m) (hs : SmallTail a b m J) (j : Nat) (hj : J ≤ j) :
    m (j + 1) = a * m j := by
  have hh := hs j hj
  by_cases he : m (j + 1) - a * m j = 0
  · omega
  · have hh' := multipleGap (hm j) he
    omega

theorem compatiblePrefix {a b : Int} {m : Nat → Int}
    (hm : Coherent a b m) {j J : Nat} (hj : j ≤ J) :
    b ^ (j + 1) ∣ a ^ J * m j - a ^ j * m J := by
  induction hj with
  | refl => simp
  | @step i hi ih =>
    have hd : b ^ (j + 1) ∣ m (i + 1) - a * m i :=
      Int.dvd_trans (powDividesPow b (Nat.succ_le_succ hi)) (hm i)
    have hh := Int.dvd_sub (Int.dvd_mul_of_dvd_right (b := a) ih)
      (Int.dvd_mul_of_dvd_right (b := a ^ j) hd)
    rw [Int.mul_sub, Int.mul_sub, Int.mul_left_comm a (a ^ j) (m i)] at hh
    rw [Int.pow_succ' a i, Int.mul_assoc]
    rw [show a * (a ^ i * m j) - a ^ j * (a * m i) -
      (a ^ j * m (i + 1) - a ^ j * (a * m i)) =
      a * (a ^ i * m j) - a ^ j * m (i + 1) by omega] at hh
    exact hh

/-- Rational parameter m J / a^J, interpreted modulo b^(j+1) by
clearing the power of a. When a is a unit these are exactly its phases. -/
theorem singleParameter {a b : Int} {m : Nat → Int} {J : Nat}
    (hm : Coherent a b m) (hs : SmallTail a b m J) (j : Nat) :
    b ^ (j + 1) ∣ a ^ J * m j - a ^ j * m J := by
  by_cases hj : j ≤ J
  · exact compatiblePrefix hm hj
  · have hi : J ≤ j := by omega
    have he : a ^ J * m j = a ^ j * m J := by
      clear hj
      induction hi with
      | refl => rfl
      | @step i hi ih =>
        rw [exactTail hm hs i hi, Int.mul_left_comm, ih, Int.pow_succ', Int.mul_assoc]
    rw [he, Int.sub_self]
    exact Int.dvd_zero _

/-- The recovered numerator stays primitive if a is invertible modulo b. -/
theorem primitive {a b : Int} {m : Nat → Int} (hm : Coherent a b m)
    (unit : ∀ x : Int, b ∣ a * x → b ∣ x) (h0 : ¬b ∣ m 0) (J : Nat) :
    ¬ b ∣ m J := by
  induction J with
  | zero => exact h0
  | succ i ih =>
    intro hh
    have hd : b ∣ m (i + 1) - a * m i := by
      have ht := hm i
      rw [Int.pow_succ] at ht
      exact Int.dvd_trans (Int.dvd_mul_left (b ^ i) b) ht
    have hf := Int.dvd_sub hh hd
    rw [show m (i + 1) - (m (i + 1) - a * m i) = a * m i by omega] at hf
    exact ih (unit _ hf)

end OrbitBoundary
