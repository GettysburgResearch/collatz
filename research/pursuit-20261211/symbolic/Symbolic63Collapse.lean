import Symbolic63Gradient

/-!
An arbitrary run of signed transitions can be contracted before a branch is
chosen. The integer deciding the principal term is independent of the mark.
-/

namespace Symbolic63

namespace Mark

variable (M : Mark)

theorem below {K : Nat} (hk : ∀ i, i < K → M.d i = 0) (n : Nat)
    (hn : n+1 < 2*K) : M.b n = M.b 0 := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases he : n = 0
    · rw [he]
    have ht := ih (n/2) (by omega) (by omega)
    by_cases h2 : n % 2 = 0
    · rw [← M.even (n/2),show 2*(n/2) = n by omega] at ht
      exact ht
    · have hd := hk (n/2+1) (by omega)
      unfold d at hd
      rw [show 2*(n/2+1)-1 = n by omega,show n/2+1-1 = n/2 by omega] at hd
      omega

theorem left_shift (a l : Nat) : M.b (2^a*l-1) = M.b (3^a*l-1) := by
  induction a generalizing l with
  | zero => simp
  | succ a ih =>
    rw [Nat.pow_succ,Nat.pow_succ,
        show 2^a*2*l = 2*(2^a*l) by ac_rfl,M.odd_shift,
        show 3*(2^a*l) = 2^a*(3*l) by ac_rfl,ih,Nat.mul_assoc]

theorem unroll_right (a l : Nat) : M.b (2*(4^a*l)+1) = M.b (2*(3^a*l)+1) := by
  induction a generalizing l with
  | zero => simp
  | succ a ih =>
    rw [Nat.pow_succ,Nat.pow_succ,Nat.mul_right_comm (4^a) 4 l,M.odd,
        show 3*(4^a*l*4)+2 = 2*(2*(4^a*(3*l))+1) by
          rw [show 4^a*(3*l) = 3*(4^a*l) by ac_rfl]; omega,
        M.even,ih,Nat.mul_assoc]

theorem strip_divisions (n a : Nat) : M.b (2^a*n) = M.b n := by
  induction a with
  | zero => simp
  | succ a ih =>
    rw [Nat.pow_succ,show 2^a*2*n = 2*(2^a*n) by ac_rfl,M.even,ih]

theorem right_arm (a l : Nat) :
    M.d (4^a*l+1) = M.d (3^a*l+1) + (M.b (3^a*l) - M.b l) := by
  have he : M.b (4^a*l) = M.b l := by
    rw [show 4 = 2^2 by decide,← Nat.pow_mul,M.strip_divisions]
  unfold d
  rw [show 2*(4^a*l+1)-1 = 2*(4^a*l)+1 by omega,
      show 2*(3^a*l+1)-1 = 2*(3^a*l)+1 by omega,
      show 4^a*l+1-1 = 4^a*l by omega,
      show 3^a*l+1-1 = 3^a*l by omega, M.unroll_right,he]
  omega

theorem outer_arm (a l t : Nat) (ht : 3^a*l+1 = 2*t) :
    M.d (2*(4^a*l)+1) = M.b (3^a*l) - M.b l := by
  have h := M.right_arm a (2*l)
  rw [show 4^a*(2*l) = 2*(4^a*l) by ac_rfl,
      show 3^a*(2*l) = 2*(3^a*l) by ac_rfl, M.even,M.even,
      show 2*(3^a*l)+1 = 4*(t-1)+3 by omega,M.vanishes] at h
  omega

theorem terminal (a l t : Nat) (ht : 3^a*l+1 = 2*t) :
    M.d t = M.b (3^a*l) - M.b (2^a*l-1) := by
  unfold d
  rw [show 2*t-1 = 3^a*l by omega, M.left_shift,
      show 3^a*l-1 = 2*(t-1) by omega, M.even]

theorem cancel_run (a l t : Nat) (ht : 3^a*l+1 = 2*t) :
    M.d (4^a*l+1) = M.d (2*t) + M.d t + (M.b (2^a*l-1) - M.b l) ∧
    M.d (2*(4^a*l)+1) = M.d t + (M.b (2^a*l-1) - M.b l) := by
  have he := M.right_arm a l
  rw [ht] at he
  have ho := M.outer_arm a l t ht
  have h := M.terminal a l t ht
  omega

theorem exclusive (r q : Nat) (hq : q % 2 = 1) :
    (3^r*q % 4 = 1 ∧ M.d (2*(2^r*q)) = 0) ∨
    (3^r*q % 4 = 3 ∧ M.d (2^r*q) = 0) := by
  have ho := three_odd r q hq
  by_cases h : 3^r*q % 4 = 1
  · left
    refine ⟨h,?_⟩
    rw [M.swap,show 3*(2^r*q) = 2^r*(3*q) by ac_rfl, M.normalize,
        show 3^r*(3*q) = 3*(3^r*q) by ac_rfl,
        show 3*(3^r*q) = 4*(3*(3^r*q)/4)+3 by omega,M.vanishes]
  · right
    refine ⟨by omega,?_⟩
    rw [M.normalize,show 3^r*q = 4*(3^r*q/4)+3 by omega,M.vanishes]

