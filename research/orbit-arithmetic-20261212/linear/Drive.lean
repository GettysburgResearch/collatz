import Pair

/-! A deterministic excess-grade budget for affine pairs. -/
namespace AffinePair

def OddAt (z : Int) (k : Nat) : Prop := ∃ r : Int, z = 2^k * (2*r+1)

theorem odd_mul {a b : Int} {i j : Nat} (h : OddAt a i) (k : OddAt b j) :
    OddAt (a*b) (i+j) := by
  obtain ⟨r,hr⟩ := h
  obtain ⟨s,hs⟩ := k
  refine ⟨2*r*s+r+s,?_⟩
  rw [Int.pow_add]
  grind

theorem triple_mod8 (g : Nat) : (3:Int)^g % 8 = if g%2=0 then 1 else 3 := by
  induction g with
  | zero => decide
  | succ g ih => rw [Int.pow_succ]; split at * <;> omega

def reserve (n : Nat) : Nat :=
  if n=0 then 0 else n/2 + reserve (n/2)
termination_by n
decreasing_by omega

theorem reserve_le (n : Nat) : reserve n ≤ n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    rw [reserve]
    split
    · omega
    · have := ih (n/2) (by omega)
      omega

theorem reserve_even (n : Nat) : reserve (2*n) = n + reserve n := by
  rw [reserve]
  split
  · simp [show n=0 by omega, reserve]
  · rw [show 2*n/2=n by omega]

theorem reserve_odd (n : Nat) : reserve (2*n+1) = n + reserve n := by
  rw [reserve]
  split
  · omega
  · rw [show (2*n+1)/2=n by omega]

