import Std

/-!
Positive integer Collatz trajectories that never hit 1 are exactly
the trajectories on which 22*time - 35*odd_count has a first global
maximum. This file proves that assertion including the all-time bound
on potential record dates and the finite low-state input. It does not
exclude a last record or formalize an asymptotic counting estimate.
-/

namespace Collatz.RecordCone

def T (x : Nat) := if x % 2 = 0 then x / 2 else (3*x+1)/2

def site (x : Nat) : Nat → Nat
  | 0 => x
  | t+1 => T (site x t)

def odds (x : Nat) : Nat → Nat
  | 0 => 0
  | t+1 => odds x t + site x t % 2

def D (x t : Nat) : Int := 22*t - 35*(odds x t : Int)

def failed (x : Nat) := ¬ ∃ t, site x t = 1

def root (x : Nat) := ∀ s, D x s ≤ 0

def strict (x t : Nat) := ∀ s, s < t → D x s < D x t

theorem site_add (x i j : Nat) :
    site x (i+j) = site (site x i) j := by
  induction j with
  | zero => rfl
  | succ j ih => exact congrArg T ih

theorem odds_add (x i j : Nat) :
    odds x (i+j) = odds x i + odds (site x i) j := by
  induction j with
  | zero => rfl
  | succ j ih =>
    change odds x (i+j) + site x (i+j) % 2 =
      odds x i + (odds (site x i) j + site (site x i) j % 2)
    rw [site_add, ih, Nat.add_assoc]

theorem D_add (x i j : Nat) : D x (i+j) = D x i + D (site x i) j := by
  unfold D
  rw [odds_add]
  omega

theorem site_pos {x : Nat} (hx : 0 < x) (i : Nat) : 0 < site x i := by
  induction i with
  | zero => exact hx
  | succ i ih => unfold site T; split <;> omega

theorem tail_failed {x : Nat} (h : failed x) (i : Nat) : failed (site x i) := by
  rintro ⟨j, he⟩
  exact h ⟨i+j, by rw [site_add, he]⟩

def hit : Nat → Nat → Bool
  | 0, x => x == 1
  | n+1, x => (x == 1) || hit n (T x)

theorem hit_sound (n x : Nat) (h : hit n x = true) : ∃ i, site x i = 1 := by
  induction n generalizing x with
  | zero =>
    exact ⟨0, beq_iff_eq.mp h⟩
  | succ n ih =>
    rw [hit, Bool.or_eq_true] at h
    rcases h with h | h
    · exact ⟨0, beq_iff_eq.mp h⟩
    · obtain ⟨i, he⟩ := ih (T x) h
      exact ⟨1+i, by rw [site_add]; exact he⟩

set_option maxRecDepth 10000 in
set_option maxHeartbeats 4000000 in
theorem checked_small : (List.range 200).all (fun k => hit 120 (k+1)) = true := by
  decide +kernel

theorem high {x : Nat} (hx : 0 < x) (h : failed x) (i : Nat) : 201 ≤ site x i := by
  have hp := site_pos hx i
  by_cases hl : 201 ≤ site x i
  · exact hl
  exfalso
  obtain ⟨k, hk⟩ : ∃ k, site x i = k+1 := ⟨site x i - 1, by omega⟩
  have hu : k ∈ List.range 200 := List.mem_range.mpr (by omega)
  have hh := List.all_eq_true.mp checked_small k hu
  exact tail_failed h i (by rw [hk]; exact hit_sound 120 (k+1) hh)

