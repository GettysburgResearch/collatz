import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.ModEq

/-!
Numerator splitting, trit transfer and binary triangularity in BINARY.md.
Entropy limits and graph selection remain written arguments.
-/

namespace IntegralOrbits.Binary

def grade : List Bool → ℕ
  | [] => 0
  | b :: w => b.toNat + grade w

def num : List Bool → ℕ
  | [] => 0
  | b :: w => b.toNat * 3 ^ grade w + 2 * num w

lemma grade_append (u v : List Bool) :
    grade (u ++ v) = grade u + grade v := by
  induction u with
  | nil => simp [grade]
  | cons b u ih => simp [grade, ih, Nat.add_assoc]

theorem num_append (u v : List Bool) :
    num (u ++ v) = 3 ^ grade v * num u + 2 ^ u.length * num v := by
  induction u with
  | nil => simp [num]
  | cons b u ih =>
    simp only [List.cons_append, num, grade_append, pow_add, ih,
      List.length_cons, pow_succ]
    ring

/-- A fixed prefix trit turns the numerator of V into a common
affine image of the trit of P V. -/
theorem transfer (p v : List Bool) (x A B : ℕ)
    (endpt : 2 ^ v.length * A = 3 ^ grade v * x + num v)
    (trit : x ≡ B [MOD 3 ^ grade p]) :
    3 ^ grade v * B + num v ≡ 2 ^ v.length * A [MOD 3 ^ grade (p ++ v)] := by
  rw [endpt, grade_append, Nat.add_comm (grade p), pow_add]
  exact (trit.symm.mul_left' _).add (Nat.ModEq.refl _)

lemma first_bit (b : Bool) (w : List Bool) :
    num (b :: w) ≡ b.toNat [MOD 2] := by
  have odd : 3 ^ grade w ≡ 1 [MOD 2] := by
    simpa only [one_pow] using (show 3 ≡ 1 [MOD 2] from rfl).pow (grade w)
  have zero : 2 * num w ≡ 0 [MOD 2] := Nat.modEq_zero_iff_dvd.mpr (dvd_mul_right _ _)
  simpa only [num, mul_one, add_zero] using (odd.mul_left b.toNat).add zero

/-- At fixed total grade, i initial physical letters and the
lowest i numerator bits determine one another. -/
theorem low_iff (u v : List Bool) (i : ℕ)
    (hu : i ≤ u.length) (hv : i ≤ v.length) (g : grade u = grade v) :
    num u ≡ num v [MOD 2 ^ i] ↔ u.take i = v.take i := by
  induction i generalizing u v with
  | zero => simp [Nat.ModEq, Nat.mod_one]
  | succ i ih =>
    cases u with
    | nil => simp at hu
    | cons b u =>
      cases v with
      | nil => simp at hv
      | cons d v =>
        have hu' : i ≤ u.length := Nat.le_of_succ_le_succ hu
        have hv' : i ≤ v.length := Nat.le_of_succ_le_succ hv
        rw [List.take_succ_cons, List.take_succ_cons, List.cons.injEq, pow_succ']
        constructor
        · intro h
          have he : b.toNat ≡ d.toNat [MOD 2] :=
            (first_bit b u).symm.trans ((h.of_dvd (dvd_mul_right _ _)).trans (first_bit d v))
          have eq : b = d := by cases b <;> cases d <;> simp [Nat.ModEq] at he ⊢
          subst d
          have gt := Nat.add_left_cancel (show b.toNat + grade u = b.toNat + grade v from g)
          simp only [num, gt] at h
          refine ⟨rfl, (ih u v hu' hv' gt).mp ?_⟩
          exact Nat.ModEq.mul_left_cancel' (by decide : (2 : ℕ) ≠ 0)
            ((Nat.ModEq.refl _).add_left_cancel h)
        · rintro ⟨rfl, t⟩
          have gt := Nat.add_left_cancel (show b.toNat + grade u = b.toNat + grade v from g)
          simp only [num, gt]
          exact (Nat.ModEq.refl _).add (((ih u v hu' hv' gt).mpr t).mul_left' 2)

#print axioms num_append
#print axioms transfer
#print axioms low_iff

end IntegralOrbits.Binary
