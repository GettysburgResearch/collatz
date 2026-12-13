import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
Finite classes in CUTOFF.md, using a scaled remainder.
The endpoint is the actual iterate, not a residue.
-/
namespace IntegralOrbits.Cutoff
open Finset

def T (x : ℕ) := if x%2 = 0 then x/2 else (3*x+1)/2
def q (x : ℕ) : ℕ → ℕ
  | 0 => 0
  | n+1 => (if x%2 = 0 then 0 else 1) + q (T x) n

theorem affine (x n : ℕ) :
    ∃ a : ℕ, 2^n * T^[n] x = 3^(q x n)*x+a ∧
      a + 3^(q x n) ≤ 2^n * 3^(q x n) := by
  induction n generalizing x with
  | zero =>
    exact ⟨0, by simp [q]⟩
  | succ n ih =>
    obtain ⟨a,ha,hb⟩ := ih (T x)
    rw [q, Function.iterate_succ_apply, pow_succ]
    by_cases e : x%2 = 0
    · rw [ite_eq_left e, zero_add]
      have p : T x * 2 = x := by unfold T; rw [ite_eq_left e]; omega
      refine ⟨2*a, ?_, by linarith only [hb, Nat.zero_le (3^(q (T x) n))]⟩
      calc
        _ = (2^n * T^[n] (T x)) * 2 := by ring
        _ = 3^(q (T x) n) * (T x * 2) + 2*a := by rw [ha]; ring
        _ = _ := by rw [p]
    · rw [ite_eq_right e, pow_add, pow_one]
      have p : T x * 2 = 3*x+1 := by unfold T; rw [ite_eq_right e]; omega
      refine ⟨2*a+3^(q (T x) n), ?_, ?_⟩
      · calc
          _ = (2^n * T^[n] (T x)) * 2 := by ring
          _ = 3^(q (T x) n) * (T x * 2) + 2*a := by rw [ha]; ring
          _ = _ := by rw [p]; ring
      · linarith only [hb,Nat.zero_le a,Nat.zero_le (3^(q (T x) n))]

/-- Count possible classes at a given grade, before adding the high part. -/
theorem class_range (n d b : ℕ) (lt : b < d*2^n) :
    T^[n] b < (d+1)*3^(q b n) := by
  obtain ⟨a,ha,hb⟩ := affine b n
  have ht := Nat.mul_lt_mul_of_pos_left lt (show 0 < 3^(q b n) by exact Nat.pow_pos (by decide))
  apply Nat.lt_of_mul_lt_mul_left (a := 2^n)
  linarith only [ha,hb,ht, Nat.zero_le (3^(q b n))]

/-- Candidate count at fixed endpoint z and grade k. The index v gives
the input a + d*v, and B bounds the numerator of its residual. -/
theorem candidates (s : Finset ℕ) (a d n k z B : ℕ) (hd : 0 < d)
    (same : ∀ v ∈ s, T^[n] (a+d*v) = z ∧ q (a+d*v) n = k)
    (small : ∀ v ∈ s, 2^n*z ≤ 3^k*(a+d*v)+B) :
    s.card ≤ B/(d*3^k)+1 := by
  by_cases h : s.Nonempty
  · obtain ⟨u,hu,hmin⟩ := exists_min_image s id h
    have sub : s ⊆ Icc u (u + B/(d*3^k)) := by
      intro v hv
      obtain ⟨hz,hq⟩ := same v hv
      obtain ⟨c,hc,_⟩ := affine (a+d*v) n
      rw [hz,hq] at hc
      have low : u ≤ v := hmin v hv
      have bound : (v-u)*(d*3^k) ≤ B := by
        rw [Nat.sub_mul]
        apply Nat.sub_le_iff_le_add.mpr
        linarith only [hc, small u hu, Nat.zero_le c]
      have hdiv := (Nat.le_div_iff_mul_le (Nat.mul_pos hd
        (show 0 < 3^k by exact Nat.pow_pos (by decide)))).mpr bound
      exact mem_Icc.mpr ⟨low, by omega⟩
    have hc := card_le_card sub
    rw [Nat.card_Icc,Nat.add_assoc,Nat.add_sub_cancel_left] at hc
    exact hc
  · simp [not_nonempty_iff_eq_empty.mp h]

/-- The size of a class cancels its weight before the Fourier sum.
A may include the sum over frequencies already. -/
theorem weighted {ι : Type*} (S : Finset ι) (A : ℝ) (size E : ι → ℝ)
    (bound : ∀ i ∈ S, size i * E i ≤ A) :
    (∑ i ∈ S, size i * E i) ≤ (S.card : ℝ) * A := by
  simpa only [sum_const, nsmul_eq_mul] using sum_le_sum bound

#print axioms affine
#print axioms class_range
#print axioms candidates
#print axioms weighted
end IntegralOrbits.Cutoff
