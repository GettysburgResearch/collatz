import Mathlib.Tactic.Ring

/-! Unique ladder cuts and reversed prefixes for STRICT_PRESSURE.md.
Words in this file are outermost first. -/

namespace Collatz.StrictPressure

abbrev Word := List Bool

def grade : Word → Nat
  | [] => 0
  | b :: w => grade w + if b then 1 else 0

def score (w : Word) : Int := 3 * w.length - 5 * (grade w : Int)

theorem grade_append (u v : Word) : grade (u ++ v) = grade u + grade v := by
  induction u with
  | nil => simp [grade]
  | cons b u ih =>
    simp only [List.cons_append, grade, ih]
    omega

theorem score_append (u v : Word) : score (u ++ v) = score u + score v := by
  unfold score
  rw [List.length_append, grade_append]
  omega

def Strict (w : Word) : Prop :=
  ∀ i, 0 < i → i ≤ w.length → 0 < score (w.take i)

def Block (w : Word) : Prop :=
  0 < score w ∧ ∀ i, 0 < i → i ≤ w.length → score w ≤ score (w.take i)

def Cut (w : Word) (k : Nat) : Prop :=
  0 < k ∧ k ≤ w.length ∧ Block (w.take k) ∧ Strict (w.drop k)

theorem block_bound {w : Word} (h : Block w) :
    1 ≤ score w ∧ score w ≤ 3 := by
  have hp := h.1
  have hl : 0 < w.length := by unfold score at hp; omega
  have hx := h.2 1 (by decide) hl
  have hx' : score (w.take 1) ≤ 3 := by
    unfold score
    rw [List.length_take]
    omega
  omega

theorem block_proper_suffix {w : Word} (h : Block w) {i : Nat}
    (hi : 0 < i) (hl : i ≤ w.length) : score (w.drop i) ≤ 0 := by
  have h₁ := h.2 i hi hl
  have h₂ := score_append (w.take i) (w.drop i)
  rw [List.take_append_drop] at h₂
  omega

theorem strict_append {u v : Word} (hu : Block u) (hv : Strict v) :
    Strict (u ++ v) := by
  intro i hi hl
  rw [List.length_append] at hl
  by_cases h : i ≤ u.length
  · rw [List.take_append_of_le_length h]
    exact Int.lt_of_lt_of_le hu.1 (hu.2 i hi h)
  · have hh := hv (i - u.length) (by omega) (by omega)
    rw [← Nat.add_sub_of_le (show u.length ≤ i by omega), List.take_add,
        List.take_left, List.drop_left, score_append]
    exact Int.add_pos hu.1 hh

private theorem last_minimum (w : Word) (N : Nat) (hn : 0 < N) :
    ∃ k, 0 < k ∧ k ≤ N ∧
      (∀ i, 0 < i → i ≤ N → score (w.take k) ≤ score (w.take i)) ∧
        ∀ i, k < i → i ≤ N → score (w.take k) < score (w.take i) := by
  induction N with
  | zero => omega
  | succ N ih =>
    by_cases hn' : 0 < N
    · obtain ⟨k,hk,hkn,hm,ht⟩ := ih hn'
      by_cases hc : score (w.take (N + 1)) ≤ score (w.take k)
      · refine ⟨N+1, hn, Nat.le_refl _, ?_, ?_⟩
        · intro i hi hi'
          rcases Nat.eq_or_lt_of_le hi' with he | he
          · rw [he]
          · exact Int.le_trans hc (hm i hi (by omega))
        · intro i hi hi'; omega
      · refine ⟨k,hk,by omega,?_,?_⟩
        · intro i hi hi'
          rcases Nat.eq_or_lt_of_le hi' with he | he
          · rw [he]; omega
          · exact hm i hi (by omega)
        · intro i hi hi'
          rcases Nat.eq_or_lt_of_le hi' with he | he
          · rw [he]; omega
          · exact ht i hi (by omega)
    · refine ⟨N+1, hn, Nat.le_refl _, ?_, ?_⟩
      · intro i hi hi'; rw [show i = N+1 by omega]
      · intro i hi hi'; omega

theorem cut_exists {w : Word} (h : Strict w) (hl : 0 < w.length) :
    ∃ k, Cut w k := by
  obtain ⟨k,hk,hkn,hm,ht⟩ := last_minimum w w.length hl
  refine ⟨k,hk,hkn,⟨h k hk hkn,?_⟩,?_⟩
  · intro i hi hi'
    rw [List.length_take_of_le hkn] at hi'
    rw [List.take_take, Nat.min_eq_left hi']
    exact hm i hi (by omega)
  · intro i hi hi'
    rw [List.length_drop] at hi'
    have hx := ht (k+i) (by omega) (by omega)
    rw [List.take_add, score_append] at hx
    omega

private theorem cut_order {w : Word} {k l : Nat}
    (hk : Cut w k) (hl : Cut w l) : l ≤ k := by
  by_cases h : k < l
  · obtain ⟨m,he⟩ := Nat.exists_eq_add_of_le (Nat.le_of_lt h)
    have hln := hl.2.1
    have hm := hl.2.2.1.2 k hk.1 (by rw [List.length_take_of_le hln]; omega)
    have ht := hk.2.2.2 m (by omega) (by rw [List.length_drop]; omega)
    rw [List.take_take, Nat.min_eq_left (by omega), he, List.take_add, score_append] at hm
    omega
  · omega

theorem cut_unique {w : Word} {k l : Nat} (hk : Cut w k) (hl : Cut w l) : k = l :=
  Nat.le_antisymm (cut_order hl hk) (cut_order hk hl)

theorem strict_of_cut {w : Word} {k : Nat} (h : Cut w k) : Strict w := by
  have hx := strict_append h.2.2.1 h.2.2.2
  rw [List.take_append_drop] at hx
  exact hx

theorem entropy_constant : 4 * 3 ^ 6 < 5 ^ 5 ∧ 3 ^ 100 < 2 ^ 159 := by decide

#print axioms block_bound
#print axioms block_proper_suffix
#print axioms strict_append
#print axioms cut_exists
#print axioms cut_unique
#print axioms strict_of_cut
#print axioms entropy_constant

end Collatz.StrictPressure
