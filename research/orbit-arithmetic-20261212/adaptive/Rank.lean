import Probe

/-!
Ordinary shortcut endpoints at all prefixes define finite affine keys.
Counting distinct keys gives a subadditive statistic. A leading run
of ones of length k already supplies k distinct keys.
-/
namespace AdaptiveProbe

abbrev Key := Nat × Nat

def act (p : Key) (x : Nat) : Nat := p.1*x + p.2

theorem ext_act (p q : Key) (h : ∀ x, act p x = act q x) : p = q := by
  have h0 := h 0
  have h1 := h 1
  simp only [act, Nat.mul_zero, Nat.mul_one] at h0 h1
  exact Prod.ext (by omega) (by omega)

theorem run_add (i j x : Nat) : run x (i+j) = run (run x i) j := by
  induction i generalizing x with
  | zero => simp [run]
  | succ i ih => rw [Nat.succ_add, run, run, ih]

theorem tail_zero (w : Nat → Bool) : tail w 0 = w := by
  funext i
  simp [tail]

theorem key_action (a b : Nat) (w : Nat → Bool) (i x : Nat) :
    act (key a b w i) x = run (a * path w x i + b) i := by
  rw [show path w x i = 2^i*x + path w 0 i by simpa [path,tail_zero] using split w 0 i x,
    Nat.mul_add, Nat.mul_left_comm, Nat.add_assoc, affine]
  simp only [act,key,low,Nat.mul_assoc]

def extend (w : Nat → Bool) (k : Nat) (p : Key) : Key := key p.1 p.2 w k

theorem key_append (a b : Nat) (w : Nat → Bool) (k i : Nat) :
    key a b w (k+i) = extend w k (key a b (tail w k) i) := by
  apply ext_act
  intro x
  rw [key_action, show run (a * path w x (k+i) + b) (k+i) =
      run (a * path w x (k+i) + b) (i+k) by rw [Nat.add_comm i k]]
  rw [run_add, show path w x (k+i) = path (tail w k) (path w x k) i by
    rw [split]
    simpa [path,tail_zero] using (split (tail w k) 0 i (path w x k)).symm,
    ← key_action, extend, key_action _ _ w k]
  rfl

theorem extend_collision (a b c d : Nat) (w : Nat → Bool) (k i j : Nat)
    (h : key a b (tail w k) i = key c d (tail w k) j) :
    key a b w (k+i) = key c d w (k+j) := by
  rw [key_append, key_append c, h]

def uniqueKeys : List Key → List Key
  | [] => []
  | x :: xs => if x ∈ uniqueKeys xs then uniqueKeys xs else x :: uniqueKeys xs

theorem mem_unique (x : Key) (l : List Key) : x ∈ uniqueKeys l ↔ x ∈ l := by
  induction l generalizing x with
  | nil => simp [uniqueKeys]
  | cons y l ih =>
      rw [uniqueKeys]
      split
      next hy =>
        rw [List.mem_cons, ih x]
        exact ⟨Or.inr, fun h => h.elim (fun he => he.symm ▸ (ih y).mp hy) id⟩
      next => simp [ih]

theorem nodup_unique (l : List Key) : (uniqueKeys l).Nodup := by
  induction l with
  | nil => exact List.nodup_nil
  | cons y l ih =>
      rw [uniqueKeys]
      split
      · exact ih
      · exact List.nodup_cons.mpr ⟨by assumption, ih⟩

def keys (a b : Nat) (w : Nat → Bool) (n : Nat) : List Key :=
  uniqueKeys ((List.range n).map (key a b w))

def rank (a b : Nat) (w : Nat → Bool) (n : Nat) : Nat := (keys a b w n).length

theorem mem_keys (a b : Nat) (w : Nat → Bool) (n : Nat) (p : Key) :
    p ∈ keys a b w n ↔ ∃ i, i < n ∧ key a b w i = p := by
  simp [keys, mem_unique]

theorem rank_le (a b : Nat) (w : Nat → Bool) (n : Nat) : rank a b w n ≤ n := by
  have h := (nodup_unique ((List.range n).map (key a b w))).length_le_of_subset
    (l₂ := (List.range n).map (key a b w)) (fun {_} hx => (mem_unique _ _).mp hx)
  simpa [rank, keys] using h

