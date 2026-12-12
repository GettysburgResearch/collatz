import Pointwise63Slide

/-!
A trajectory avoiding 1 sweeps every unit residue in a ternary
shell, with an explicit number of disjoint clock blocks.
-/
namespace ShellSweep
open Pointwise63Slide

def time (e : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => time e n + e n

theorem growth {x e : Nat → Nat} (h : OddPath x e)
    (n : Nat) (bad : ∀ i<n, x i≠1) :
    2^(4*time e n) * (x n)^4 ≤ 2^(7*n) * (x 0)^4 := by
  induction n with
  | zero => simp [time]
  | succ n ih =>
    have low := h.positive n
    have odd := h.odd n
    have miss := bad n (by omega)
    have bound : (2^(e n)*x (n+1))^4 ≤ 2^7*(x n)^4 := by
      rw [h.step]
      have hc : 3*(3*x n+1) ≤ 10*x n := by omega
      have q := Nat.pow_le_pow_left hc 4
      rw [Nat.mul_pow,Nat.mul_pow 10] at q
      omega
    rw [Nat.mul_pow,←Nat.pow_mul,Nat.mul_comm (e n) 4] at bound
    have t := ih (fun i hi => bad i (by omega))
    rw [time,Nat.mul_add,Nat.pow_add,Nat.mul_assoc,Nat.mul_succ 7,Nat.pow_add]
    have a := Nat.mul_le_mul_left (2^(4*time e n)) bound
    have b := Nat.mul_le_mul_left (2^7) t
    grind

theorem advance {x e : Nat → Nat} (h : OddPath x e)
    (n R : Nat) (bad : ∀ i<n, x i≠1) (hx : x 0 ≤ 2^R) :
    4*time e n ≤ 7*n+4*R := by
  have a := growth h n bad
  have b : 1 ≤ (x n)^4 := Nat.pow_pos (h.positive n)
  have c := Nat.pow_le_pow_left hx 4
  have d : 2^(4*time e n) ≤ 2^(7*n+4*R) := by
    rw [Nat.pow_add,Nat.mul_comm 4 R,Nat.pow_mul 2 R 4]
    exact Nat.le_trans (by simpa using Nat.mul_le_mul_left (2^(4*time e n)) b)
      (Nat.le_trans a (Nat.mul_le_mul_left _ c))
  exact (Nat.pow_le_pow_iff_right (by decide : 1<2)).mp d

theorem sweep {x e : Nat → Nat} (h : OddPath x e) (n t : Nat)
    (ht : time e n+t ≤ 2*n) :
    ∃ j, j≤n ∧ time e j+t=2*j := by
  induction n with
  | zero => exact ⟨0,by omega,by omega⟩
  | succ n ih =>
    by_cases hit : time e n+t ≤ 2*n
    · obtain ⟨j,hj,e⟩ := ih hit
      exact ⟨j,by omega,e⟩
    · rw [time] at ht
      have := h.coast n
      exact ⟨n+1,by omega,by rw [time];omega⟩

theorem block {x e : Nat → Nat} (h : OddPath x e)
    (n R l b y z : Nat) (bad : ∀ i<n, x i≠1) (hx : x 0≤2^R)
    (hy : y%3≠0) (hz : z%3≠0)
    (enough : 4*(b+2*3^l)+4*R ≤ n) :
    ∃ j t, j≤n ∧ b≤t ∧ t<b+2*3^l ∧ time e j+t=2*j ∧
      2^t*y%3^(l+1)=z%3^(l+1) := by
  have offset : 2^b*y%3≠0 := by
    induction b with
    | zero => simpa using hy
    | succ b ih =>
      have hb := ih (by
        have : 0 < 3^l := Nat.pow_pos (by decide)
        omega)
      rw [Nat.pow_succ',Nat.mul_assoc]
      omega
  obtain ⟨i,hi,q⟩ := unit_grid l (2^b*y) z offset hz
  have a := advance h n R bad hx
  obtain ⟨j,hj,bj⟩ := sweep h n (b+i) (by omega)
  refine ⟨j,b+i,hj,by omega,by omega,bj,?_⟩
  rw [Nat.add_comm b i,Nat.pow_add,Nat.mul_assoc]
  exact q

end ShellSweep
#print axioms ShellSweep.growth
#print axioms ShellSweep.advance
#print axioms ShellSweep.sweep
#print axioms ShellSweep.block
