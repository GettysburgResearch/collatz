import Mathlib.Data.Int.Basic
import Mathlib.Data.Nat.Basic

/-!
Backward decoding and the disjointness needed for the shifted octave.
A shifted digit at an exceptional site has coefficient -1. The regular
coefficient is 2. The choice of coefficient is shared by all paths.
-/

namespace FoldedTags

def Bit (w : ℤ) : Prop := 0 ≤ w ∧ w ≤ 1

def Letter (a b : ℤ) : Prop := Bit a ∧ Bit b ∧ a ≤ b

def Difference (d : ℤ) : Prop := -1 ≤ d ∧ d ≤ 1

theorem digit {a b c H K d e : ℤ} (hc : c = 2 ∨ c = -1)
    (hd : Difference d) (he : Difference e)
    (h : a = 3*H + c*d) (k : b = 3*K + c*e) (heq : a = b) :
    d = e ∧ H = K := by
  unfold Difference at hd he
  rcases hc with rfl | rfl <;> omega

/-- A date's bit is determined in both paths at nonzero activity. -/
theorem bit_recovery {a b x y : ℤ} (ha : Bit a) (hb : Bit b)
    (hx : Bit x) (hy : Bit y) (hd : a-b = x-y) (hne : a-b ≠ 0) :
    a = x ∧ b = y := by
  unfold Bit at *
  omega

def carry (a b : ℤ) : ℤ := 3*a + 2*b

/-- On 12 the whole pair of words is determined at nonzero activity. -/
theorem letter_recovery {a b c d f g x y : ℤ}
    (hab : Letter a b) (hcd : Letter c d)
    (hfg : Letter f g) (hxy : Letter x y)
    (hd : carry a b - carry c d = carry f g - carry x y)
    (hne : carry a b - carry c d ≠ 0) :
    a = f ∧ b = g ∧ c = x ∧ d = y := by
  unfold Letter at *
  unfold Bit at *
  unfold carry at *
  omega

/-- For a fixed winding calendar q and coefficient calendar c, equality
at the anchor forces equality throughout the past, including the signed
differences of the exceptional bits. The integers q(i) need not be fixed
powers of two for this direction. -/
theorem past (n : ℕ) (q c H K d e : ℕ → ℤ)
    (hc : ∀ i < n, c i = 2 ∨ c i = -1)
    (hd : ∀ i < n, Difference (d i))
    (he : ∀ i < n, Difference (e i))
    (h : ∀ i < n, q i * H (i+1) = 3*H i + c i*d i)
    (k : ∀ i < n, q i * K (i+1) = 3*K i + c i*e i)
    (heq : H n = K n) :
    ∀ i < n, d i = e i ∧ H i = K i := by
  induction n with
  | zero => intro i hi; omega
  | succ n ih =>
    have last := digit (hc n (by omega)) (hd n (by omega))
      (he n (by omega)) (h n (by omega)) (k n (by omega))
      (congrArg (fun z => q n*z) heq)
    intro i hi
    by_cases hh : i = n
    · exact hh.symm ▸ last
    · exact ih (fun j hj => hc j (by omega)) (fun j hj => hd j (by omega))
        (fun j hj => he j (by omega)) (fun j hj => h j (by omega))
        (fun j hj => k j (by omega)) last.2 i (by omega)

end FoldedTags