theorem principal (a l r q : Nat) (hq : q % 2 = 1)
    (ht : 3^a*l+1 = 2*(2^r*q)) :
    let t := 2^r*q
    let c := M.b (2^a*l-1) - M.b l
    (3^r*q % 4 = 1 ∧ M.d (4^a*l+1) = M.d t + c ∧
      M.d (2*(4^a*l)+1) = M.d t + c) ∨
    (3^r*q % 4 = 3 ∧ M.d (4^a*l+1) = M.d (2*t) + c ∧
      M.d (2*(4^a*l)+1) = c) := by
  dsimp only
  obtain ⟨he,ho⟩ := M.cancel_run a l _ ht
  rcases M.exclusive r q hq with ⟨h,hz⟩ | ⟨h,hz⟩
  · exact Or.inl ⟨h,by omega,ho⟩
  · exact Or.inr ⟨h,by omega,by omega⟩

theorem floor_transfer {K : Nat} (hk : ∀ i, i < K → M.d i = 0)
    (a l r q : Nat) (ha : 1 ≤ a) (hq : q % 2 = 1)
    (ht : 3^a*l+1 = 2*(2^r*q)) (hsmall : 2^a*l < 2*K) :
    let t := 2^r*q
    (3^r*q % 4 = 1 ∧ M.d (4^a*l+1) = M.d t ∧ M.d (2*(4^a*l)+1) = M.d t) ∨
    (3^r*q % 4 = 3 ∧ M.d (4^a*l+1) = M.d (2*t) ∧ M.d (2*(4^a*l)+1) = 0) := by
  have hpow : 2 ≤ 2^a := Nat.pow_le_pow_right (n := 2) (i := 1) (by decide) ha
  have hl := Nat.mul_le_mul_right l hpow
  have h1 := M.below hk l (by omega)
  have h2 := M.below hk (2^a*l-1) (by omega)
  have hp := M.principal a l r q hq ht
  dsimp only at hp ⊢
  omega

-- A finite adversarial check with symbolic colors. Even the indicated twelve-step
-- loop in the unguarded table cannot be followed by a nonzero signed difference.
theorem loop_break : M.d 217 = -M.d 14 ∧ M.d 289 = 0 := by
  have z2 : M.d 2 = 0 := (M.swap 1).trans (M.vanishes 0)
  have z8 : M.d 8 = 0 := (M.normalize 3 1).trans (M.vanishes 6)
  have z9 : M.d 9 = 0 := by
    have h : M.d 9 = M.d 7 + (M.d 2 + (M.d 1 - M.d 1)) :=
      M.four_terms (a := 0) (q := 9) (m := 2) (j := 1) (k := 0) rfl rfl
    have z7 : M.d 7 = 0 := M.vanishes 1
    omega
  have z4 : M.d 4 = 0 := (M.normalize 2 1).trans z9
  have z5 : M.d 5 = 0 := by
    have h : M.d 5 = M.d 4 + (M.d 2 + (M.d 1 - M.d 1)) :=
      M.four_terms (a := 0) (q := 5) (m := 1) (j := 0) (k := 0) rfl rfl
    omega
  have z41 : M.d 41 = 0 := by
    have h : M.d 41 = M.d 31 + (M.d 8 + (M.d 5 - M.d 3)) :=
      M.four_terms (a := 0) (q := 41) (m := 10) (j := 1) (k := 2) rfl rfl
    have z31 : M.d 31 = 0 := M.vanishes 7
    have z3 : M.d 3 = 0 := M.vanishes 0
    omega
  have h1 : M.d 217 = M.d 163 + (M.d 41 + (M.d 27 - M.d 14)) :=
    M.four_terms (a := 0) (q := 217) (m := 54) (j := 1) (k := 13) rfl rfl
  have h2 : M.d 289 = M.d 217 + (M.d 14 + (M.d 9 - M.d 5)) :=
    M.four_terms (a := 0) (q := 289) (m := 72) (j := 3) (k := 4) rfl rfl
  have z163 : M.d 163 = 0 := M.vanishes 40
  have z27 : M.d 27 = 0 := M.vanishes 6
  omega

end Mark

end Symbolic63

#print axioms Symbolic63.Mark.cancel_run
#print axioms Symbolic63.Mark.exclusive
#print axioms Symbolic63.Mark.principal
#print axioms Symbolic63.Mark.floor_transfer
#print axioms Symbolic63.Mark.loop_break
