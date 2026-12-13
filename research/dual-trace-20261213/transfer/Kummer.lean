import Std

/-!
Two arithmetic steps of the Kummer comparison. The extension-field
exponents are integer exponents even when the polynomials are in
characteristic three. No finite-field or analytic formalization is
assumed here.
-/

namespace Collatz.Kummer

def digit (j : Nat) : Int := ↑((3 : Nat)^j)

def exponent (M q : Nat) : List Nat → Int
  | [] => 0
  | j :: js => digit j - digit q + digit M * exponent M q js

private theorem digitBound {j M : Nat} (hj : j < M) :
    0 < digit j ∧ digit j < digit M := by
  have h := Nat.pow_lt_pow_right (a := 3) (by decide) hj
  have hp : 0 < (3 : Nat)^j := Nat.pow_pos (by decide)
  unfold digit
  omega

private theorem digitUnique {j q : Nat} (h : digit j = digit q) : j = q := by
  by_cases hj : j < q
  · have := (digitBound hj).2
    omega
  · by_cases hq : q < j
    · have := (digitBound hq).2
      omega
    · omega

private theorem smallMultiple {d t : Int} (h : d ∣ t)
    (lo : -(d-1) ≤ t) (hi : t ≤ d-1) : t = 0 := by
  by_cases hp : 0 < t
  · have := Int.le_of_dvd hp h
    omega
  · by_cases hn : 0 < -t
    · have := Int.le_of_dvd hn (Int.dvd_neg.mpr h)
      omega
    · omega

private theorem size {M q : Nat} {js : List Nat}
    (hq : q < M) (hj : ∀ j ∈ js, j < M) :
    -(digit M ^ js.length - 1) ≤ exponent M q js ∧
    exponent M q js ≤ digit M ^ js.length - 1 := by
  induction js with
  | nil => simp [exponent]
  | cons j js ih =>
    have hd := digitBound (hj j (by simp))
    have hq' := digitBound hq
    have ht := ih (by intro i hi; exact hj i (by simp [hi]))
    have hp : 0 ≤ digit M := by omega
    have hlo := Int.mul_le_mul_of_nonneg_left ht.1 hp
    have hhi := Int.mul_le_mul_of_nonneg_left ht.2 hp
    rw [Int.mul_neg, Int.mul_sub, Int.mul_one] at hlo
    rw [Int.mul_sub, Int.mul_one] at hhi
    rw [List.length_cons, Int.pow_succ', exponent]
    omega

theorem survivingExponent {M q : Nat} {js : List Nat}
    (hq : q < M) (hj : ∀ j ∈ js, j < M)
    (h : digit M ^ js.length - 1 ∣ exponent M q js) :
    exponent M q js = 0 := by
  cases js with
  | nil => rfl
  | cons j js =>
    have hd := digitBound (hj j (by simp))
    have hq' := digitBound hq
    have ht := size (js := js) hq (by intro i hi; exact hj i (by simp [hi]))
    have hp : 0 ≤ digit M := by omega
    have hlo := Int.mul_le_mul_of_nonneg_left ht.1 hp
    have hhi := Int.mul_le_mul_of_nonneg_left ht.2 hp
    rw [Int.mul_neg, Int.mul_sub, Int.mul_one] at hlo
    rw [Int.mul_sub, Int.mul_one] at hhi
    apply smallMultiple h <;> rw [List.length_cons, Int.pow_succ', exponent] <;> omega

private theorem zeroDigits {M q : Nat} {js : List Nat}
    (hq : q < M) (hj : ∀ j ∈ js, j < M)
    (he : exponent M q js = 0) : ∀ j ∈ js, j = q := by
  induction js with
  | nil => simp
  | cons j js ih =>
    have hd := digitBound (hj j (by simp))
    have hq' := digitBound hq
    rw [exponent] at he
    have hv : digit M ∣ digit j - digit q :=
      ⟨-exponent M q js, by rw [Int.mul_neg]; omega⟩
    have hl := smallMultiple hv (by omega) (by omega)
    have hm : digit j = digit q := by omega
    have ht : exponent M q js = 0 :=
      Int.eq_of_mul_eq_mul_left (a := digit M) (by omega) (by rw [Int.mul_zero]; omega)
    have hh := ih (by intro i hi; exact hj i (by simp [hi])) ht
    intro i hi
    rcases List.mem_cons.mp hi with rfl | h
    · exact digitUnique hm
    · exact hh i h

/-- A term survives the complete multiplicative sum exactly when every
one of its extension positions has the designated grade. -/
theorem extensionGrade {M q : Nat} {js : List Nat}
    (hq : q < M) (hj : ∀ j ∈ js, j < M) :
    digit M ^ js.length - 1 ∣ exponent M q js ↔ ∀ j ∈ js, j = q := by
  constructor
  · intro h
    exact zeroDigits hq hj (survivingExponent hq hj h)
  · intro hall
    suffices exponent M q js = 0 by rw [this]; exact Int.dvd_zero _
    clear hj
    induction js with
    | nil => rfl
    | cons j js ih =>
      have ht := ih (by intro i hi; exact hall i (by simp [hi]))
      rw [exponent, hall j (by simp), ht]
      simp

/-- One lifting step for a coefficient whose leading term is a cube
and whose remaining terms form three times an integral polynomial. -/
theorem liftCubic {x y u v : Int} (e : Nat)
    (hx : (3 : Int)^(e+1) ∣ x-y) (hu : (3 : Int)^(e+1) ∣ u-v) :
    (3 : Int)^(e+2) ∣ (x^3 + 3*u) - (y^3 + 3*v) := by
  have hm : (3 : Int) ∣ x-y := by
    rw [Int.pow_succ'] at hx
    exact Int.dvd_trans (Int.dvd_mul_right _ _) hx
  obtain ⟨t, ht⟩ := hm
  obtain ⟨s, hs⟩ := hx
  obtain ⟨w, hw⟩ := hu
  refine ⟨s * (t*(x+2*y)+y*y) + w, ?_⟩
  have h1 : x*x+x*y+y*y = 3 * (t*(x+2*y)+y*y) := by grind
  have h2 : x^3 - y^3 = (x-y)*(x*x+x*y+y*y) := by grind
  rw [show x^3 + 3*u - (y^3+3*v) = x^3-y^3+3*(u-v) by grind,
      h2, h1, hs, hw, Int.pow_succ 3 (e+1)]
  grind

end Collatz.Kummer
