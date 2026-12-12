import Pointwise63Atoms

/-! Shortcut parity at one late time. -/
namespace OneBit
open Pointwise63.Atoms

theorem branch (x : Nat) : 2*T x=3^(x%2)*x+(x%2) := by
  by_cases e : x%2=0
  · simp [T,e]; omega
  · have h : x%2=1 := by omega
    simp [T,h]; omega

-- Adding half the period flips the last bit. Iterate with fresh
-- odd multipliers at earlier steps.
theorem shift (x n t d : Nat) :
    ∃ r, r%2=d%2 ∧ run (x+d*2^(n+t)) n=run x n+r*2^t := by
  induction n generalizing t with
  | zero => exact ⟨d,rfl,by simp [run]⟩
  | succ n ih =>
    obtain ⟨r,hr,h⟩ := ih (t+1)
    rw [show n+(t+1)=n+1+t by omega] at h
    rw [run,run,h,Nat.pow_succ]
    let y := run x n
    change ∃ z : Nat, z%2=d%2 ∧ T (y+r*(2^t*2))=T y+z*2^t
    by_cases e : y%2=0
    · refine ⟨r,hr,?_⟩
      rw [← Nat.mul_assoc]
      unfold T; split <;> omega
    · refine ⟨3*r,by omega,?_⟩
      rw [← Nat.mul_assoc,Nat.mul_assoc 3]
      unfold T; split <;> omega

theorem flip (x n : Nat) :
    run (x+2^n) n%2 + run x n%2 = 1 := by
  obtain ⟨r,a,b⟩ := shift x n 0 1
  simp at a b
  omega

-- Before visiting 1, every odd departure has 3*x+1 ≤ (10/3)*x.
-- Using (10/3)^4 < 2^7 gives the cleared physical bound.
theorem expansion (x n : Nat) (above : ∀ i, i < n → 1 < run x i) :
    2^(4*n) * (run x n)^4 ≤ 2^(7*odds x n) * x^4 := by
  induction n with
  | zero => simp [odds,run]
  | succ n ih =>
    have hx := above n (Nat.lt_succ_self n)
    have h := ih (fun i hi => above _ (by omega))
    have step : (2*T (run x n))^4 ≤ 2^(7*(run x n%2)) * (run x n)^4 := by
      rw [branch]
      by_cases e : run x n%2=0
      · simp [e]
      · have o : run x n%2=1 := by omega
        rw [o]
        have p : 3*(3^1*run x n+1) ≤ 10*run x n := by omega
        have hp := Nat.pow_le_pow_left p 4
        rw [Nat.mul_pow, Nat.mul_pow 10] at hp
        omega
    rw [Nat.mul_pow] at step
    rw [run,odds,Nat.mul_add,Nat.mul_one,Nat.pow_add, Nat.mul_add 7,Nat.pow_add 2]
    calc
      _ = 2^(4*n)*(2^4*(T (run x n))^4) := by ac_rfl
      _ ≤ _ := Nat.mul_le_mul_left _ step
      _ = 2^(7*(run x n%2))*(2^(4*n)*(run x n)^4) := by ac_rfl
      _ ≤ _ := Nat.mul_le_mul_left _ h
      _ = _ := by ac_rfl

theorem bias {x n h : Nat} (small : x^4 ≤ 2^h)
    (above : ∀ i, i ≤ n → 1 < run x i) :
    4*n ≤ 7*odds x n+h := by
  have e := expansion x n (fun i hi => above i (by omega))
  have p := Nat.pow_pos (show 0 < run x n from by have := above n (by omega); omega) (n:=4)
  have l := Nat.le_trans (Nat.le_mul_of_pos_right _ p) e
  have r := Nat.le_trans l (Nat.mul_le_mul_left _ small)
  rw [← Nat.pow_add] at r
  apply Nat.le_of_not_gt
  intro f
  exact Nat.not_le_of_gt (Nat.pow_lt_pow_right (by decide : 1 < 2) f) r

-- The residual after removing the zero-mean term at y≡2 mod 3
-- is 3/(2*y*(2*y-1)), here after clearing denominators.
theorem residual (y : Nat) (h : 0 < y) :
    3*(2*y) = 3*(2*y-1)+3 := by omega

end OneBit
#print axioms OneBit.flip
#print axioms OneBit.expansion
#print axioms OneBit.bias
#print axioms OneBit.residual
