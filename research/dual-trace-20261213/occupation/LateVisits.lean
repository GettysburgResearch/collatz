import Std

/-!
A return after L steps from a set A lies within L forward iterates
of the first entrance from some element of the L-step image of A.
Use a finite list containing the image. No time bound is needed for
the entrance. The proof is independent of Collatz.
-/
namespace LateVisits

variable {α : Type}

def run (f : α → α) : Nat → α → α
  | 0, x => x
  | n+1, x => f (run f n x)

theorem run_add (f : α → α) (m n : Nat) (x : α) :
    run f (m+n) x = run f n (run f m x) := by
  induction n with
  | zero => rfl
  | succ n ih => exact congrArg f ih

private theorem least (P : Nat → Prop) (h : ∃ n, P n) :
    ∃ n, P n ∧ ∀ k, P k → n ≤ k := by
  obtain ⟨n,hn⟩ := h
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases low : ∃ k, k < n ∧ P k
    · obtain ⟨k, hkn, hk⟩ := low
      exact ih k hkn hk
    · refine ⟨n,hn,?_⟩
      intro k hk
      by_cases lt : k < n
      · exact False.elim (low ⟨k,lt,hk⟩)
      · omega

noncomputable def first (f : α → α) (A : α → Prop) (x : α) : Nat := by
  classical
  exact if h : ∃ n, A (run f n x) then
    Classical.choose (least (fun n => A (run f n x)) h) else 0

theorem first_spec {f : α → α} {A : α → Prop} {x : α}
    (h : ∃ n, A (run f n x)) :
    A (run f (first f A x) x) ∧ ∀ t, A (run f t x) → first f A x ≤ t := by
  unfold first
  rw [dite_eq_left h]
  exact Classical.choose_spec (least (fun n => A (run f n x)) h)

noncomputable def rows (f : α → α) (A : α → Prop) (L : Nat) (B : List α) : List α :=
  B.flatMap (fun z =>
    (List.range L).map (fun r => run f (first f A z + r) z))

theorem length_rows (f : α → α) (A : α → Prop) (L : Nat) (B : List α) :
    (rows f A L B).length = B.length * L := by
  induction B with
  | nil => simp [rows]
  | cons z B ih =>
    unfold rows at ih ⊢
    simp only [List.flatMap_cons, List.length_append, List.length_map,
      List.length_range, ih, List.length_cons, Nat.succ_mul]
    exact Nat.add_comm _ _

/-- The possible late sites, despite arbitrary lengths of excursions. -/
theorem cover {f : α → α} {A : α → Prop} {L : Nat} {B : List α}
    (hL : 0 < L) (hB : ∀ x, A x → run f L x ∈ B)
    (x : α) (hx : A x) (t : Nat) (ht : L ≤ t) (hy : A (run f t x)) :
    run f t x ∈ rows f A L B := by
  induction t using Nat.strongRecOn generalizing x with
  | ind t ih =>
    by_cases late : ∃ j, 0 < j ∧ j + L ≤ t ∧ A (run f j x)
    · obtain ⟨j,hj,hl,hz⟩ := late
      obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le (show j ≤ t by omega)
      rw [run_add] at hy ⊢
      exact ih k (by omega) (run f j x) hz (by omega) hy
    · obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le ht
      rw [run_add] at hy ⊢
      have hs := first_spec (f := f) (A := A) (x := run f L x) ⟨k,hy⟩
      have le := hs.2 k hy
      have short : k < first f A (run f L x) + L := by
        by_cases h : k < first f A (run f L x) + L
        · exact h
        · apply False.elim
          apply late
          refine ⟨L + first f A (run f L x), by omega, by omega, ?_⟩
          rw [run_add]
          exact hs.1
      unfold rows
      apply List.mem_flatMap.mpr
      refine ⟨run f L x, hB x hx, List.mem_map.mpr ?_⟩
      obtain ⟨r,hr⟩ := Nat.exists_eq_add_of_le le
      exact ⟨r,List.mem_range.mpr (by omega),congrArg (fun n => run f n (run f L x)) hr.symm⟩

/-- Distinct late sites have cardinality at most L times the image bound. -/
theorem bound {f : α → α} {A : α → Prop} {L : Nat} {B : List α}
    (hL : 0 < L) (hB : ∀ x, A x → run f L x ∈ B)
    (S : List α) (hd : S.Nodup)
    (hs : ∀ y ∈ S, A y ∧ ∃ x t, A x ∧ L ≤ t ∧ run f t x = y) :
    S.length ≤ B.length * L := by
  rw [← length_rows f A L B]
  apply hd.length_le_of_subset
  intro y hy
  obtain ⟨h, x, t, hx, ht, rfl⟩ := hs y hy
  exact cover hL hB x hx t ht h

/-- An unlisted site can occur only during the first L ticks from
    every earlier A-site, including the first entrance. -/
