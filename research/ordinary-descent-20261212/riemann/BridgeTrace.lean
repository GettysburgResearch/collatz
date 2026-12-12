import TritTrace
import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Range
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-!
The two finite comparisons in BRIDGE_TRACE.md. Words are in physical
order, as in TritTrace.lean. For words with equal grade d and equal
length, the cylinder determines the offset modulo 3^d. The quantity
V of the bridge note equals offset / 3^d. The ballot comparison uses
additive gains with no rationality assumption.
-/

namespace Collatz.BridgeTrace

open TritTrace

theorem fibre_card {W : Finset Word} {t d r N : ℕ}
    (h : ∀ w ∈ W, w.length = t ∧ degree w = d ∧
       offset w % 3 ^ d = r ∧ offset w < N * 3 ^ d) :
    W.card ≤ N := by
  rw [← Finset.card_range N]
  apply Finset.card_le_card_of_injOn (fun w ↦ offset w / 3 ^ d)
  · intro w hw
    exact Finset.mem_range.mpr ((Nat.div_lt_iff_lt_mul (by positivity)).mpr
      (h w hw).2.2.2)
  · intro u hu v hv he
    obtain ⟨ul,ud,ur,_⟩ := h u hu
    obtain ⟨vl,vd,vr,_⟩ := h v hv
    apply offset_injective (ul.trans vl.symm) (ud.trans vd.symm)
    change offset u / 3 ^ d = offset v / 3 ^ d at he
    have hc := Nat.mod_add_div (offset u) (3 ^ d)
    rw [he, ur, ← vr, Nat.mod_add_div] at hc
    exact hc.symm

theorem grade_length (w : Word) : degree w ≤ w.length := by
  induction w with
  | nil => simp [degree]
  | cons b w ih =>
    simp only [degree, List.length_cons]
    split <;> omega

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

def mass (p : K) (w : Word) :=
  p ^ degree w * (1-p) ^ (w.length - degree w)

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem weigh_shorter {u v : Word} {h : ℕ} (p : K)
    (h₁ : u.length = v.length + h) (h₂ : degree u = degree v) :
    mass p u = mass p v * (1-p)^h := by
  have := grade_length v
  unfold mass
  rw [h₁, h₂, show v.length + h - degree v = (v.length - degree v) + h by omega,
    pow_add, mul_assoc]

/-- Weighted cylinder estimate (4), using the strict cutoff V < B 2^h.
Increase B to include the right endpoint of a closed interval. -/
theorem shorter_family {W : Finset Word} {v : Word} {r h B : ℕ}
    {p : K} (hp : 0 ≤ p) (hu : p ≤ 1)
    (hW : ∀ w ∈ W, w.length = v.length + h ∧ degree w = degree v ∧
       offset w % 3 ^ degree v = r ∧ offset w < B * 2 ^ h * 3 ^ degree v) :
    (∑ w ∈ W, mass p w) ≤ (B : K) * (2 * (1-p)) ^ h * mass p v := by
  have hc : (W.card : K) ≤ ((B * 2 ^ h : ℕ) : K) :=
    Nat.cast_le.mpr (fibre_card hW)
  have hp' : 0 ≤ 1-p := sub_nonneg.mpr hu
  have hm : 0 ≤ mass p v * (1-p)^h := by unfold mass; positivity
  calc
    _ = ∑ _w ∈ W, mass p v * (1-p)^h := by
      exact Finset.sum_congr rfl (fun w hw ↦
        weigh_shorter p (hW w hw).1 (hW w hw).2.1)
    _ = (W.card : K) * (mass p v * (1-p)^h) := by
      rw [Finset.sum_const, nsmul_eq_mul]
    _ ≤ ((B * 2 ^ h : ℕ) : K) * (mass p v * (1-p)^h) :=
      mul_le_mul_of_nonneg_right hc hm
    _ = _ := by
      rw [Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat, mul_pow]
      ring

def gain (a b : K) : Word → K
  | [] => 0
  | bit :: w => (if bit then b-a else -a) + gain a b w

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem gain_append (a b : K) (u v : Word) :
    gain a b (u ++ v) = gain a b u + gain a b v := by
  induction u with
  | nil => simp [gain]
  | cons c u ih => simp [gain, ih, add_assoc]

def Tested (a b D : K) (w : Word) : Prop :=
  ∀ u v : Word, w = u ++ (true :: v) → gain a b (true :: v) ≤ D

theorem tested_gain {a b D : K} {w : Word} (ha : 0 ≤ a) (hD : 0 ≤ D)
    (ht : Tested a b D w) : gain a b w ≤ D := by
  induction w with
  | nil => exact hD
  | cons c w ih =>
    cases c with
    | true => exact ht [] w rfl
    | false =>
      have ht' : Tested a b D w := by
        intro u v h
        exact ht (false :: u) v (by rw [h]; rfl)
      simp only [gain, Bool.false_eq_true, ↓reduceIte]
      linarith [ih ht']

/-- The first violation at gap depth d forces the alternative word
to satisfy a physical ballot constraint, even at positions inside
a gap. Here D is log M and E is J log(1+k). -/
theorem alternative_ballot {a b D E : K} {w : Word}
    (ha : 0 ≤ a) (hD : 0 ≤ D) (hE : 0 ≤ E)
    (ht : Tested a b D w) (hg : D-E < gain a b (true :: w)) :
    gain a b (true :: w) ≤ D + (b-a) ∧
     ∀ u v : Word, true :: w = u ++ v → -E ≤ gain a b u := by
  constructor
  · simp only [gain, ↓reduceIte]
    linarith [tested_gain ha hD ht]
  · intro u v h
    cases u with
    | nil => exact neg_nonpos.mpr hE
    | cons c u =>
      rw [h, gain_append] at hg
      have hw : w = u ++ v := (List.cons.inj h).2
      have ht' : Tested a b D v := by
        intro z r hz
        apply ht (u ++ z) r
        rw [hw, hz, List.append_assoc]
      linarith [tested_gain ha hD ht']

#print axioms fibre_card
#print axioms shorter_family
#print axioms alternative_ballot
end Collatz.BridgeTrace
