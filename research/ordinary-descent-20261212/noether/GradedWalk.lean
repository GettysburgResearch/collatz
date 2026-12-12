import GradedCut

/-!
An arithmetic bridge for the odd unit Syracuse map. The real input
`visits` follows from the reciprocal tail bound on simple paths.
-/
namespace GradedCut

private theorem large_pred (y : ℕ) (hy : y%3 ≠ 0) (N : ℕ) :
    ∃ x a : ℕ, N ≤ x ∧ x%2 = 1 ∧ x%3 ≠ 0 ∧ 0 < a ∧ 2^a*y = 3*x+1 := by
  induction N with
  | zero =>
    by_cases h : y%3 = 1
    · by_cases hz : (4*y-1)/3%3 = 0
      · refine ⟨4*((4*y-1)/3)+1, 4, ?_⟩
        norm_num
        omega
      · refine ⟨(4*y-1)/3, 2, ?_⟩
        norm_num
        omega
    · by_cases hz : (2*y-1)/3%3 = 0
      · refine ⟨4*((2*y-1)/3)+1, 3, ?_⟩
        norm_num
        omega
      · refine ⟨(2*y-1)/3, 1, ?_⟩
        norm_num
        omega
  | succ _ ih =>
    obtain ⟨x,a,hx,hodd,hunit,ha,he⟩ := ih
    refine ⟨64*x+21,a+6,by omega,by omega,by omega,by omega,?_⟩
    rw [pow_add, mul_comm (2^a), mul_assoc, he]
    ring

structure OddData where
  B : Set ℕ
  S : ℕ → ℕ
  g : ℕ → ℤ
  u : ℕ → ℝ
  domain : ∀ x ∈ B, x%2 = 1 ∧ x%3 ≠ 0
  forward : ∀ x ∈ B, S x ∈ B
  backward : ∀ y ∈ B, ∀ x a : ℕ, x%2 = 1 → x%3 ≠ 0 → 0 < a →
    2^a * y = 3*x + 1 → x ∈ B ∧ S x = y
  grade : ∀ x ∈ B, g (S x) = g x + 1
  inc : ∀ x ∈ B, 3*(x : ℝ)*(u (S x) - u x) = u x
  loc : ∀ x ∈ B, 0 < u x ∧ u x < 1
  visits : ∀ t : ℝ, t < 1 → ∃ M : ℕ, ∀ x ∈ B, u x ≤ t →
    ∃ k : ℕ, S^[k] x ≤ M

variable (O : OddData)

theorem grade_iter (x : ℕ) (hx : x ∈ O.B) (k : ℕ) :
    O.S^[k] x ∈ O.B ∧ O.g (O.S^[k] x) = O.g x + k := by
  induction k with
  | zero => exact ⟨hx,by simp⟩
  | succ k ih =>
    rw [Function.iterate_succ_apply']
    exact ⟨O.forward _ ih.1,by rw [O.grade _ ih.1, ih.2]; omega⟩

theorem late (t : ℝ) (ht : t < 1) :
    ∃ J : ℤ, ∀ x ∈ O.B, J ≤ O.g x → t < O.u x := by
  obtain ⟨M,hM⟩ := O.visits t ht
  obtain ⟨K,hK⟩ := ((Set.finite_Iic M).image O.g).bddAbove
  refine ⟨K+1, ?_⟩
  intro x hx h
  by_contra! h'
  obtain ⟨k,hk⟩ := hM x hx h'
  have ha : O.g (O.S^[k] x) ≤ K := hK ⟨_,hk,rfl⟩
  rw [(grade_iter O x hx k).2] at ha
  omega

theorem small_tail (d : ℝ) (hd : 0 < d) :
    ∃ M : ℕ, ∀ x ∈ O.B, M ≤ x → O.u (O.S x) - O.u x < d := by
  obtain ⟨M,hM⟩ := exists_nat_gt (1/d)
  refine ⟨M, ?_⟩
  intro x hx h
  have he := O.inc x hx
  have hx' : (M : ℝ) ≤ x := by exact_mod_cast h
  have hc := (div_lt_iff₀ hd).mp (hM.trans_le hx')
  have hn : 0 < (x : ℝ) := by
    have hodd := (O.domain x hx).1
    exact_mod_cast (show 0 < x by omega)
  by_contra! ha
  nlinarith [(O.loc x hx).2]

def toWalk : Walk O.B where
  g x := O.g x.val
  u x := O.u x.val
  S x := ⟨O.S x.val, O.forward x.val x.property⟩
  grade x := O.grade _ x.property
  up x := by
    have h := O.inc _ x.property
    have hp := (O.loc _ x.property).1
    change O.u x.val < O.u (O.S x.val)
    by_contra! hn
    nlinarith [Nat.cast_nonneg (α := ℝ) x.val]
  pos x := (O.loc _ x.property).1
  cap x := (O.loc _ x.property).2
  small d hd := by
    obtain ⟨M,hM⟩ := small_tail O d hd
    refine ((Set.finite_lt_nat M).preimage Subtype.val_injective.injOn).subset ?_
    intro x hx
    change x.val < M
    exact lt_of_not_ge (fun h ↦ (not_lt_of_ge hx) (hM x.val x.property h))
  late t ht := by
    obtain ⟨J,hJ⟩ := late O t ht
    exact ⟨J,fun x ↦ hJ x.val x.property⟩

theorem odd_lifts : lifts (toWalk O) := by
  intro y d hd
  obtain ⟨M,hM⟩ := small_tail O d hd
  obtain ⟨x,a,hx,hodd,hunit,ha,he⟩ := large_pred _ (O.domain _ y.property).2 M
  obtain ⟨hB,hS⟩ := O.backward _ y.property x a hodd hunit ha he
  refine ⟨⟨x,hB⟩,Subtype.ext hS,?_⟩
  have h := hM x hB hx
  rw [hS] at h
  change O.u y.val - d < O.u x
  linarith

theorem odd_derivative (b : O.B) (j : ℤ) (t : ℝ) :
    limitPoint (tail (toWalk O) j) t ↔ t ∈ tail (toWalk O) (j+1) :=
  derivative _ b (odd_lifts O) j t

theorem odd_finite_cut (j : ℤ) (t : ℝ) :
    {x ∈ O.B | j ≤ O.g x ∧ O.u x ≤ t ∧ t < O.u (O.S x)}.Finite := by
  refine ((finite_cut (toWalk O) j t).image Subtype.val).subset ?_
  rintro x ⟨hx,h⟩
  exact ⟨⟨x,hx⟩,h,rfl⟩

#print axioms late
#print axioms odd_derivative
#print axioms odd_finite_cut
end GradedCut
