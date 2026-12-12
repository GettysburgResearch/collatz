import Mathlib.Tactic.Ring

/-!
Finite word geometry for the ternary trace decomposition.
Lists below are stored in physical order, the reverse of the
outer-first affine words in TERNARY_TRACE.md. Thus the last
minimum cut becomes a first maximum cut. The offset is the
numerator of the real intercept with denominator 2^length.
-/

namespace Collatz.TritTrace

abbrev Word := List Bool

def degree : Word → Nat
  | [] => 0
  | b :: w => degree w + if b then 1 else 0

def offset : Word → Nat
  | [] => 0
  | b :: w => 2 * offset w + if b then 3 ^ degree w else 0

theorem degree_append (u v : Word) :
    degree (u ++ v) = degree u + degree v := by
  induction u with
  | nil => simp [degree]
  | cons b u ih =>
    simp only [List.cons_append, degree, ih]
    omega

theorem offset_append (u v : Word) :
    offset (u ++ v) = 2 ^ u.length * offset v + 3 ^ degree v * offset u := by
  induction u with
  | nil => simp [offset]
  | cons b u ih =>
    simp only [List.cons_append, offset, ih, degree_append, Nat.pow_add,
      List.length_cons, Nat.pow_succ]
    cases b <;> simp only [Bool.false_eq_true, ↓reduceIte] <;> ring

def Carries (w : Word) (x y : Nat) : Prop :=
  2 ^ w.length * y = 3 ^ degree w * x + offset w

theorem carries_append {u v : Word} {x y z : Nat}
    (hu : Carries u x y) (hv : Carries v y z) : Carries (u ++ v) x z := by
  unfold Carries at *
  rw [List.length_append, degree_append, offset_append, Nat.pow_add, Nat.pow_add,
      Nat.mul_assoc, hv, Nat.mul_add, Nat.mul_left_comm, hu]
  ring

private theorem pow3_odd (n : Nat) : 3 ^ n % 2 = 1 := by
  rw [Nat.pow_mod]
  simp

theorem offset_digit (b : Bool) (w : Word) :
    offset (b :: w) % 2 = if b then 1 else 0 := by
  have := pow3_odd (degree w)
  cases b <;> simp only [offset, Bool.false_eq_true, ↓reduceIte] <;> omega