theorem high_bound {x : Nat} (hx : 0 < x) (h : failed x) (t : Nat) :
    2^t * site x t * 200^(odds x t) ≤ x * 601^(odds x t) := by
  induction t with
  | zero => simp [site, odds]
  | succ t ih =>
    have hp := high hx h t
    change 2^(t+1) * T (site x t) * 200^(odds x t + site x t % 2) ≤
      x * 601^(odds x t + site x t % 2)
    by_cases he : site x t % 2 = 0
    · rw [he, Nat.add_zero, T, ite_eq_left he, Nat.pow_succ, Nat.mul_assoc (2^t)]
      exact Nat.le_trans (Nat.mul_le_mul_right _
        (Nat.mul_le_mul_left _ (by omega : 2*(site x t/2) ≤ site x t))) ih
    · have ho : site x t % 2 = 1 := by omega
      have hs : 2 * ((3*site x t + 1)/2) * 200 ≤ site x t * 601 := by omega
      rw [ho, T, ite_eq_right he, Nat.pow_succ, Nat.pow_succ 200, Nat.pow_succ 601]
      calc
        _ = (2^t * 200^(odds x t)) * (2 * ((3*site x t + 1)/2) * 200) := by ac_rfl
        _ ≤ (2^t * 200^(odds x t)) * (site x t * 601) := Nat.mul_le_mul_left _ hs
        _ = (2^t * site x t * 200^(odds x t)) * 601 := by ac_rfl
        _ ≤ (x * 601^(odds x t)) * 601 := Nat.mul_le_mul_right _ ih
        _ = _ := by ac_rfl

private def A : Nat := 2^35 * 200^22
private def B : Nat := 601^22

private theorem growth_bound {x t j : Nat}
    (h : 2^t * 200^j ≤ x * 601^j) (hj : 35*j ≤ 22*t) :
    A^t ≤ x^35 * B^t := by
  have hp := Nat.pow_le_pow_left h 35
  rw [Nat.mul_pow, Nat.mul_pow x, ← Nat.pow_mul 2, ← Nat.pow_mul 200,
      ← Nat.pow_mul 601, Nat.mul_comm t 35, Nat.mul_comm j 35] at hp
  unfold A B
  rw [Nat.mul_pow, ← Nat.pow_mul 2, ← Nat.pow_mul 200, ← Nat.pow_mul 601]
  obtain ⟨l, hl⟩ := Nat.exists_eq_add_of_le hj
  rw [hl, Nat.pow_add, Nat.pow_add 601, ← Nat.mul_assoc, ← Nat.mul_assoc (x^35)]
  exact Nat.mul_le_mul hp (Nat.pow_le_pow_left (by decide) l)

private theorem linear_lower (a b t : Nat) (hab : b+1 ≤ a) :
    (b+t)*b^t ≤ b*a^t := by
  induction t with
  | zero => simp
  | succ t ih =>
    have hp : (b+t+1)*b ≤ (b+t)*a := by
      have h' := Nat.mul_le_mul_left (b+t) hab
      rw [Nat.mul_add, Nat.mul_one] at h'
      rw [Nat.add_mul, Nat.one_mul]
      omega
    rw [Nat.pow_succ, Nat.pow_succ a, ← Nat.add_assoc, Nat.mul_comm (b^t),
        ← Nat.mul_assoc, ← Nat.mul_assoc b]
    exact Nat.le_trans (Nat.mul_le_mul_right _ hp)
      (by rw [Nat.mul_right_comm]; exact Nat.mul_le_mul_right _ ih)

theorem record_time_bound {x t : Nat} (hx : 0 < x) (h : failed x) (hd : 0 ≤ D x t) :
    t ≤ 601^22 * x^35 := by
  have hh : 2^t * 200^(odds x t) ≤ x * 601^(odds x t) :=
    Nat.le_trans (Nat.mul_le_mul_right _ (Nat.le_mul_of_pos_right _ (site_pos hx t)))
      (high_bound hx h t)
  unfold D at hd
  have hp := growth_bound hh (by omega)
  have hlin := linear_lower A B t (by decide +kernel)
  have hh' := Nat.le_trans hlin (Nat.mul_le_mul_left B hp)
  rw [← Nat.mul_assoc B] at hh'
  have hfinal := Nat.le_of_mul_le_mul_right hh' (Nat.pow_pos (by decide : 0 < B))
  exact Nat.le_trans (Nat.le_add_left t B) hfinal

