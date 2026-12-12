import Drive

/-!
Explicit linear-logarithmic cost for merging two signed affine arms.
The proof constructs control via binary choices. The final quantifier
over z refers to every integer in one selected residue class.
-/
namespace AffinePair

theorem factor_two (a : Nat) (ha : 0 < a) :
    ∃ (k r : Nat), a = 2^k*(2*r+1) := by
  induction a using Nat.strongRecOn with
  | ind a ih =>
    rcases Nat.mod_two_eq_zero_or_one a with he|ho
    · obtain ⟨k,r,h⟩ := ih (a/2) (by omega) (by omega)
      exact ⟨k+1,r,by rw [Nat.pow_succ,Nat.mul_comm _ 2,Nat.mul_assoc,←h];omega⟩
    · exact ⟨0,a/2,by rw [Nat.pow_zero,Nat.one_mul];omega⟩

theorem pay {s r d : Nat} (hs : 4 ≤ s) (h : s*r ≤ 3*d) : s*r^5 ≤ d^5 := by
  have h1 := Nat.pow_le_pow_left h 5
  rw [Nat.mul_pow,Nat.mul_pow,show 3^5=243 by decide] at h1
  have h2 : 243 ≤ s^4 := Nat.le_trans (by decide : 243 ≤ 4^4) (Nat.pow_le_pow_left hs 4)
  apply Nat.le_of_mul_le_mul_left _ (by decide : 0<243)
  exact Nat.le_trans (Nat.mul_le_mul_right _ h2) (by rw [←Nat.mul_assoc,←Nat.pow_succ]; exact h1)

