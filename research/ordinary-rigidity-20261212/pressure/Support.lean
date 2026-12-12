import Anchor
import CertifiedReduction

/-!
# A linear functional of a single unmarked support

All the sign tests in the conclusion below refer only to membership in
one finite set of residues of affine numerators. An existence witness
includes the two finite tests that license the use of its row. The
implication to universal convergence needs no separate existence input.
-/

noncomputable section
namespace SupportSign
open OrdinaryWindow OrdinaryHardy RootAnchor Finset

def value (n k : ℕ) (z : ℤ) : ℝ :=
  ∑ x ∈ Icc 1 (2^n : ℕ),
    ((scan k (n+1) z (x+2^n) - scan k (n+1) z x : ℤ) : ℝ) / (x : ℝ)

def Witness : Prop :=
  ∀ ε : ℝ, 0 < ε → ∀ N : ℕ, ∃ n ≥ N, ∃ k : ℕ, ∃ z : ℤ,
    RootAnchor.Test k (n+1) z ∧ -ε * n ≤ value n k z

def Available : Prop := ∀ n : ℕ, ∃ k : ℕ, ∃ z : ℤ, RootAnchor.Test k (n+1) z

lemma orbit_nat (n x : ℕ) : orbit n x = (run n x : ℤ) := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih =>
    have h : RootAnchor.step x = (OrdinaryWindow.step x : ℤ) := by
      unfold RootAnchor.step OrdinaryWindow.step
      split <;> split <;> omega
    rw [orbit, run, h, ih]

theorem evaluate {n k : ℕ} {z : ℤ} (h : RootAnchor.Test k (n+1) z) :
    value n k z = OneDate.trace n := by
  unfold value OneDate.trace OneDate.obs OrdinaryCharge.total
  apply sum_congr rfl
  intro x _
  rw [linear_sign h, orbit_nat]
  unfold OneDate.term OneDate.label OneDate.sign
  have he : (if (run n x : ℤ)%2 = 1 then (-1:ℤ) else 1 : ℤ) =
      if run n x % 2 = 0 then 1 else -1 := by
    split <;> split <;> omega
  rw [he]
  split <;> norm_num

theorem sufficient (p : HighSources.Progression) (d : Visits.FloorInput)
    (w : Witness) : Converges := by
  apply (CollatzSign.reduction p d).mpr
  intro ε he N
  obtain ⟨n,hn,k,z,h,hv⟩ := w ε he N
  rw [evaluate h] at hv
  exact ⟨n,hn,hv⟩

theorem equiv (p : HighSources.Progression) (d : Visits.FloorInput)
    (av : Available) : Converges ↔ Witness := by
  refine ⟨?_,sufficient p d⟩
  intro hc ε he N
  obtain ⟨n,hn,hv⟩ := (CollatzSign.reduction p d).mp hc ε he N
  obtain ⟨k,z,h⟩ := av n
  refine ⟨n,hn,k,z,h,?_⟩
  rw [evaluate h]
  exact hv

end SupportSign

#print axioms SupportSign.evaluate
#print axioms SupportSign.sufficient
#print axioms SupportSign.equiv

