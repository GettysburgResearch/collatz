import Symbolic63Defect

/-!
Elementary antichain and clock calculations for Symbolic63Tail.md.
All graph statements apply to a deterministic map. The last numerical
lemma supplies an actual odd unit sibling of bounded size.
-/
namespace Symbolic63.Tail
open Symbolic63.Defect

def run (S : Nat → Nat) (x : Nat) : Nat → Nat
  | 0 => x
  | n+1 => S (run S x n)

theorem run_add (S : Nat → Nat) (x m n : Nat) :
    run S x (m+n) = run S (run S x m) n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [Nat.add_succ,run,ih,run]

def Antichain (S : Nat → Nat) (A : Nat → Prop) : Prop :=
  ∀ x, A x → ∀ n, 0 < n → ¬ A (run S x n)

def Lift (S : Nat → Nat) (A : Nat → Prop) (D : Nat → Nat) (x : Nat) : Prop :=
  ∃ y, A y ∧ run S x (D y) = y

theorem one_visit {S : Nat → Nat} {A : Nat → Prop} (h : Antichain S A)
    {x i j : Nat} (hi : A (run S x i)) (hj : A (run S x j)) : i=j := by
  have aux (a b : Nat) (ha : A (run S x a)) (hb : A (run S x b)) : b ≤ a := by
    apply Nat.le_of_not_gt
    intro lt
    apply h _ ha (b-a) (by omega)
    rw [← run_add,Nat.add_sub_of_le (Nat.le_of_lt lt)]
    exact hb
  exact Nat.le_antisymm (aux j i hj hi) (aux i j hi hj)

/-- Depth may be chosen separately for each target. -/
theorem lift_antichain {S : Nat → Nat} {A : Nat → Prop}
    (h : Antichain S A) (D : Nat → Nat) : Antichain S (Lift S A D) := by
  rintro x ⟨y,hy,ey⟩ t ht ⟨z,hz,ez⟩
  rw [← run_add] at ez
  have e : D y=t+D z := one_visit h (ey.symm ▸ hy : A (run S x (D y)))
    (ez.symm ▸ hz : A (run S x (t+D z)))
  rw [e,ez] at ey
  subst z
  omega

theorem run_first (S : Nat → Nat) (x n : Nat) :
    run S x (n+1) = run S (S x) n := by
  rw [Nat.add_comm,run_add]
  rfl

theorem replace_first {S : Nat → Nat} {A : Nat → Prop} {D : Nat → Nat}
    (hd : ∀ y, A y → 0 < D y)
    {x z : Nat} (h : Lift S A D x) (he : S z = S x) : Lift S A D z := by
  obtain ⟨y,hy,ey⟩ := h
  refine ⟨y,hy,?_⟩
  obtain ⟨n,hn⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt (hd y hy))
  rw [hn,run_first] at ey
  rw [hn,run_first,he,ey]

theorem step_bound {S : Nat → Nat} (hs : ∀ x, S x ≤ 2*x) (x n : Nat) :
    run S x n ≤ 2^n*x := by
  induction n with
  | zero => simp [run]
  | succ n ih =>
    rw [run,Nat.pow_succ,Nat.mul_comm (2^n),Nat.mul_assoc]
    exact Nat.le_trans (hs _) (Nat.mul_le_mul_left _ ih)

def depth (x : Nat) := x.log2 / 200

/-- Each source can pay for at most two target depths. -/
theorem multiplicity {S : Nat → Nat} (hs : ∀ x, S x ≤ 2*x)
    {x i j : Nat} (hi : depth (run S x i)=i)
    (hj : depth (run S x j)=j) : j ≤ i+1 := by
  by_cases le : j ≤ i
  · omega
  have pos : run S x j ≠ 0 := by
    intro h
    rw [h] at hj
    have : depth 0=0 := by decide
    omega
  have h : run S x j ≤ 2^(j-i)*run S x i := by
    have d := step_bound hs (run S x i) (j-i)
    rw [← run_add,Nat.add_sub_of_le (by omega)] at d
    exact d
  have b := Nat.lt_log2_self (n:=run S x i)
  have a := Nat.lt_of_le_of_lt h (Nat.mul_lt_mul_of_pos_left b (Nat.pow_pos (by decide)))
  rw [← Nat.pow_add,← Nat.log2_lt pos] at a
  unfold depth at hi hj
  omega

/-- Distinct offshoots at different sites of a simple forward path cannot
    be visited by the same start, even with differing visit times. -/