theorem tie_pos (d : Nat) :
    ∃ n : Nat, Moves 0 d 0 0 n ∧ 2^n ≤ 8 * (max 1 d)^5 := by
  induction d using Nat.strongRecOn with
  | ind d ih =>
    by_cases hd : d=0
    · subst d
      exact ⟨0,.nil _ _,by decide⟩
    rw [Nat.max_eq_right (by omega : 1 ≤ d)]
    rcases Nat.mod_two_eq_zero_or_one d with he|ho
    · obtain ⟨n,hm,hc⟩ := ih (d/2) (by omega)
      have hn : Next 0 d 0 (d/2 : Nat) := by
        refine ⟨0,0,by decide,by decide,rfl,?_⟩
        simp only [Int.pow_zero,Int.natCast_zero,Int.one_mul]; omega
      refine ⟨n+1,.cons hn hm,?_⟩
      rw [Nat.max_eq_right (by omega : 1 ≤ d/2)] at hc
      have hp := Nat.pow_le_pow_left (by omega : 2*(d/2) ≤ d) 5
      rw [Nat.mul_pow,show 2^5=32 by decide] at hp
      rw [Nat.pow_succ]
      omega
    · let a := (3*d+1)/2
      have ha : 2*a = 3*d+1 := by unfold a; omega
      obtain ⟨k,r,hk⟩ := factor_two a (by omega)
      have up : Next 0 d 1 a := by
        refine ⟨0,1,by decide,by decide,rfl,?_⟩
        simp only [Int.pow_one,Int.natCast_zero,Int.natCast_one]; omega
      have down : Next 1 (2*r+1 : Nat) 0 r := by
        refine ⟨1,0,by decide,by decide,rfl,?_⟩
        simp only [Int.pow_zero,Int.natCast_zero,Int.one_mul]
        omega
      have mid : Moves 1 a 1 (2*r+1 : Nat) k := by
        rw [hk,Int.natCast_mul,Int.natCast_pow]
        exact halve 1 k _
      have block : Moves 0 d 0 r (k+2) := .cons up (mid.append (.cons down (.nil _ _)))
      have hp : 0 < 2^k := Nat.two_pow_pos k
      have eq : 2^(k+2)*r + 2*2^k = 3*d+1 := by
        rw [Nat.pow_add]
        grind
      have ge : 4 ≤ 2^(k+2) := Nat.pow_le_pow_right (by decide : 0<2) (by omega : 2 ≤ k+2)
      have hr := Nat.mul_le_mul_right r ge
      have hr' : r < d := by omega
      by_cases hz : r = 0
      · refine ⟨k+2,by simpa [hz] using block,?_⟩
        have := Nat.le_self_pow (by decide : 5≠0) d
        rw [Nat.pow_add,show 2^2=4 by decide]
        omega
      · obtain ⟨n,hm,hc⟩ := ih r hr'
        rw [Nat.max_eq_right (by omega : 1 ≤ r)] at hc
        refine ⟨k+2+n,block.append hm,?_⟩
        rw [Nat.pow_add]
        have pay' := pay ge (by omega : 2^(k+2)*r ≤ 3*d)
        exact Nat.le_trans (Nat.mul_le_mul_left _ hc)
          (by rw [Nat.mul_left_comm]; exact Nat.mul_le_mul_left _ pay')


def Fused (g : Nat) (d : Int) (n : Nat) : Prop :=
  ∀ (a : Nat) (b : Int), ∃ (r : Int) (k : Nat) (c : Int),
    0 ≤ r ∧ r < 2^n ∧ ∀ z : Int,
      let x := (3:Int)^a*(r+2^n*z)+b
      run x n = (3:Int)^k*z + c ∧ odds x n + a = k ∧
      run ((3:Int)^g*x+d) n = (3:Int)^k*z + c ∧ odds ((3:Int)^g*x+d) n + a + g = k

theorem fused_pos {d : Nat} {n : Nat} (p : Moves 0 d 0 0 n) : Fused 0 d n := by
  intro a b
  simpa using p.realize a b

theorem fused_neg {d : Int} {n : Nat} (p : Fused 0 d n) : Fused 0 (-d) n := by
  intro a b
  obtain ⟨r,k,c,hr,hr',h⟩ := p a (b-d)
  refine ⟨r,k,c,hr,hr',?_⟩
  intro z
  have h' := h z
  simp only [Int.pow_zero, Int.one_mul, Nat.add_zero] at h' ⊢
  rw [←Int.add_sub_assoc,Int.sub_add_cancel] at h'
  rw [←Int.sub_eq_add_neg]
  exact ⟨h'.2.2.1,h'.2.2.2,h'.1,h'.2.1⟩

theorem fuse_tie (d : Int) :
    ∃ n, Fused 0 d n ∧ 2^n ≤ 8 * (max 1 d.natAbs)^5 := by
  obtain ⟨n,p,h⟩ := tie_pos d.natAbs
  refine ⟨n,?_,h⟩
  rcases (by omega : d = (d.natAbs:Int) ∨ d = -(d.natAbs:Int)) with hp|hn
  · exact hp.symm ▸ fused_pos p
  · exact hn.symm ▸ fused_neg (fused_pos p)

theorem run_add (x : Int) (n m : Nat) : run x (n+m) = run (run x n) m := by
  induction n generalizing x with
  | zero => simp [run]
  | succ n ih => rw [Nat.succ_add,run,run,ih]

theorem odds_add (x : Int) (n m : Nat) : odds x (n+m) = odds x n + odds (run x n) m := by
  induction n generalizing x with
  | zero => simp [run,odds]
  | succ n ih => rw [Nat.succ_add,odds,run,odds,ih];omega

theorem fuse_append {g n m : Nat} {d u : Int}
    (p : Moves g d 0 u n) (q : Fused 0 u m) : Fused g d (n+m) := by
  intro a b
  obtain ⟨r,j,v,hr,hr',h⟩ := p.realize a b
  obtain ⟨s,k,c,hs,hs',t⟩ := q j v
  have h2 : 0 < (2:Int)^n := by have := Nat.two_pow_pos n; omega
  have ge := Int.mul_nonneg (by omega : 0 ≤ (2:Int)^n) hs
  have lt := Int.mul_le_mul_of_nonneg_left (by omega : s+1 ≤ 2^m) (by omega : 0 ≤ (2:Int)^n)
  rw [Int.mul_add,Int.mul_one] at lt
  refine ⟨r+2^n*s,k,c,by omega,by rw [Int.pow_add];omega,?_⟩
  intro z
  have h' := h (s+2^m*z)
  have t' := t z
  simp only [Int.pow_zero,Int.one_mul,Nat.add_zero] at h' t'
  dsimp only
  rw [Int.pow_add,Int.mul_assoc ((2:Int)^n) (2^m) z,Int.add_assoc,←Int.mul_add]
  rw [run_add,odds_add,run_add _ n m,odds_add _ n m,h'.1,h'.2.2.1]
  exact ⟨t'.1,by omega,t'.2.2.1,by omega⟩

/-- For initial gap g and signed intercept d the binary cost is
at most 4*g + 3 + 5*(1+floor(log₂(|d|+3^g))). -/
theorem pair_bound (g : Nat) (d : Int) :
    ∃ n, Fused g d n ∧ n ≤ 4*g+3+5*((d.natAbs+3^g).log2+1) := by
  obtain ⟨s,u,hs,p,hu⟩ := to_tie g d
  obtain ⟨t,q,ht⟩ := fuse_tie u
  refine ⟨s+t,fuse_append p q,?_⟩
  let D := d.natAbs + 3^g
  have hD : D ≠ 0 := by unfold D; omega
  have hlog := ((Nat.log2_eq_iff hD).mp rfl).2
  have hm : max 1 u.natAbs ≤ 2^(D.log2+1) := by unfold D at *; omega
  have hi := Nat.le_trans ht (Nat.mul_le_mul_left 8 (Nat.pow_le_pow_left hm 5))
  have hp : 2^t ≤ 2^(3+(D.log2+1)*5) := by
    rw [Nat.pow_add,Nat.pow_mul]
    exact hi
  have ht' := (Nat.pow_le_pow_iff_right (by decide : 1<2)).mp hp
  have := reserve_le g
  unfold D at ht'
  omega

#print axioms pair_bound
end AffinePair