theorem offset_injective {u v : Word} (hl : u.length = v.length)
    (hd : degree u = degree v) (he : offset u = offset v) : u = v := by
  induction u generalizing v with
  | nil => cases v <;> simp_all
  | cons b u ih =>
    cases v with
    | nil => simp at hl
    | cons c v =>
      have hb : b = c := by
        have h := congrArg (fun m : Nat => m % 2) he
        change offset (b :: u) % 2 = offset (c :: v) % 2 at h
        rw [offset_digit, offset_digit] at h
        cases b <;> cases c <;> simp_all
      subst c
      simp only [degree] at hd
      have hd' : degree u = degree v := by omega
      simp only [offset, hd'] at he
      simp only [List.length_cons] at hl
      have h := ih (v := v) (by omega) hd' (by omega)
      exact congrArg (List.cons b) h

theorem cylinder_spacing {u v : Word} (hl : u.length = v.length)
    (hd : degree u = degree v) (hne : u ≠ v)
    (he : offset u % 3 ^ degree u = offset v % 3 ^ degree u) :
    offset u + 3 ^ degree u ≤ offset v ∨ offset v + 3 ^ degree u ≤ offset u := by
  let m := 3 ^ degree u
  have h₁ := Nat.mod_add_div (offset u) m
  have h₂ := Nat.mod_add_div (offset v) m
  have h₃ : offset u % m = offset v % m := he
  rcases Nat.lt_trichotomy (offset u / m) (offset v / m) with h | h | h
  · have h' := Nat.mul_le_mul_left m (show offset u / m + 1 ≤ offset v / m from h)
    rw [Nat.mul_succ] at h'
    left
    change offset u + m ≤ offset v
    omega
  · rw [h] at h₁
    exact False.elim (hne (offset_injective hl hd (by omega)))
  · have h' := Nat.mul_le_mul_left m (show offset v / m + 1 ≤ offset u / m from h)
    rw [Nat.mul_succ] at h'
    right
    change offset v + m ≤ offset u
    omega

def score (w : Word) : Int := 22 * (w.length : Int) - 35 * (degree w : Int)

theorem score_append (u v : Word) : score (u ++ v) = score u + score v := by
  unfold score
  rw [List.length_append, degree_append]
  omega

def Strict (w : Word) : Prop :=
  ∀ i, i < w.length → score (w.take i) < score w

def Nonpositive (w : Word) : Prop :=
  ∀ i, i ≤ w.length → score (w.take i) ≤ 0

def Cut (w : Word) (k : Nat) : Prop :=
  k ≤ w.length ∧ Strict (w.take k) ∧ Nonpositive (w.drop k)

private theorem prefix_max (w : Word) (N : Nat) :
    ∃ k, k ≤ N ∧ (∀ i, i < k → score (w.take i) < score (w.take k)) ∧
      ∀ i, i ≤ N → score (w.take i) ≤ score (w.take k) := by
  induction N with
  | zero =>
    refine ⟨0, Nat.le_refl _, ?_, ?_⟩
    · intro i hi; omega
    · intro i hi
      rw [show i = 0 by omega]
  | succ N ih =>
    obtain ⟨k,hk,hs,hm⟩ := ih
    by_cases he : score (w.take k) < score (w.take (N+1))
    · refine ⟨N+1, Nat.le_refl _, ?_, ?_⟩
      · intro i hi; exact Int.lt_of_le_of_lt (hm i (by omega)) he
      · intro i hi
        rcases Nat.eq_or_lt_of_le hi with h | h
        · rw [h]
        · exact Int.le_trans (hm i (by omega)) (Int.le_of_lt he)
    · refine ⟨k, by omega, hs, ?_⟩
      intro i hi
      rcases Nat.eq_or_lt_of_le hi with h | h
      · rw [h]; omega
      · exact hm i (by omega)

theorem cut_exists (w : Word) : ∃ k, Cut w k := by
  obtain ⟨k, hk, hs, hm⟩ := prefix_max w w.length
  refine ⟨k, hk, ?_, ?_⟩
  · intro i hi
    rw [List.length_take_of_le hk] at hi
    rw [List.take_take, Nat.min_eq_left (by omega)]
    exact hs i hi
  · intro i hi
    rw [List.length_drop] at hi
    have h := hm (k+i) (by omega)
    rw [List.take_add, score_append] at h
    omega

private theorem cut_order {w : Word} {k l : Nat}
    (hk : Cut w k) (hl : Cut w l) : l ≤ k := by
  by_cases hh : k < l
  · obtain ⟨m, he⟩ := Nat.exists_eq_add_of_le (Nat.le_of_lt hh)
    have hl' := hl.1
    have hs := hl.2.1 k (by rw [List.length_take_of_le hl']; exact hh)
    have hn := hk.2.2 m (by rw [List.length_drop]; omega)
    rw [List.take_take, Nat.min_eq_left (by omega), he, List.take_add, score_append] at hs
    omega
  · omega

theorem cut_unique {w : Word} {k l : Nat}
    (hk : Cut w k) (hl : Cut w l) : k = l :=
  Nat.le_antisymm (cut_order hl hk) (cut_order hk hl)

theorem cut_grade_bound {w : Word} (h : Nonpositive w) :
    22 * w.length ≤ 35 * degree w := by
  have hm := h w.length (Nat.le_refl _)
  rw [List.take_of_length_le (Nat.le_refl _)] at hm
  unfold score at hm
  omega

#print axioms carries_append
#print axioms cylinder_spacing
#print axioms cut_exists
#print axioms cut_unique
#print axioms cut_grade_bound
end Collatz.TritTrace
