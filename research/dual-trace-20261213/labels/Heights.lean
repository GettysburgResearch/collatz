import Std

/-!
Arithmetic for CROSSING §§2–4.
For spatial normalization use a positive rational exponent b / h.
The block heights in §4 are integers. When q is fixed, their
upper estimate only involves the preceding O(q) shifts.
The estimates of function-field heights are external hypotheses.
-/

namespace Collatz.ShiftHeights

theorem floor_diff (b h e n : Nat) (hh : 0 < h) :
    (b*e)/h + (b*n)/h ≤ (b*(e+n))/h := by
  rw [Nat.le_div_iff_mul_le hh, Nat.add_mul, Nat.mul_add]
  exact Nat.add_le_add (Nat.div_mul_le_self _ _) (Nat.div_mul_le_self _ _)

theorem no_roots (b h b₀ b₁ e n : Nat) (hh : 0 < h)
    (hdrop : b₀*h ≤ b₁*h + b*n) :
    b₀ + (b*e)/h ≤ b₁ + (b*(e+n))/h := by
  have ha : b₀ - b₁ ≤ (b*n)/h := by
    rw [Nat.le_div_iff_mul_le hh, Nat.sub_mul]
    omega
  have hb := floor_diff b h e n hh
  omega

/-- If two points achieve the minimum slope 3/2 in a three-variable
relation, their indices are zero and two. Unused middle variables may
be assigned an arbitrary sufficiently large exponent. -/
theorem three (x y z : Nat)
    (tie : (2*x = 2*y+3 ∧ 2*x ≤ 2*z+6) ∨
           (2*x = 2*z+6 ∧ 2*x ≤ 2*y+3) ∨
           (2*y+3 = 2*z+6 ∧ 2*y+3 ≤ 2*x)) :
    x = z + 3 ∧ x ≤ y + 1 := by
  omega

/-- At the middle and last spatial cutoffs, clearing integer powers
gives strict inequalities even at the limiting drop. -/
theorem three_spatial (x y z : Nat)
    (h : x = z + 3 ∧ x ≤ y + 1) :
    2^x < 3 * 2^y ∧ 2^x < 3^2 * 2^z := by
  constructor
  · have hb : 2^x ≤ 2^(y+1) := Nat.pow_le_pow_right (by decide) h.2
    rw [Nat.pow_succ] at hb
    have : 0 < 2^y := Nat.two_pow_pos _
    omega
  · rw [h.1, Nat.pow_add]
    have : 0 < 2^z := Nat.two_pow_pos _
    omega

/-- A nonempty list of heights in a fixed finite window has a largest one. -/
private theorem maxPrefix (D : Nat → Nat) (n : Nat) :
    ∃ i, i ≤ n ∧ ∀ j, j ≤ n → D j ≤ D i := by
  induction n with
  | zero => exact ⟨0, (Nat.le_refl _), fun j hj => by simp [Nat.eq_zero_of_le_zero hj]⟩
  | succ n ih =>
    obtain ⟨i, hi, h⟩ := ih
    by_cases hd : D i ≤ D (n+1)
    · refine ⟨n+1, (Nat.le_refl _), ?_⟩
      intro j hj
      by_cases he : j = n+1
      · subst j
        exact Nat.le_refl _
      · exact Nat.le_trans (h j (by omega)) hd
    · refine ⟨i, by omega, ?_⟩
      intro j hj
      by_cases he : j = n+1
      · subst j
        omega
      · exact h j (by omega)

/-- Integer version of a strict contraction in a bounded window.
All heights vanish eventually. -/
theorem window_zero (D : Nat → Nat) (start width : Nat)
    (h : ∀ n, start ≤ n → D n ≠ 0 →
          ∃ i, i < n ∧ n ≤ i + width ∧ D n < D i) :
    ∃ s, ∀ n, s ≤ n → D n = 0 := by
  obtain ⟨i, hi, hmax⟩ := maxPrefix D start
  have bounded : ∀ n, D n ≤ D i := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      by_cases hs : n ≤ start
      · exact hmax _ hs
      by_cases hz : D n = 0
      · omega
      obtain ⟨j, hj, _, hg⟩ := h n (by omega) hz
      exact Nat.le_trans (Nat.le_of_lt hg) (ih j hj)
  have reduce : ∀ k, (∃ s, ∀ n, s ≤ n → D n ≤ k) →
      ∃ s, ∀ n, s ≤ n → D n = 0 := by
    intro k
    induction k with
    | zero =>
      rintro ⟨s, hs⟩
      exact ⟨s, fun n hn => Nat.eq_zero_of_le_zero (hs n hn)⟩
    | succ k ih =>
      rintro ⟨s, hs⟩
      apply ih
      refine ⟨s + width + start, ?_⟩
      intro n hn
      by_cases hz : D n = 0
      · omega
      obtain ⟨j, _, hj, hg⟩ := h n (by omega) hz
      have := hs j (by omega)
      omega
  exact reduce (D i) ⟨0, fun n _ => bounded n⟩

/-- After clearing the height bound, a factor a/b strictly below
one in the estimate of §4 is incompatible with positive heights. -/
theorem no_positive_heights (D : Nat → Nat) (start width a b : Nat)
    (lt : a < b) (positive : ∀ n, 0 < D n)
    (bound : ∀ n, start ≤ n →
      ∃ j, j < n ∧ n ≤ j + width ∧ b * D n ≤ a * D j) : False := by
  have h : ∀ n, start ≤ n → D n ≠ 0 →
          ∃ j, j < n ∧ n ≤ j + width ∧ D n < D j := by
    intro n hn _
    obtain ⟨j, hj, hw, hg⟩ := bound n hn
    refine ⟨j, hj, hw, ?_⟩
    apply Nat.lt_of_not_ge
    intro he
    have ha := Nat.mul_le_mul_left a he
    have hb := Nat.mul_lt_mul_of_pos_right lt (positive n)
    omega
  obtain ⟨s, hs⟩ := window_zero D start width h
  exact Nat.ne_of_gt (positive s) (hs s (Nat.le_refl _))

end Collatz.ShiftHeights

#print axioms Collatz.ShiftHeights.no_roots
#print axioms Collatz.ShiftHeights.three_spatial
#print axioms Collatz.ShiftHeights.no_positive_heights
