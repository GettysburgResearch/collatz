import Mathlib.RingTheory.Coprime.Lemmas
import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Ring.Finset

/-!
Sampling with changing rational centers, in BLOCKS.md.  Q is
the cumulative count on the original time axis, restricted
to a single window. The clock and center can change within it.
-/
namespace OrdinaryBlocks
open Finset

theorem change (D X X' C C' Cnext b : ℤ)
    (p : ℕ) (step : 2 * X' = 3^p * X + b)
    (center : 2 * Cnext = 3^p * C + D*b) :
    2 * (D*X' - C') = 3^p * (D*X - C) + 2 * (Cnext - C') := by
  calc
    _ = D*(2*X') - 2*C' := by ring
    _ = _ := by rw [step, mul_sub (2:ℤ) Cnext, center]; ring

def error (U h L : ℕ) (Q : ℕ → ℕ) (e : ℕ → ℤ) : ℤ :=
  ∑ i ∈ range L, (2:ℤ)^(i+1) * 3^(U - Q (i+1) - h) * e i

theorem expand {U h L : ℕ} {Q : ℕ → ℕ} {W e : ℕ → ℤ}
    (mono : ∀ i < L, Q i ≤ Q (i+1))
    (top : Q L ≤ U)
    (step : ∀ i < L, 2 * W (i+1) = 3^(Q (i+1) - Q i) * W i + 2*e i)
    (early : ∀ i < L, e i ≠ 0 → Q (i+1) + h ≤ U) :
    2^L * (3^(U - Q L) * W L) =
      3^(U - Q 0) * W 0 + 3^h * error U h L Q e := by
  induction L with
  | zero => simp [error]
  | succ L ih =>
    have m := mono L (Nat.lt_succ_self L)
    have prev := ih (fun i hi => mono i (by omega)) (by omega)
      (fun i hi => step i (by omega)) (fun i hi => early i (by omega))
    have p : (3:ℤ)^(U - Q (L+1)) * 3^(Q (L+1) - Q L) = 3^(U - Q L) := by
      rw [← pow_add]; congr 1; omega
    have q : (3:ℤ)^(U - Q (L+1))*e L =
        3^h * 3^(U - Q (L+1) - h) * e L := by
      by_cases h₀ : e L = 0
      · simp [h₀]
      have b := early L (Nat.lt_succ_self L) h₀
      rw [pow_mul_pow_sub (3:ℤ) (by omega : h ≤ U - Q (L+1))]
    calc
      _ = 2^L * 3^(U - Q (L+1)) * (2 * W (L+1)) := by rw [pow_succ]; ring
      _ = 2^L * (3^(U - Q L) * W L) + 2^(L+1) * (3^(U - Q (L+1)) * e L) := by
        rw [step L (Nat.lt_succ_self L), ← p, pow_succ]; ring
      _ = _ := by rw [prev,q]; simp only [error, sum_range_succ]; ring

def value (t : ℕ) (w : ℤ) := (3:ℤ)^t * w

theorem block {U h L a t : ℕ} {Q : ℕ → ℕ} {W e : ℕ → ℤ}
    (mono : ∀ i < L, Q i ≤ Q (i+1))
    (top : Q L ≤ U) (first : U - Q 0 = a + t) (ha : h ≤ a)
    (step : ∀ i < L, 2 * W (i+1) = 3^(Q (i+1) - Q i) * W i + 2*e i)
    (early : ∀ i < L, e i ≠ 0 → Q (i+1) + h ≤ U) :
    3^h ∣ value (U - Q L) (W L) ∧
    (3^h ∣ value t (W 0) →
      2^L * (value (U - Q L) (W L) / 3^h) =
        3^a * (value t (W 0) / 3^h) + error U h L Q e) := by
  have m := expand mono top step early
  rw [first, pow_add, mul_assoc ((3:ℤ)^a)] at m
  have cop : IsCoprime (3:ℤ) 2 := ⟨1,-1,by decide⟩
  have last : 3^h ∣ value (U - Q L) (W L) := by
    apply (cop.pow (m:=h) (n:=L)).dvd_of_dvd_mul_left
    unfold value
    rw [m]
    exact dvd_add (dvd_mul_of_dvd_left (pow_dvd_pow _ ha) _) (dvd_mul_right _ _)
  refine ⟨last, fun init => ?_⟩
  apply mul_left_cancel₀ (show (3:ℤ)^h ≠ 0 from pow_ne_zero _ (by decide))
  rw [mul_add, mul_left_comm (3^h) (2^L), Int.mul_ediv_cancel' last,
      mul_left_comm (3^h) (3^a), Int.mul_ediv_cancel' init]
  exact m

end OrdinaryBlocks
