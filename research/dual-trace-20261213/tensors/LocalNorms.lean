import Std

/-! Integer calculations for LOCAL_NORMS.md, §§2–3.
Words are chronological. The mark is the integer I in
2^r y = 3^a x + I, with grade a.
-/

namespace LocalNorms

def grade : List Bool → Nat
  | [] => 0
  | b :: w => grade w + b.toNat

def mark : List Bool → Nat
  | [] => 0
  | b :: w => 3 ^ grade w * b.toNat + 2 * mark w

theorem grade_append (u v : List Bool) :
    grade (u ++ v) = grade u + grade v := by
  induction u with
  | nil => simp [grade]
  | cons b u ih => simp only [List.cons_append, grade, ih]; omega

theorem mark_append (u v : List Bool) :
    mark (u ++ v) = 3 ^ grade v * mark u + 2 ^ u.length * mark v := by
  induction u with
  | nil => simp [mark]
  | cons b u ih =>
    simp only [List.cons_append, mark, grade_append, ih,
      List.length_cons, Nat.pow_add, Nat.pow_succ 2]
    grind

theorem odd_pow (a : Nat) : 3 ^ a % 2 = 1 := by
  induction a with
  | zero => decide
  | succ a ih => rw [Nat.pow_succ]; omega

theorem mark_bit (b : Bool) (w : List Bool) :
    mark (b :: w) % 2 = b.toNat := by
  have h := odd_pow (grade w)
  cases b <;> simp [mark] <;> omega

/-- At a fixed grade and length, a mark modulo 2^length
already determines the word. -/
theorem mark_injective (u v : List Bool) (hl : u.length = v.length)
    (hg : grade u = grade v) (l : Int)
    (he : (mark u : Int) = mark v + 2 ^ u.length * l) : u = v := by
  induction u generalizing v with
  | nil => cases v <;> simp_all
  | cons b u ih =>
    cases v with
    | nil => simp at hl
    | cons c v =>
      rw [List.length_cons, Int.pow_succ', Int.mul_assoc] at he
      have hbit : b.toNat = c.toNat := by
        have h1 := mark_bit b u
        have h2 := mark_bit c v
        omega
      have hb : b = c := by cases b <;> cases c <;> simp_all
      subst c
      simp only [grade] at hg
      have hg' : grade u = grade v := by omega
      simp only [mark, hg'] at he
      exact congrArg (List.cons b) (ih v (by simpa using hl) hg' (by omega))

theorem swap (u v : List Bool) :
    grade (u ++ false :: true :: v) = grade (u ++ true :: false :: v) ∧
    mark (u ++ false :: true :: v) =
      mark (u ++ true :: false :: v) + 2 ^ u.length * 3 ^ grade v := by
  rw [grade_append, grade_append, mark_append, mark_append]
  simp only [grade, mark, Bool.toNat]
  grind

private theorem unique_multiple (D z : Int) (hD : 0 < D)
    (lo : -D < D*z) (hi : D*z < D) : z = 0 := by
  rcases Int.lt_trichotomy z 0 with hn | he | hp
  · have h := Int.mul_le_mul_of_nonneg_left (show z ≤ -1 by omega) (by omega : 0 ≤ D)
    omega
  · exact he
  · have h := Int.mul_le_mul_of_nonneg_left (show 1 ≤ z by omega) (by omega : 0 ≤ D)
    omega

/-- The two exact implications for nearest integers on the inactive
sites. D is a common integer denominator for the two phase values.
Use a = 2, b ∈ {1,3}, L = 10 for single steps, or a = 4,
b ∈ {1,3,9}, L = 100 for the disjoint-pair test. -/
theorem inactive_step (D p q n m a b L : Int) (hD : 0 < D)
    (hab : (a = 2 ∧ (b = 1 ∨ b = 3) ∧ L = 10) ∨
           (a = 4 ∧ (b = 1 ∨ b = 3 ∨ b = 9) ∧ L = 100))
    (hp : -D < L*(p-D*n) ∧ L*(p-D*n) < D)
    (hq : -D < L*(q-D*m) ∧ L*(q-D*m) < D)
    (h : a*p = b*q) : a*n = b*m := by
  have h' : D*(a*n-b*m) = b*(q-D*m)-a*(p-D*n) := by grind
  suffices a*n-b*m = 0 by omega
  apply unique_multiple D _ hD
  all_goals
    rw [h']
    rcases hab with ⟨rfl, (rfl | rfl), rfl⟩ | ⟨rfl, (rfl | rfl | rfl), rfl⟩ <;>
      omega

/-- A quiet interval forces the same scaled rational at its two ends. -/
def quiet (D : Int) : List Bool → Int → Int → Int → Int → Prop
  | [], p, n, q, m => p = q ∧ n = m ∧ -D < 10*(p-D*n) ∧ 10*(p-D*n) < D
  | b :: w, p, n, q, m =>
    -D < 10*(p-D*n) ∧ 10*(p-D*n) < D ∧
    ∃ r k, 2*p = 3 ^ b.toNat * r ∧ quiet D w r k q m

theorem quiet_start {D p n q m : Int} {w : List Bool}
    (h : quiet D w p n q m) : -D < 10*(p-D*n) ∧ 10*(p-D*n) < D := by
  cases w with
  | nil => exact h.2.2
  | cons _ _ => exact ⟨h.1, h.2.1⟩

theorem quiet_run (D : Int) (hD : 0 < D) (w : List Bool) (p n q m : Int)
    (h : quiet D w p n q m) : 2 ^ w.length * n = 3 ^ grade w * m := by
  induction w generalizing p n with
  | nil => simpa [grade] using h.2.1
  | cons b w ih =>
    have hp := quiet_start h
    obtain ⟨r,k,hr,hk⟩ := h.2.2
    have he : 2*n = 3 ^ b.toNat * k :=
      inactive_step D p r n k 2 (3 ^ b.toNat) 10 hD
        (by cases b <;> decide) hp (quiet_start hk) hr
    rw [List.length_cons, grade, Int.pow_succ, Int.mul_assoc, he,
        Int.mul_left_comm, ih r k hk, Int.pow_add]
    ac_rfl

#print axioms LocalNorms.mark_append
#print axioms LocalNorms.mark_injective
#print axioms LocalNorms.swap
#print axioms LocalNorms.inactive_step
#print axioms LocalNorms.quiet_run

end LocalNorms
