import Greedy

/-! Explicit clocks and power estimates for the rational shifts. -/
namespace TernaryLanding
open AffinePair

theorem carry_bounds (j : Nat) (x : Int) :
    0 ≤ 2^j*run x j - 3^odds x j*x ∧
      2^j*run x j - 3^odds x j*x ≤ 3^j-2^j := by
  induction j generalizing x with
  | zero => simp [run,odds]
  | succ j ih =>
    have h := ih (step x)
    have hs := step_eq x
    have hb := bit_cast x
    have hx := weight_bound j (step x)
    have h3 := Int.ofNat_le.mpr (Nat.pow_le_pow_right (by decide : 0<3) hx)
    simp at h3
    have hp : 0 < (3:Int)^odds (step x) j := Int.pow_pos (by decide)
    rw [run,odds,Int.pow_add 3,Int.pow_succ 2,Int.pow_succ 3]
    have eq : (2:Int)^j*2*run (step x) j - 3^odds (step x) j*3^bit x*x =
        2*(2^j*run (step x) j - 3^odds (step x) j*step x) + 3^odds (step x) j*bit x := by
      grind
    rw [eq]
    rcases (by omega : bit x=0 ∨ bit x=1) with e|e <;> rw [e] <;> simp <;> omega

theorem clocks (J K P t : Nat) (hbig : 512 ≤ P) (hJ : 64*J ≤ P)
    (hK : K < J) (hr : t+1 ≤ P) (hr' : P ≤ J+(t+1)) :
    ∃ M : Nat, 2^(J+1)*3^(t+1) < 2^M ∧ 2^M ≤ 2^(J+2)*3^(t+1) ∧
      J+M ≤ 2*P ∧ 4*(J+K+3)+5*t+11 ≤ 4*M := by
  let R := t+1
  let D := 2^(J+1)*3^R
  let M := D.log2+1
  have hD : D ≠ 0 := Nat.ne_of_gt (Nat.mul_pos (Nat.two_pow_pos _) (Nat.pow_pos (by decide)))
  obtain ⟨hlo,hhi⟩ := (Nat.log2_eq_iff hD).mp rfl
  have hM : 2^M ≤ 2^(J+2)*3^R := by
    unfold M
    rw [Nat.pow_succ,Nat.pow_succ 2 (J+1),Nat.mul_right_comm _ 2 (3^R)]
    exact Nat.mul_le_mul_right _ hlo
  have hm1 : 3*M ≤ (J+2)*3+5*R := by
    apply (Nat.pow_le_pow_iff_right (by decide : 1<2)).mp
    rw [Nat.mul_comm 3 M,Nat.pow_mul,Nat.pow_add 2 ((J+2)*3),Nat.pow_mul 2 (J+2),Nat.pow_mul 2 5]
    apply Nat.le_trans (Nat.pow_le_pow_left hM 3)
    rw [Nat.mul_pow,←Nat.pow_mul 3 R,Nat.mul_comm R,Nat.pow_mul]
    exact Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (by decide : 3^3 ≤ 2^5) R)
  have hm2 : (J+1)*2+3*R ≤ M*2 := by
    apply (Nat.pow_le_pow_iff_right (by decide : 1<2)).mp
    rw [Nat.pow_add,Nat.pow_mul,Nat.pow_mul 2 3,Nat.pow_mul 2 M]
    apply Nat.le_trans _ (Nat.pow_le_pow_left (Nat.le_of_lt hhi) 2)
    unfold D
    rw [Nat.mul_pow,←Nat.pow_mul 3 R,Nat.mul_comm R,Nat.pow_mul]
    exact Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (by decide : 2^3 ≤ 3^2) R)
  change (J+1)*2+3*(t+1) ≤ M*2 at hm2
  change 3*M ≤ (J+2)*3+5*(t+1) at hm1
  exact ⟨M,hhi,hM,by omega,by omega⟩

theorem precision (J K P t j : Nat) (hbig : 512 ≤ P) (hJ : 64*J ≤ P)
    (hK : K < J) (hr : t+1 ≤ P) (hj : 4*j ≤ 4*(J+K+3)+5*t+3) :
    2^((P+3)/4)*(6*2^(J+j)) ≤ 3^P := by
  let L := (P+3)/4+(3+(J+j))
  have low : 2^((P+3)/4)*(6*2^(J+j)) ≤ 2^L := by
    unfold L
    rw [Nat.pow_add 2 ((P+3)/4),Nat.pow_add 2 3]
    exact Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ (by decide : 6 ≤ 2^3))
  apply Nat.le_trans low
  have e : L*16 ≤ 25*P := by unfold L;omega
  have hi := Nat.pow_le_pow_right (by decide : 0<2) e
  have le : 2^(L*16) ≤ (3^16)^P := by
    apply Nat.le_trans hi
    rw [Nat.pow_mul]
    exact Nat.pow_le_pow_left (by decide : 2^25 ≤ 3^16) P
  rw [Nat.pow_mul,←Nat.pow_mul 3,Nat.mul_comm 16,Nat.pow_mul] at le
  exact (Nat.pow_le_pow_iff_left (by decide : 16 ≠ 0)).mp le

end TernaryLanding
