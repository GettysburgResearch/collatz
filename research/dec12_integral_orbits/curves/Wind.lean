import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Finset.Card
import Mathlib.Tactic.Ring

/-!
Local crossing and global winding counts for integer thresholds.
All cardinalities and winding numbers are embedded in ℤ.
-/

namespace IntegralOrbits.Wind

open Finset

def f (k : ℤ) := 3 * k / 2
def fold (m k : ℤ) := if 2*m < f k then (f k + 1)/2 else f k
def wind (m k : ℤ) : ℤ := if 2*m < f k then 1 else 0
def below (d k : ℤ) : ℤ := if d < k then 1 else 0
def err (d c k : ℤ) : ℤ := if 2 ≤ c ∧ k = d + 1 then 1 else 0

theorem compare (d c k v : ℤ) (hl : -1 ≤ c) (hu : c ≤ 3)
    (he : 2*v = 3*d+c) :
    below d k = below v (f k) + err d c k := by
  unfold below err f
  split_ifs <;> omega

/-- The successor gap u is high on the unfolded branch (b = 0)
and low on the branch winding once (b = 1). -/
theorem local_count (m d c k u b : ℤ) (hl : -1 ≤ c) (hu : c ≤ 3)
    (hk : m < k) (hb : k ≤ 2*m)
    (step : (b = 0 ∧ 2*u = 3*d+c ∧ 3*m ≤ 2*u ∧ u ≤ 2*m) ∨
            (b = 1 ∧ 4*u = 3*d+c ∧ 4*u ≤ 6*m+3 ∧ m ≤ u)) :
    below d k = below u (fold m k) + wind m k - b + err d c k := by
  rcases step with ⟨rfl,he,h1,h2⟩ | ⟨rfl,he,h1,h2⟩
  · rw [compare d c k u hl hu he]
    unfold below fold wind f
    split_ifs <;> omega
  · rw [compare d c k (2*u) hl hu (by omega)]
    unfold below fold wind f
    split_ifs <;> omega

theorem unique_charge (X : Finset ℤ) (d c : ℤ) :
    (∑ k ∈ X, err d c k) =
      if 2 ≤ c ∧ d+1 ∈ X then (1 : ℤ) else 0 := by
  by_cases h : 2 ≤ c
  · simp [err, h]
  · simp [err, h]

variable {ι : Type*}

/-- No external period or asymptotic bounds enter the count.
s and t may be any permutations of the indicated finite sets. -/
theorem winding (I : Finset ι) (X : Finset ℤ) (m : ℤ)
    (d c b : ι → ℤ) (s : ι → ι)
    (si : Set.BijOn s ↑I ↑I)
    (tx : Set.BijOn (fold m) ↑X ↑X)
    (hk : ∀ k ∈ X, m < k ∧ k ≤ 2*m)
    (hc : ∀ i ∈ I, -1 ≤ c i ∧ c i ≤ 3)
    (step : ∀ i ∈ I,
      (b i = 0 ∧ 2*d (s i) = 3*d i + c i ∧ 3*m ≤ 2*d (s i) ∧ d (s i) ≤ 2*m) ∨
      (b i = 1 ∧ 4*d (s i) = 3*d i + c i ∧ 4*d (s i) ≤ 6*m+3 ∧ m ≤ d (s i))) :
    (X.card : ℤ) * (∑ i ∈ I, b i) - (I.card : ℤ) * (∑ k ∈ X, wind m k) =
    ∑ i ∈ I, if 2 ≤ c i ∧ d i + 1 ∈ X then (1 : ℤ) else 0 := by
  let R := fun i => ∑ k ∈ X, below (d i) k
  have row (i) (hi : i ∈ I) :
      R i = R (s i) + (∑ k ∈ X, wind m k) - (X.card : ℤ)*b i +
        (if 2 ≤ c i ∧ d i + 1 ∈ X then (1 : ℤ) else 0) := by
    have h := sum_congr (rfl : X = X) (fun k h =>
      local_count m (d i) (c i) k (d (s i)) (b i)
        (hc i hi).1 (hc i hi).2 (hk k h).1 (hk k h).2 (step i hi))
    rw [sum_add_distrib, sum_sub_distrib, sum_add_distrib, unique_charge,
        sum_const, nsmul_eq_mul] at h
    have re : (∑ k ∈ X, below (d (s i)) (fold m k)) = R (s i) :=
      sum_nbij (fold m) (fun _ h => tx.mapsTo h) tx.injOn tx.surjOn (fun _ _ => rfl)
    rw [re] at h
    exact h
  have e := sum_congr (rfl : I = I) row
  rw [sum_add_distrib, sum_sub_distrib, sum_add_distrib, sum_const,
      nsmul_eq_mul, ← mul_sum] at e
  have re : (∑ i ∈ I, R (s i)) = ∑ i ∈ I, R i :=
    sum_nbij s (fun _ h => si.mapsTo h) si.injOn si.surjOn (fun _ _ => rfl)
  rw [re] at e
  have close (x y z w : ℤ) (t : x = x + z - y + w) : y - z = w := by omega
  exact close (I.sum R) _ _ _ e

#print axioms compare
#print axioms local_count
#print axioms winding

end IntegralOrbits.Wind