theorem offshoots {S : Nat → Nat} {y : Nat}
    (simple : ∀ i j, run S y i=run S y j → i=j)
    {z : Nat → Nat} (hz : ∀ i, S (z i)=run S y (i+1))
    (hne : ∀ i, z i ≠ run S y i)
    {x n m i j : Nat} (hi : run S x n=z i) (hj : run S x m=z j) : i=j := by
  have aux (a b g l : Nat) (ha : run S x a=z g) (hb : run S x b=z l) : b ≤ a := by
    apply Nat.le_of_not_gt
    intro lt
    have e : z l = run S y (g+1+(b-(a+1))) := by
      have h : run S x (a+1)=run S y (g+1) := by rw [run,ha,hz]
      rw [run_add,← h,← run_add,Nat.add_sub_of_le (by omega)]
      exact hb.symm
    have t := simple (l+1) ((g+1+(b-(a+1)))+1) ((hz l).symm.trans (congrArg S e))
    apply hne l
    rw [e,show g+1+(b-(a+1))=l by omega]
  have n₀ := Nat.le_antisymm (aux m n j i hj hi) (aux n m i j hi hj)
  subst n
  have he := hi.symm.trans hj
  have := simple _ _ ((hz i).symm.trans ((congrArg S he).trans (hz j)))
  omega

private theorem two_options {y : Nat} (h : y%3 ≠ 0) :
    ∃ a b : Nat, 0<a ∧ a≤6 ∧ 0<b ∧ b≤6 ∧ a≠b ∧
      (2^a*y%9=4 ∨ 2^a*y%9=7) ∧ (2^b*y%9=4 ∨ 2^b*y%9=7) := by
  have check : ∀ i : Fin 9, i.val%3 ≠ 0 → ∃ a b : Fin 7,
      0<a.val ∧ 0<b.val ∧ a.val≠b.val ∧
      (2^a.val*i.val%9=4 ∨ 2^a.val*i.val%9=7) ∧
      (2^b.val*i.val%9=4 ∨ 2^b.val*i.val%9=7) := by decide +kernel
  obtain ⟨a,b,ha,hb,he,h1,h2⟩ := check ⟨y%9,by omega⟩ (by simp;omega)
  refine ⟨a,b,ha,by omega,hb,by omega,he,?_,?_⟩
  · simpa only [Nat.mul_mod (2^a.val) y 9,Nat.mul_mod (2^a.val) (y%9) 9,
      Nat.mod_mod] using h1
  · simpa only [Nat.mul_mod (2^b.val) y 9,Nat.mul_mod (2^b.val) (y%9) 9,
      Nat.mod_mod] using h2

theorem sibling {y : Nat} (hy : 0<y) (h : y%3 ≠ 0) (old : Nat) :
    ∃ x a : Nat, x ≠ old ∧ 0<x ∧ x%2=1 ∧ x%3≠0 ∧ x≤22*y ∧
      0<a ∧ a≤6 ∧ 2^a*y=3*x+1 := by
  obtain ⟨a,b,ha,ua,hb,ub,ne,ra,rb⟩ := two_options h
  have pa := parent hy ha (by omega)
  have pb := parent hy hb (by omega)
  have d : inv y a ≠ inv y b := by
    intro he
    apply ne
    have z : 2^a*y=2^b*y := by rw [pa.2.2,pb.2.2,he]
    have zz := Nat.eq_of_mul_eq_mul_right hy z
    exact Nat.le_antisymm
      ((Nat.pow_le_pow_iff_right (by decide : 1<2)).mp (Nat.le_of_eq zz))
      ((Nat.pow_le_pow_iff_right (by decide : 1<2)).mp (Nat.le_of_eq zz.symm))
  have wa := Nat.mul_le_mul_right y (Nat.pow_le_pow_right (by decide : 0<2) ua)
  have wb := Nat.mul_le_mul_right y (Nat.pow_le_pow_right (by decide : 0<2) ub)
  by_cases ea : inv y a=old
  · exact ⟨inv y b,b,by omega,pb.1,pb.2.1,by omega,by omega,hb,ub,pb.2.2⟩
  · exact ⟨inv y a,a,ea,pa.1,pa.2.1,by omega,by omega,ha,ua,pa.2.2⟩

end Symbolic63.Tail
#print axioms Symbolic63.Tail.lift_antichain
#print axioms Symbolic63.Tail.replace_first
#print axioms Symbolic63.Tail.multiplicity
#print axioms Symbolic63.Tail.offshoots
#print axioms Symbolic63.Tail.sibling
