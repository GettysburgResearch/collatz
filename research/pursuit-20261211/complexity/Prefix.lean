import Climb

/-!
A finite alternative on a simple trajectory. We use actual occurrence
positions as witnesses to the lower bound for the number of distinct words.
-/

namespace Climb

theorem factor_dvd {x y n : Nat} (same : factor x n = factor y n) :
    2^n ∣ x - y := by
  have a := affine x n
  have b := affine y n
  rw [same] at a
  apply (Nat.Coprime.pow n (odds (factor y n)) (by decide : Nat.Coprime 2 3)).dvd_of_dvd_mul_left
  exact ⟨run x n - run y n, by rw [Nat.mul_sub,Nat.mul_sub,a,b]; omega⟩

theorem small_injection {x y n : Nat} (hx : x < 2^n) (hy : y < 2^n)
    (same : factor x n = factor y n) : x = y := by
  by_cases e : x=y
  · exact e
  by_cases h : x<y
  · have := Nat.le_of_dvd (by omega : 0 < y-x) (factor_dvd same.symm)
    omega
  · have := Nat.le_of_dvd (by omega : 0 < x-y) (factor_dvd same)
    omega

def Many (x n N k : Nat) : Prop :=
  ∃ f : Nat → Nat, (∀ i < k, f i + n ≤ N) ∧
    ∀ i j, i < k → j < k → i ≠ j →
      factor (run x (f i)) n ≠ factor (run x (f j)) n

def High (x b p N : Nat) : Prop :=
  ∃ j, j+p ≤ N ∧ run x j ≤ 2*b ∧ ∀ i < p, b < run x (j+i)

theorem low_in_each {x b p N : Nat} (start : x ≤ b) (no : ¬High x b p N)
    (a : Nat) (room : a+p ≤ N) : ∃ i ≤ p, run x (a+i) ≤ b := by
  apply Classical.byContradiction
  intro none
  have h : ∀ i ≤ p, b < run x (a+i) := by
    intro i hi
    by_cases q : b < run x (a+i)
    · exact q
    · exact False.elim (none ⟨i,hi,by omega⟩)
  have g := h 0 (by omega)
  obtain ⟨j,k,e,hj,hk⟩ := last_up start g
  apply no
  refine ⟨j,by omega,hj,?_⟩
  intro i hi
  by_cases q : i ≤ k
  · exact hk i q
  · rw [show j+i=a+(i-k) by omega]
    exact h _ (by omega)

/-- Among R disjoint intervals either there is a whole high window
    after an upcrossing, or we obtain R*(n/2) different n-words. -/
theorem prefix_alternative {x b p R n N : Nat}
    (enough : R*(p+2*n) ≤ N) (hn : 2 ≤ n) (hb : b+n/2 ≤ n)
    (start : x ≤ 2^b)
    (simple : ∀ i j, i<N → j<N → run x i = run x j → i=j) :
    High x (2^b) p N ∨ Many x n N (R*(n/2)) := by
  classical
  by_cases h : High x (2^b) p N
  · exact .inl h
  right
  let L := p + 2*n
  let m := n/2
  have hm : 0 < m := by unfold m; omega
  have low (r : Nat) : ∃ i, r<R → i ≤ p ∧ run x (r*L+i) ≤ 2^b := by
    by_cases hr : r < R
    · have t := Nat.le_trans (Nat.mul_le_mul_right L hr) enough
      rw [Nat.succ_mul] at t
      obtain ⟨i,hi,hrun⟩ := low_in_each start h (r*L) (by unfold L at *; omega)
      exact ⟨i,fun _ => ⟨hi,hrun⟩⟩
    · exact ⟨0,fun z => False.elim (hr z)⟩
  let d := fun r => Classical.choose (low r)
  have hd (r : Nat) (hr : r<R) : d r ≤ p ∧ run x (r*L+d r) ≤ 2^b :=
    Classical.choose_spec (low r) hr
  let f := fun i => (i/m)*L+d (i/m)+i%m
  have witness (i : Nat) (hi : i<R*m) :
      i/m*L ≤ f i ∧ f i+n ≤ (i/m+1)*L ∧ (i/m+1)*L ≤ N ∧
      run x (f i) < 2^n := by
    have hr := (Nat.div_lt_iff_lt_mul hm).mpr hi
    obtain ⟨hp,hrun⟩ := hd _ hr
    have ht := Nat.mod_lt i hm
    have endpt := Nat.le_trans (Nat.mul_le_mul_right L hr) enough
    refine ⟨by unfold f; omega, ?_,endpt,?_⟩
    · rw [Nat.succ_mul]
      unfold f m L at *
      omega
    · unfold f
      rw [run_add]
      calc
        _ ≤ 2^(i%m)*run x (i/m*L+d (i/m)) := iter_upper _ _
        _ ≤ 2^(i%m)*2^b := Nat.mul_le_mul_left _ hrun
        _ = 2^(i%m+b) := (Nat.pow_add ..).symm
        _ < 2^n := Nat.pow_lt_pow_right (by decide) (by unfold m at *; omega)
  refine ⟨f, fun i hi => Nat.le_trans (witness i hi).2.1 (witness i hi).2.2.1, ?_⟩
  intro i j hi hj ne eq
  obtain ⟨lo,up,en,si⟩ := witness i hi
  obtain ⟨lo',up',en',sj⟩ := witness j hj
  have ij := simple (f i) (f j) (by omega) (by omega) (small_injection si sj eq)
  have q : i/m = j/m := by
    by_cases h₁ : i/m < j/m
    · have : (i/m+1)*L ≤ (j/m)*L := Nat.mul_le_mul_right L h₁
      omega
    by_cases h₂ : j/m < i/m
    · have : (j/m+1)*L ≤ (i/m)*L := Nat.mul_le_mul_right L h₂
      omega
    omega
  unfold f at ij
  rw [q] at ij
  have ei := Nat.mod_add_div i m
  have ej := Nat.mod_add_div j m
  rw [q] at ei
  omega

end Climb

#print axioms Climb.small_injection
#print axioms Climb.prefix_alternative
