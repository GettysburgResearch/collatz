import TritTrace
import Mathlib.Data.Int.ModEq
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
Arithmetic for the competitor transfer in PROPORTIONAL_BUDGET.md §3,
the variable branching estimate in §5, and the clock seed in REVERSE.md §3.
Words use the physical order of TritTrace.lean.
-/
namespace Collatz.ProportionalBudget

open TritTrace

/-- The integer translation on matching the endpoint at a common grade.
The second identity is the numerator form of (7). -/
theorem translated_competitor {w v : Word} {X Z y Δ : ℕ}
    (hw : Carries w X y) (hv : Carries v Z y)
    (hd : degree w = degree v) (hl : w.length = Δ + v.length) :
    ∃ B : ℤ, (X : ℤ) = 2^Δ * Z + B ∧
      (3:ℤ)^degree w * B = 2^Δ * offset v - offset w := by
  unfold Carries at *
  rw [← hd] at hv
  rw [hl, Nat.pow_add, Nat.mul_assoc, hv] at hw
  have he := congrArg (fun n : ℕ ↦ (n : ℤ)) hw
  simp only [Int.natCast_add, Int.natCast_mul, Int.natCast_pow,
    Int.cast_ofNat_Int] at he
  refine ⟨(X:ℤ) - 2^Δ * Z, by ring, ?_⟩
  linarith

/-- At a fixed prior word, translation and length difference,
the possible competing sources lie in one class modulo 3^f. -/
theorem competitor_progression {c : Word} {x x' X X' Z Z' Δ : ℕ} {B : ℤ}
    (hc : Carries c x X) (hc' : Carries c x' X')
    (ht : (X:ℤ) = 2^Δ * Z + B) (ht' : (X':ℤ) = 2^Δ * Z' + B) :
    Z ≡ Z' [MOD 3 ^ degree c] := by
  unfold Carries at *
  have h := congrArg (fun n : ℕ ↦ (n : ℤ)) hc
  have h' := congrArg (fun n : ℕ ↦ (n : ℤ)) hc'
  simp only [Int.natCast_add, Int.natCast_mul, Int.natCast_pow,
    Int.cast_ofNat_Int] at h h'
  rw [ht] at h
  rw [ht'] at h'
  apply Nat.ModEq.cancel_left_of_coprime
      ((Nat.Coprime.pow (degree c) (c.length + Δ) (show Nat.Coprime 3 2 by decide)).gcd_eq_one)
  rw [Nat.modEq_iff_dvd]
  refine ⟨(x':ℤ) - x, ?_⟩
  push_cast
  rw [pow_add]
  linarith

theorem competitor_injection {c : Word} {x x' X X' Z Δ : ℕ} {B : ℤ}
    (hc : Carries c x X) (hc' : Carries c x' X')
    (ht : (X:ℤ) = 2^Δ * Z + B) (ht' : (X':ℤ) = 2^Δ * Z + B) :
    x = x' := by
  have h : X = X' := by omega
  unfold Carries at *
  rw [h, hc'] at hc
  exact Nat.mul_left_cancel (by positivity) (Nat.add_right_cancel hc.symm)

/-- In the decoding tree a node's number of children may depend
on the entire path so far. -/
inductive Decoder where
  | leaf
  | split (n : ℕ) (next : Fin n → Decoder)

/-- Count leaves for which the product of branching numbers
along the path does not exceed the positive integer budget m.
At m=0 no leaf qualifies. -/
def Decoder.count : Decoder → ℕ → ℕ
  | .leaf, m => if 1 ≤ m then 1 else 0
  | .split n next, m => ∑ i, (next i).count (m / n)

theorem Decoder.count_le (d : Decoder) (m : ℕ) : d.count m ≤ m := by
  induction d generalizing m with
  | leaf => simp only [count]; split <;> omega
  | split n next ih =>
    rw [count]
    calc
      _ ≤ ∑ _i : Fin n, m / n := Finset.sum_le_sum fun i _ ↦ ih i _
      _ = n * (m / n) := by simp
      _ ≤ _ := Nat.mul_div_le _ _

/-- The centered representative at excess precision h differs from
the old extrapolated representative P by 2^v times the clock seed,
multiplied by 3^k, modulo 2^(v+h). Here k counts ones removed since
crossing and a is the remaining ternary exponent. -/
theorem binary_clock_seed {q b P u r z : ℤ} {v h a k : ℕ}
    (hq : Nat.Coprime 2 q.natAbs)
    (hP : q * (3^a * P) - b = 2^v * u)
    (hr : q * (3^a * r) ≡ b [ZMOD 2^(v+h)])
    (hz : q * (3^(a+k) * z) ≡ -u [ZMOD 2^h]) :
    r ≡ P + 2^v * (3^k * z) [ZMOD 2^(v+h)] := by
  have hc : Nat.Coprime ((2:ℤ)^(v+h)).natAbs (q * 3^a).natAbs := by
    rw [Int.natAbs_mul, Int.natAbs_pow, Int.natAbs_pow]
    exact Nat.Coprime.mul_right (hq.pow_left _)
        (Nat.Coprime.pow _ _ (show Nat.Coprime 2 3 by decide))
  apply Int.modEq_iff_dvd.mpr
  apply Int.natAbs_dvd_natAbs.mp
  apply hc.dvd_of_dvd_mul_left
  rw [← Int.natAbs_mul, Int.natAbs_dvd_natAbs]
  obtain ⟨e, he⟩ := Int.modEq_iff_dvd.mp hr
  obtain ⟨f, hf⟩ := Int.modEq_iff_dvd.mp hz
  refine ⟨e - f, ?_⟩
  rw [pow_add] at he hf ⊢
  have hh := congrArg (fun x : ℤ ↦ 2^v * x) hf
  linarith

#print axioms translated_competitor
#print axioms competitor_progression
#print axioms competitor_injection
#print axioms Decoder.count_le
#print axioms binary_clock_seed

end Collatz.ProportionalBudget