private theorem finite_max (x N : Nat) :
    ∃ t, t ≤ N ∧ strict x t ∧ ∀ s, s ≤ N → D x s ≤ D x t := by
  induction N with
  | zero =>
    refine ⟨0, Nat.le_refl _, ?_, ?_⟩
    · intro s hs; omega
    · intro s hs
      have he : s = 0 := by omega
      rw [he]; exact Int.le_refl _
  | succ N ih =>
    obtain ⟨t, ht, hs, hm⟩ := ih
    by_cases he : D x t < D x (N+1)
    · refine ⟨N+1, Nat.le_refl _, ?_, ?_⟩
      · intro i hi; exact Int.lt_of_le_of_lt (hm i (by omega)) he
      · intro i hi
        rcases Nat.eq_or_lt_of_le hi with h' | h'
        · rw [h']; exact Int.le_refl _
        · exact Int.le_trans (hm i (by omega)) (Int.le_of_lt he)
    · refine ⟨t, by omega, hs, ?_⟩
      intro i hi
      rcases Nat.eq_or_lt_of_le hi with h' | h'
      · rw [h']; omega
      · exact hm i (by omega)

theorem fail_has_last_record {x : Nat} (hx : 0 < x) (h : failed x) :
    ∃ t, strict x t ∧ root (site x t) := by
  obtain ⟨t, _, hs, hm⟩ := finite_max x (601^22 * x^35)
  have hd : 0 ≤ D x t := hm 0 (Nat.zero_le _)
  refine ⟨t, hs, ?_⟩
  intro j
  by_cases hj : 0 ≤ D x (t+j)
  · have hp := hm (t+j) (record_time_bound hx h hj)
    rw [D_add] at hp
    omega
  · rw [D_add] at hj; omega

theorem lap (n : Nat) : site 1 (2*n) = 1 ∧ D 1 (2*n) = 9*(n : Int) := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [Nat.mul_succ, site_add, D_add, ih.1, ih.2]
    have he : D 1 2 = 9 := by decide
    rw [he]
    exact ⟨by decide, by omega⟩

theorem root_failed {x : Nat} (h : root x) : failed x := by
  rintro ⟨t, he⟩
  let n := (-D x t).toNat + 1
  have hh := h (t+2*n)
  rw [D_add, he, (lap n).2] at hh
  unfold n at hh
  omega

theorem last_record_iff {x : Nat} (hx : 0 < x) :
    failed x ↔ ∃ t, strict x t ∧ root (site x t) := by
  refine ⟨fail_has_last_record hx, ?_⟩
  rintro ⟨t, _, hr⟩ ⟨i, hi⟩
  have h₁ : site (site x t) i = site 1 t := by
    rw [← site_add, Nat.add_comm, site_add, hi]
  have h₂ : ∃ u, site (site 1 t) u = 1 := by
    exact ⟨t, by rw [← site_add, ← Nat.two_mul]; exact (lap t).1⟩
  obtain ⟨u, hu⟩ := h₂
  exact root_failed hr ⟨i+u, by rw [site_add, h₁, hu]⟩

private theorem no_later_record {x i j : Nat} (h : root (site x i))
    (hj : strict x j) : j ≤ i := by
  by_cases hi : i < j
  · obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_le (Nat.le_of_lt hi)
    have hh := hj i hi
    rw [hk, D_add] at hh
    have := h k
    omega
  · omega

theorem last_record_unique {x i j : Nat} (hi : strict x i ∧ root (site x i))
    (hj : strict x j ∧ root (site x j)) : i = j :=
  Nat.le_antisymm (no_later_record hj.2 hi.1) (no_later_record hi.2 hj.1)

#print axioms checked_small
#print axioms record_time_bound
#print axioms last_record_iff
#print axioms last_record_unique
end Collatz.RecordCone
