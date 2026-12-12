import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
Exact grid transitions and finite last visit underlying DYADIC_CORES.md.
The integer a at level d represents a/2^d. Words are chronological.
-/

namespace DyadicCores

def step (d a : ℕ) (b : Bool) : ℕ := if b then 3*a + 2^d else a

def run (d a : ℕ) : List Bool → ℕ
  | [] => a
  | b :: w => run (d+1) (step d a b) w

def reduced (d a : ℕ) : Prop := d = 0 ∨ a % 2 = 1

def core (k n H y : ℕ) : Prop :=
  ∃ d a w, k = d+n ∧ a < H*2^d ∧ reduced d a ∧
    List.length w = n ∧ run d a w = y ∧ y%2 = 1

theorem run_join (d a : ℕ) (u w : List Bool) :
    run d a (u ++ w) = run (d+u.length) (run d a u) w := by
  induction u generalizing d a with
  | nil => simp [run]
  | cons b u ih =>
    simp only [List.cons_append, run, ih, List.length_cons]
    congr 1
    omega

theorem even_run (d a : ℕ) (w : List Bool) (hd : 0 < d)
    (ha : a%2 = 0) : run d a w % 2 = 0 := by
  induction w generalizing d a with
  | nil => exact ha
  | cons b w ih =>
    have he : 2^d%2 = 0 := Nat.mod_eq_zero_of_dvd (dvd_pow_self 2 hd.ne')
    rw [run]
    apply ih
    · omega
    · cases b <;> simp [step] <;> omega

theorem reduced_prefix (d a : ℕ) (w : List Bool)
    (hy : run d a w % 2 = 1) : reduced d a := by
  unfold reduced
  by_cases hd : d = 0
  · exact Or.inl hd
  right
  by_contra bad
  have := even_run d a w (by omega) (by omega)
  omega

theorem comparison (k n y : ℕ) (h : core k (n+1) 1 y) :
    core k n 2 y := by
  obtain ⟨d,a,w,hk,ha,_,hw,hy,ho⟩ := h
  cases w with
  | nil => simp at hw
  | cons b w =>
    simp only [List.length_cons, Nat.succ.injEq] at hw
    rw [run] at hy
    refine ⟨d+1,step d a b,w,by omega,?_,?_,hw,hy,ho⟩
    · rw [pow_succ]
      cases b <;> simp [step] <;> omega
    · apply reduced_prefix _ _ w
      rwa [hy]


/-- The initial date is excluded from this avoidance predicate. -/
def avoids (H d a : ℕ) : List Bool → Prop
  | [] => True
  | b :: w =>
     H * 2^(d+1) ≤ step d a b ∧ avoids H (d+1) (step d a b) w

theorem avoids_extend (H d a : ℕ) (q : List Bool) (b : Bool)
    (hq : avoids H d a q)
    (end_high : H*2^(d+(q ++ [b]).length) ≤ run d a (q ++ [b])) :
    avoids H d a (q ++ [b]) := by
  induction q generalizing d a with
  | nil => simpa [avoids, run] using end_high
  | cons t q ih =>
    simp only [avoids] at hq
    simp only [List.cons_append, avoids]
    refine ⟨hq.1, ih _ _ hq.2 ?_⟩
    simp only [List.cons_append, run, List.length_cons] at end_high
    rwa [show d+1+(q ++ [b]).length = d+((q ++ [b]).length+1) by omega]

theorem last_visit (H d a : ℕ) (u : List Bool) (low : a < H*2^d) :
    ∃ p q, u = p ++ q ∧ run d a p < H*2^(d+p.length) ∧
      avoids H (d+p.length) (run d a p) q := by
  induction u using List.reverseRecOn with
  | nil => exact ⟨[], [], by simp, by simpa [run] using low, by simp [avoids]⟩
  | append_singleton u b ih =>
    by_cases below : run d a (u ++ [b]) < H*2^(d+(u ++ [b]).length)
    · exact ⟨u ++ [b], [], by simp, below, by simp [avoids]⟩
    obtain ⟨p,q,rfl,hp,hq⟩ := ih
    refine ⟨p, q ++ [b], List.append_assoc _ _ _, hp, ?_⟩
    apply avoids_extend _ _ _ _ _ hq
    rw [List.append_assoc, run_join, List.length_append, ← Nat.add_assoc] at below
    exact le_of_not_gt below


/-- Every point of the union has a representation starting at its last
bounded visit with at least n bits remaining. The additional j bits
survive outside the bounded interval. -/
theorem extract (k n l H y : ℕ) (le : n ≤ l)
    (h : core k l H y) :
    ∃ (d a : ℕ) (q w : List Bool), k = d + (n+q.length) ∧ a < H*2^d ∧ reduced d a ∧
      List.length w = n ∧ avoids H d a q ∧ run d a (q ++ w) = y ∧ y%2 = 1 := by
  obtain ⟨d,a,u,hk,ha,_,hu,hy,ho⟩ := h
  let p := u.take (l-n)
  let w := u.drop (l-n)
  have hw : w.length = n := by
    dsimp [w]
    rw [List.length_drop, hu]
    omega
  have hjoin : u = p ++ w := (List.take_append_drop _ _).symm
  obtain ⟨f,q,hf,hl,havoid⟩ := last_visit H d a p ha
  rw [hjoin, hf, List.append_assoc, run_join] at hy
  refine ⟨d+f.length, run d a f, q, w, ?_, hl, ?_, hw, havoid, hy, ho⟩
  · rw [hjoin,hf,List.length_append,List.length_append] at hu
    omega
  · apply reduced_prefix _ _ (q ++ w)
    rwa [hy]

/-- The conditioned comparison map used when the central first
departure is odd and the seed is zero. -/
theorem conditioned_arm (r x : ℚ) :
    (3 * (r*x) + 1) / 2 = r * ((3*x+1)/2) + (1-r)/2 ∧
    r * (1/2) + (1-r)/2 = 1/2 := by
  constructor <;> ring

#print axioms comparison
#print axioms extract
#print axioms conditioned_arm

end DyadicCores
