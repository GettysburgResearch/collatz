import GradedCut

namespace GradedCut

variable {X : Type*} (W : Walk X)

def portion (j : ℤ) (t : ℝ) : Set X := {x | j ≤ W.g x ∧ W.u x ≤ t}

theorem iterate (x : X) (n : ℕ) :
    W.g (W.S^[n] x) = W.g x + n ∧ W.u x ≤ W.u (W.S^[n] x) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Function.iterate_succ_apply',W.grade,ih.1]
    exact ⟨by omega,le_trans ih.2 (W.up _).le⟩

theorem cone_entry (j : ℤ) (t : ℝ) (ht : t < 1) (x : X)
    (hx : x ∈ portion W j t) :
    ∃ n : ℕ, W.S^[n] x ∈ crossing W t j := by
  obtain ⟨J,hJ⟩ := W.late t ht
  suffices h : ∀ k : ℕ, ∀ y ∈ portion W j t, J ≤ W.g y + k →
      ∃ n : ℕ, W.S^[n] y ∈ crossing W t j from
    h (J-W.g x).toNat x hx (by omega)
  intro k
  induction k with
  | zero =>
    rintro y ⟨_,hy⟩ hg
    exact ((not_lt_of_ge hy) (hJ y (by omega))).elim
  | succ k ih =>
    rintro y ⟨hg,hy⟩ hk
    by_cases h : t < W.u (W.S y)
    · exact ⟨0,hg,hy,h⟩
    · obtain ⟨n,hn⟩ := ih (W.S y)
        ⟨by rw [W.grade]; omega,le_of_not_gt h⟩ (by rw [W.grade]; omega)
      exact ⟨n+1,by rw [Function.iterate_succ_apply]; exact hn⟩

theorem cones (j : ℤ) (t : ℝ) (ht : t < 1) :
    ∃ (C : Set X) (d : ℕ), C.Finite ∧ C = crossing W t j ∧
      ∀ x, x ∈ portion W j t ↔
        ∃ y ∈ C, ∃ n : ℕ, n ≤ d ∧ (n : ℤ) ≤ W.g y - j ∧ W.S^[n] x = y := by
  obtain ⟨J,hJ⟩ := W.late t ht
  refine ⟨crossing W t j,(J-j).toNat,finite_cut W j t,rfl,?_⟩
  intro x
  constructor
  · rintro ⟨hg,hx⟩
    obtain ⟨n,hn⟩ := cone_entry W j t ht x ⟨hg,hx⟩
    have hl : W.g (W.S^[n] x) < J :=
      lt_of_not_ge (fun h ↦ (not_lt_of_ge hn.2.1) (hJ _ h))
    have he := (iterate W x n).1
    exact ⟨_,hn,n,by omega,by omega,rfl⟩
  · rintro ⟨_,⟨_,ha,_⟩,n,_,hn,rfl⟩
    obtain ⟨he,hb⟩ := iterate W x n
    exact ⟨by omega,hb.trans ha⟩

theorem unique_exit (j : ℤ) (t : ℝ) (x : X) (n m : ℕ)
    (hn : W.S^[n] x ∈ crossing W t j) (hm : W.S^[m] x ∈ crossing W t j) :
    n = m := by
  have h (a b : ℕ) (ha : W.S^[a] x ∈ crossing W t j)
      (hb : W.S^[b] x ∈ crossing W t j) : b ≤ a := by
    by_contra! hab
    obtain ⟨k,hk⟩ := Nat.exists_eq_add_of_le (show a+1 ≤ b by omega)
    have hl := (iterate W (W.S (W.S^[a] x)) k).2
    rw [← Function.iterate_succ_apply' W.S a x,← Function.iterate_add_apply,
      Nat.add_comm k,← hk,Function.iterate_succ_apply' W.S a x] at hl
    exact (not_lt_of_ge (hl.trans hb.2.1)) ha.2.2
  exact Nat.le_antisymm (h m n hm hn) (h n m hn hm)

#print axioms cones
#print axioms unique_exit
end GradedCut