theorem triple_cost (n : Nat) (hn : 0 < n) :
    ∃ k : Nat, 1 ≤ k ∧ reserve (n-1)+k ≤ reserve n + 2 ∧
      (n%2 = 1 → k=1) ∧ OddAt ((3:Int)^n - 1) k := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    have H := triple_mod8 n
    rcases Nat.mod_two_eq_zero_or_one n with he|ho
    · let m := n/2
      have hm : 0 < m := by dsimp [m]; omega
      have en : n=2*m := by dsimp [m]; omega
      obtain ⟨k,hk,hc,ho',ha⟩ := ih m (by omega) hm
      have hm' := triple_mod8 m
      have e1 : reserve (n-1) = (m-1) + reserve (m-1) := by
        rw [show n-1=2*(m-1)+1 by omega,reserve_odd]
      have e2 : reserve n = m + reserve m := by rw [en, reserve_even]
      have hfac : (3:Int)^n-1=((3:Int)^m-1)*((3:Int)^m+1) := by
        rw [show n=m+m by omega,Int.pow_add]
        grind
      rcases Nat.mod_two_eq_zero_or_one m with he'|ho''
      · rw [ite_eq_left he'] at hm'
        have hb : OddAt ((3:Int)^m+1) 1 := ⟨(3:Int)^m / 4, by rw [Int.pow_one]; omega⟩
        exact ⟨k+1,by omega,by omega,by omega,hfac ▸ odd_mul ha hb⟩
      · rw [ite_eq_right (by omega : m%2≠0)] at hm'
        have hb : OddAt ((3:Int)^m+1) 2 :=
          ⟨(3:Int)^m / 8, by rw [show (2:Int)^2=4 by decide]; omega⟩
        have hres : reserve (m-1) = reserve m := by
          rw [show m-1=2*(m/2) by omega,reserve_even]
          exact (reserve_odd (m/2) ▸ congrArg reserve (show 2*(m/2)+1=m by omega))
        exact ⟨k+2,by omega,by have := ho' ho''; omega,by omega,hfac ▸ odd_mul ha hb⟩
    · rw [ite_eq_right (by omega : n%2≠0)] at H
      have hr : reserve (n-1) = reserve n := by
        rw [show n-1=2*(n/2) by omega,reserve_even]
        exact (reserve_odd (n/2) ▸ congrArg reserve (show 2*(n/2)+1=n by omega))
      exact ⟨1,by omega,by omega,by omega,(3:Int)^n / 4,by rw [Int.pow_one]; omega⟩

theorem even_or_odd (z : Int) (k : Nat) :
    (∃ j, j ≤ k ∧ OddAt z j) ∨ ∃ y : Int, z = 2^(k+1)*y := by
  induction k generalizing z with
  | zero =>
    by_cases h : z%2=0
    · exact .inr ⟨z/2,by rw [Int.pow_one]; omega⟩
    · exact .inl ⟨0,by decide,z/2,by rw [Int.pow_zero]; omega⟩
  | succ k ih =>
    by_cases h : z%2=0
    · have hz : z=2*(z/2) := by omega
      rcases ih (z/2) with ⟨j,hj,r,hr⟩ | ⟨y,hy⟩
      · exact .inl ⟨j+1,by omega,r,by rw [Int.pow_succ]; grind⟩
      · exact .inr ⟨y,by rw [Int.pow_succ _ (k+1)]; grind⟩
    · exact .inl ⟨0,by omega,z/2,by rw [Int.pow_zero]; omega⟩

theorem halve (g k : Nat) (a : Int) : Moves g (2^k*a) g a k := by
  induction k with
  | zero => simpa using Moves.nil g a
  | succ k ih =>
    refine .cons ⟨0,0,by decide,by decide,rfl,?_⟩ ih
    simp only [Int.pow_succ,Int.pow_zero,Int.one_mul,Int.natCast_zero]
    grind

theorem half_size (k : Nat) (a : Int) : a.natAbs ≤ (2^k*a).natAbs := by
  rw [Int.natAbs_mul]
  apply Nat.le_mul_of_pos_left
  simp [Int.natAbs_pow, Nat.two_pow_pos]

theorem hold (g k : Nat) (hk : 1 ≤ k) (h : OddAt ((3:Int)^g-1) k) (d : Int) :
    ∃ (j : Nat) (a : Int), j ≤ k ∧ a%2=1 ∧
      Moves g d g a j ∧ 2*a.natAbs ≤ 3*d.natAbs + 3^g := by
  rcases even_or_odd d k with ⟨j,hj,r,hr⟩|⟨y,hy⟩
  · subst d
    exact ⟨j,2*r+1,hj,by omega,halve g j _,by have := half_size j (2*r+1); have := Nat.pow_pos (by decide : 0<3) (n := g); omega⟩
  · obtain ⟨r,hr⟩ := h
    cases k with
    | zero => omega
    | succ k =>
      let a := 6*y-(2*r+1)
      have H : 2*((2:Int)^k*a) = 3*d+1-(3:Int)^g := by
        unfold a
        rw [Int.pow_succ] at hr
        rw [Int.pow_succ,Int.pow_succ] at hy
        grind
      have hnext : Next g d g (2^k*a) := by
        refine ⟨1,1,by decide,by decide,rfl,?_⟩
        simpa using H
      refine ⟨k+1,a,by omega,by unfold a; omega,.cons hnext (halve g k a),?_⟩
      have hs := half_size k a
      have hpos : 0 < (3:Nat)^g := Nat.pow_pos (by decide)
      have cast : ((3:Nat)^g : Int) = (3:Int)^g := by simp
      omega

theorem drop (g : Nat) (d : Int) :
    ∃ (n : Nat) (u : Int), n + reserve g ≤ 3 + reserve (g+1) ∧
      Moves (g+1) d g u n ∧
      4*(u.natAbs + 3^g) ≤ 3*(d.natAbs + 3^(g+1)) := by
  obtain ⟨k,hk,hc,_,ha⟩ := triple_cost (g+1) (by omega)
  rw [Nat.add_sub_cancel] at hc
  obtain ⟨j,a,hj,hb,hm,hs⟩ := hold _ _ hk ha d
  let u := (a - (3:Int)^g) / 2
  have hu : 2*u = a - (3:Int)^g := by unfold u; have := triple_odd g; omega
  have hn : Next (g+1) a g u := by
    refine ⟨1,0,by decide,by decide,rfl,?_⟩
    simpa using hu
  refine ⟨j+1,u,by omega,hm.append (.cons hn (.nil g u)),?_⟩
  rw [Nat.pow_succ] at hs ⊢
  have hp := Nat.pow_pos (by decide : 0<3) (n := g)
  have cast : ((3:Nat)^g : Int) = (3:Int)^g := by simp
  omega

theorem to_tie (g : Nat) (d : Int) :
    ∃ (n : Nat) (u : Int), n ≤ 3*g + reserve g ∧
      Moves g d 0 u n ∧ u.natAbs + 1 ≤ d.natAbs + 3^g := by
  induction g generalizing d with
  | zero => exact ⟨0,d,by omega,.nil _ _,by simp⟩
  | succ g ih =>
    obtain ⟨k,a,hk,hm,hs⟩ := drop g d
    obtain ⟨j,u,hj,hn,hu⟩ := ih a
    exact ⟨k+j,u,by omega,hm.append hn,by omega⟩

#print axioms to_tie
end AffinePair