theorem early {f : α → α} {A : α → Prop} {L : Nat} {B : List α}
    (hL : 0 < L) (hB : ∀ x, A x → run f L x ∈ B)
    {x : α} {s t : Nat} (hst : s ≤ t) (hs : A (run f s x)) (ht : A (run f t x))
    (notListed : run f t x ∉ rows f A L B) : t < s + L := by
  obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le hst
  rw [run_add] at ht notListed
  by_cases hk : L ≤ k
  · exact False.elim (notListed (cover hL hB _ hs _ hk ht))
  · omega

/-- Descent by blocks bounds the time to a listed marker. -/
theorem hit {f : α → α} {A : α → Prop} {B : List α} (potential : α → Nat)
    (drop : ∀ x, A x → x ∉ B →
      ∃ u, 0 < u ∧ A (run f u x) ∧ u + potential (run f u x) ≤ potential x)
    (x : α) (hx : A x) : ∃ t, t ≤ potential x ∧ run f t x ∈ B := by
  generalize hn : potential x = n
  induction n using Nat.strongRecOn generalizing x with
  | ind n ih =>
    by_cases mark : x ∈ B
    · exact ⟨0, Nat.zero_le _, mark⟩
    obtain ⟨u,hu,hz,hp⟩ := drop x hx mark
    obtain ⟨v,hv,hm⟩ := ih (potential (run f u x)) (by omega) _ hz rfl
    exact ⟨u+v,by omega,by rw [run_add]; exact hm⟩

/-- The rank and clock parameters in Paper 102 (5).
The list B is supplied, with no sparsity assumption. -/
theorem rank_hit {f : α → α} {A : α → Prop} {B : List α}
    (rank : α → Nat)
    (drop : ∀ x, A x → x ∉ B →
      ∃ u, 0 < u ∧ A (run f u x) ∧
        u ≤ rank x + rank x / 14 ∧
        rank (run f u x) ≤ (999999 * rank x) / 1000000)
    (x : α) (hx : A x) : ∃ t, t < 2000000 * rank x + 1 ∧ run f t x ∈ B := by
  have h : ∀ y, A y → y ∉ B →
      ∃ u, 0 < u ∧ A (run f u y) ∧ u + 2000000 * rank (run f u y) ≤ 2000000 * rank y := by
    intro y hy hn
    obtain ⟨u,hu,hz,ht,hr⟩ := drop y hy hn
    exact ⟨u,hu,hz,by omega⟩
  obtain ⟨t,ht,hm⟩ := hit (fun y => 2000000 * rank y) h x hx
  exact ⟨t,Nat.lt_succ_of_le ht,hm⟩

/-- A positive-time return from a marker suffices to list the late sites.
The first return may be arbitrarily delayed and the list need not be decidable. -/
theorem marker_cover {f : α → α} {A : α → Prop} {L : Nat} {B : List α}
    (mark : ∀ x, A x → ∃ j, j < L ∧ run f j x ∈ B)
    (x : α) (hx : A x) (t : Nat) (ht : L ≤ t) (hy : A (run f t x)) :
    run f t x ∈ rows f A L (B.map f) := by
  induction t using Nat.strongRecOn generalizing x with
  | ind t ih =>
    obtain ⟨j,hj,hb⟩ := mark x hx
    obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le (show j+1 ≤ t by omega)
    rw [run_add] at hy ⊢
    have hs := first_spec (f := f) (A := A) (x := run f (j+1) x) ⟨k,hy⟩
    obtain ⟨r,hr⟩ := Nat.exists_eq_add_of_le (hs.2 k hy)
    by_cases h : r < L
    · unfold rows
      apply List.mem_flatMap.mpr
      refine ⟨run f (j+1) x, List.mem_map.mpr ⟨_,hb,rfl⟩, List.mem_map.mpr ?_⟩
      exact ⟨r,List.mem_range.mpr h,congrArg (fun n => run f n (run f (j+1) x)) hr.symm⟩
    · rw [hr,run_add] at hy ⊢
      exact ih r (by omega) _ hs.1 (by omega) hy

theorem marker_bound {f : α → α} {A : α → Prop} {L : Nat} {B : List α}
    (mark : ∀ x, A x → ∃ j, j < L ∧ run f j x ∈ B)
    (S : List α) (hd : S.Nodup)
    (hs : ∀ y ∈ S, A y ∧ ∃ x t, A x ∧ L ≤ t ∧ run f t x = y) :
    S.length ≤ B.length * L := by
  have len : (rows f A L (B.map f)).length = B.length * L := by
    rw [length_rows,List.length_map]
  rw [← len]
  apply hd.length_le_of_subset
  intro y hy
  obtain ⟨h, x, t, hx, ht, rfl⟩ := hs y hy
  exact marker_cover mark x hx t ht h

#print axioms LateVisits.cover
#print axioms LateVisits.bound
#print axioms LateVisits.early
#print axioms LateVisits.rank_hit
#print axioms LateVisits.marker_cover
#print axioms LateVisits.marker_bound

end LateVisits
