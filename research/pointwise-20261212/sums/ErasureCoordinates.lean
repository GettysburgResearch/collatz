import Mathlib.Data.Int.GCD
import Mathlib.Data.List.Basic
import Mathlib.Tactic.Ring

/-!
# Coordinates for the erasure estimate

A block stores its length, number of odd departures, aggregate numerator
and the proposed coefficient in a second integer relation. The aggregate
numerators may be signed. The analytic Subspace Theorem is separate.
-/
namespace ErasureCoordinates

structure Block where
  len : ℕ
  odd : ℕ
  z : ℤ
  coeff : ℤ

def odds : List Block → ℕ
  | [] => 0
  | b :: ds => b.odd + odds ds

/-- The weighted internal terms and the weighted terminal term, with
the minus sign of the terminal term already included in the last argument. -/
def terms (f : Block → ℤ) (last : ℤ) : List Block → ℤ
  | [] => last
  | b :: ds => 3 ^ odds ds * (f b * b.z) + 2 ^ b.len * terms f last ds

/-- Aggregate block equations with initial and terminal values d and e. -/
inductive Path : List Block → ℤ → ℤ → Prop
  | nil (d : ℤ) : Path [] d d
  | cons {b : Block} {ds : List Block} {d d' e : ℤ}
      (step : 2 ^ b.len * d' = 3 ^ b.odd * d + b.z)
      (rest : Path ds d' e) : Path (b :: ds) d e

theorem concatenate {bs : List Block} {d e : ℤ} (path : Path bs d e) (a : ℤ) :
    3 ^ odds bs * (a * d) + terms (fun _ => a) (-(a * e)) bs = 0 := by
  induction path with
  | nil d => simp [terms, odds]
  | @cons b ds d d' e step _ ih =>
      rw [odds, terms, pow_add]
      calc
        _ = 3 ^ odds ds * a * (3 ^ b.odd * d + b.z)
            + 2 ^ b.len * terms (fun _ => a) (-(a * e)) ds := by ring
        _ = 2 ^ b.len * (3 ^ odds ds * (a * d')
            + terms (fun _ => a) (-(a * e)) ds) := by rw [← step]; ring
        _ = 0 := by rw [ih]; simp

lemma terms_sub (bs : List Block) (f g : Block → ℤ) (x y : ℤ) :
    terms (fun b => f b - g b) (x-y) bs = terms f x bs - terms g y bs := by
  induction bs with
  | nil => rfl
  | cons b ds ih => rw [terms,terms,terms,ih]; ring

lemma eliminate {l q : ℕ} {z x : ℤ} (small : z.natAbs < 2^l)
    (rel : 3 ^ q * z + 2 ^ l * x = 0) : z = 0 ∧ x = 0 := by
  have dv : (2 : ℤ)^l ∣ 3 ^ q * z := by
    refine ⟨-x, ?_⟩
    rw [mul_neg]
    omega
  have ndv := Int.natAbs_dvd_natAbs.mpr dv
  rw [Int.natAbs_mul, Int.natAbs_pow, Int.natAbs_pow] at ndv
  have div : 2 ^ l ∣ z.natAbs :=
    ((by decide : Nat.Coprime 2 3).pow l q).dvd_of_dvd_mul_left ndv
  have hz : z = 0 := by
    by_contra hn
    have p : 0 < z.natAbs := Nat.pos_of_ne_zero (Int.natAbs_ne_zero.mpr hn)
    exact (Nat.not_le.mpr small) (Nat.le_of_dvd p div)
  rw [hz, mul_zero, zero_add] at rel
  exact ⟨hz, (Int.mul_eq_zero.mp rel).resolve_left (by simp)⟩

lemma narrow_zero {bs : List Block} {f : Block → ℤ} {x : ℤ}
    (small : ∀ b ∈ bs, (f b * b.z).natAbs < 2 ^ b.len)
    (rel : terms f x bs = 0) : x = 0 ∧ ∀ b ∈ bs, f b * b.z = 0 := by
  induction bs with
  | nil => exact ⟨rel, by simp⟩
  | cons b ds ih =>
      rw [List.forall_mem_cons] at small ⊢
      rw [terms] at rel
      have res := eliminate small.1 rel
      have tl := ih small.2 res.2
      exact ⟨tl.1, res.1, tl.2⟩

/-- After clearing denominators, every coefficient on a nonzero term
agrees with the coefficient a of the initial term. -/
theorem unique_relation {bs : List Block} {d e a c : ℤ} (path : Path bs d e)
    (ne : e ≠ 0)
    (small : ∀ b ∈ bs, ((b.coeff-a) * b.z).natAbs < 2 ^ b.len)
    (rel : 3 ^ odds bs * (a*d) + terms Block.coeff (-(c*e)) bs = 0) :
    c = a ∧ ∀ b ∈ bs, b.z ≠ 0 → b.coeff = a := by
  have h :
      terms (fun b => Block.coeff b - (fun _ : Block => a) b)
        (-(c*e) - -(a*e)) bs = 0 := by
    rw [terms_sub]
    have hw := concatenate path a
    omega
  have ans := narrow_zero small h
  have ec : (c-a)*e = 0 := by
    have := ans.1
    rw [sub_mul]
    omega
  constructor
  · exact sub_eq_zero.mp ((Int.mul_eq_zero.mp ec).resolve_right ne)
  · intro b hb hn
    exact sub_eq_zero.mp ((Int.mul_eq_zero.mp (ans.2 b hb)).resolve_right hn)

end ErasureCoordinates

#print axioms ErasureCoordinates.concatenate
#print axioms ErasureCoordinates.unique_relation