theorem rank_subadditive (a b : Nat) (w : Nat → Bool) (k n : Nat) :
    rank a b w (k+n) ≤ rank a b w k + rank a b (tail w k) n := by
  have sub : keys a b w (k+n) ⊆
      keys a b w k ++ (keys a b (tail w k) n).map (extend w k) := by
    intro p hp
    obtain ⟨i, hi, rfl⟩ := (mem_keys _ _ _ _ _).mp hp
    rw [List.mem_append]
    by_cases h : i < k
    · exact Or.inl ((mem_keys _ _ _ _ _).mpr ⟨i,h,rfl⟩)
    · right
      apply List.mem_map.mpr
      refine ⟨key a b (tail w k) (i-k), (mem_keys _ _ _ _ _).mpr ⟨i-k, by omega, rfl⟩, ?_⟩
      rw [← key_append, Nat.add_sub_of_le (by omega : k ≤ i)]
  have nodup : (keys a b w (k+n)).Nodup := nodup_unique _
  simpa [rank] using nodup.length_le_of_subset sub

theorem all_ones_run (i m : Nat) : run (2^i*(m+1)-1) i + 1 = 3^i*(m+1) := by
  induction i generalizing m with
  | zero => simp [run]
  | succ i ih =>
      rw [run]
      have h : 0 < 2^i*(m+1) := Nat.mul_pos (Nat.two_pow_pos _) (by omega)
      have hs : step (2^(i+1)*(m+1)-1) = 2^i*(3*(m+1))-1 := by
        rw [Nat.pow_succ, Nat.mul_comm (2^i) 2, Nat.mul_assoc, Nat.mul_left_comm (2^i) 3]
        unfold step
        split <;> omega
      rw [hs, show 3*(m+1) = (3*m+2)+1 by omega, ih, Nat.pow_succ, Nat.mul_assoc]
      rw [show 3*m+2+1 = 3*(m+1) by omega]

theorem ones_key (w : Nat → Bool) (i : Nat) (h : ∀ j < i, w j = true) :
    (key 1 0 w i).2 + 1 = 3^i := by
  have hp : path w 0 i + 1 = 2^i := by
    induction i with
    | zero => simp [path]
    | succ i ih =>
        have hh := ih (fun j hj => h j (by omega))
        rw [path, h i (by omega), Bool.toNat_true, Nat.pow_succ]
        omega
  have hr := all_ones_run i 0
  simp only [Nat.zero_add,Nat.mul_one] at hr
  simp only [key,low,Nat.one_mul,Nat.add_zero]
  rw [show path w 0 i = 2^i-1 by omega, hr]

theorem ones_lower (w : Nat → Bool) (k n : Nat) (hkn : k ≤ n)
    (h : ∀ j < k, w j = true) : k ≤ rank 1 0 w n := by
  let a (i : Nat) := key 1 0 w i
  have inj : ∀ x ∈ List.range k, ∀ y ∈ List.range k, x ≠ y → a x ≠ a y := by
    intro x hx y hy hne he
    have hx' := List.mem_range.mp hx
    have hy' := List.mem_range.mp hy
    have ha := ones_key w x (fun j hj => h j (by omega))
    have hb := ones_key w y (fun j hj => h j (by omega))
    unfold a at he
    rw [he, hb] at ha
    rcases Nat.lt_or_gt_of_ne hne with hlt | hgt
    · have := Nat.pow_lt_pow_right (a := 3) (by decide) hlt
      omega
    · have := Nat.pow_lt_pow_right (a := 3) (by decide) hgt
      omega
  have nd : ((List.range k).map a).Nodup := by
    rw [List.Nodup, List.pairwise_map]
    exact List.Pairwise.imp_of_mem (fun {x y} hx hy => inj x hx y hy) List.nodup_range
  have sub : (List.range k).map a ⊆ keys 1 0 w n := by
    intro p hp
    obtain ⟨i,hi,rfl⟩ := List.mem_map.mp hp
    exact (mem_keys _ _ _ _ _).mpr ⟨i, Nat.lt_of_lt_of_le (List.mem_range.mp hi) hkn, rfl⟩
  simpa [rank] using nd.length_le_of_subset sub

end AdaptiveProbe

#print axioms AdaptiveProbe.key_append
#print axioms AdaptiveProbe.rank_subadditive
#print axioms AdaptiveProbe.ones_lower
