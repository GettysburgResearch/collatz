import Count
import Mathlib.Data.Nat.Find

/-!
Pass from the simultaneous small-multiplier inequalities of INCIDENCES
to the local bounds required by Count. No uniform height range is assumed.
-/

namespace OrbitGrid
open Finset

def cap (A : ℕ) := Nat.findGreatest (fun n ↦ n^5 ≤ 2*A) (2*A)

theorem cap_bound {A B : ℕ} (hb : 0 < B) (ha : 16*B^3 < A) :
    2*B*(cap A)^3 < A := by
  have h₁ : (cap A)^5 ≤ 2*A :=
    Nat.findGreatest_spec (P := fun n ↦ n^5 ≤ 2*A) (Nat.zero_le _) (by simp)
  have h₂ : (2*B*(cap A)^3)^5 ≤ (2*B)^5 * (2*A)^3 := by
    rw [mul_pow, ← pow_mul, show 3*5=5*3 by decide, pow_mul]
    exact Nat.mul_le_mul_left _ (Nat.pow_le_pow_left h₁ _)
  have h₃ : 256*B^5 < A^2 := calc
    _ ≤ 256*B^6 := Nat.mul_le_mul_left _ (Nat.pow_le_pow_right hb (by decide))
    _ = (16*B^3)^2 := by ring
    _ < _ := Nat.pow_lt_pow_left ha (by decide)
  have h₄ : (2*B)^5 * (2*A)^3 < A^5 := calc
    _ = 256*B^5*A^3 := by ring
    _ < A^2*A^3 := Nat.mul_lt_mul_of_pos_right h₃ (pow_pos (by omega) _)
    _ = _ := by ring
  exact lt_of_not_ge fun h ↦ not_le_of_gt (h₂.trans_lt h₄) (Nat.pow_le_pow_left h _)

/-- If R ≤ L W and W is a positive small multiplier, then R ≤ L². -/
theorem control {R L W : ℕ} (hw : 0 < W) (hs : W^20 ≤ R) (h : R ≤ L * W) :
    R ≤ L^2 := by
  have h₁ := (Nat.pow_le_pow_right hw (show 2 ≤ 20 by decide)).trans (hs.trans h)
  rw [pow_two] at h₁
  have h₂ := Nat.le_of_mul_le_mul_right h₁ hw
  rw [pow_two]
  exact h.trans (Nat.mul_le_mul_left _ h₂)

theorem local_cap {A B C U V R : ℕ} (hb : B ≤ A)
    (he : C*V = A*U+B) (hu : 0 < U) (hu' : U^20 ≤ C*V)
    (hw : 0 < R) (hw' : R^20 ≤ C*R) :
    C*R ≤ (2*A)^4 := by
  have h₁ : C*V ≤ 2*A*U := by
    rw [he]
    have h₀ := Nat.le_mul_of_pos_right A hu
    linarith
  have h₂ := control hu hu' h₁
  have hv : 0 < V := by
    by_contra! h
    rw [show V = 0 by omega, mul_zero] at hu'
    exact (pow_pos hu 20).not_ge hu'
  have h₃ := (Nat.le_mul_of_pos_right C hv).trans h₂
  rw [show 4=2*2 by decide, pow_mul]
  exact control hw hw' (Nat.mul_le_mul_right _ h₃)

theorem le_cap {A R U : ℕ} (hu : 0 < U) (hs : U^20 ≤ R) (hr : R ≤ (2*A)^4) :
    U ≤ cap A := by
  have h₁ := hs.trans hr
  rw [show 20=5*4 by decide, pow_mul] at h₁
  have h₂ := (Nat.pow_le_pow_iff_left (by decide : 4 ≠ 0)).mp h₁
  have h₃ : U ≤ U^5 := by simpa using Nat.pow_le_pow_right hu (show 1 ≤ 5 by decide)
  exact Nat.le_findGreatest (P := fun n ↦ n^5 ≤ 2*A) (h₃.trans h₂) h₂

/-- Local bounds follow automatically from the ordinary one-twentieth
    power cutoffs at the individual pairs. -/
theorem small_pairs {γ : Type} (P : Finset γ) (A C u v : γ → ℕ)
    (s k M Q B : ℕ) (hs : 0 < s) (hk : k ≠ 0) (hb : 0 < B)
    (hx : #(P.image A) ≤ Q) (hy : #(P.image C) ≤ Q)
    (hsz : ∀ t ∈ P, 16*B^3 < A t)
    (he : ∀ t ∈ P, C t * (v t)^k = A t * (u t)^k + B)
    (hu : ∀ t ∈ P, 0 < u t ∧ ((u t)^k)^20 ≤ A t * (u t)^k)
    (hv : ∀ t ∈ P, 0 < v t ∧ ((v t)^k)^20 ≤ C t * (v t)^k)
    (distinct : Set.InjOn (fun t ↦ A t * (u t)^k) P)
    (points : PointBound s k M) :
    (#P)^s ≤ (2*s)^s * (1+M) * Q^(2*s-1) := by
  have hsz' (t : γ) (ht : t ∈ P) : B ≤ A t := by
    have h₁ : B ≤ B^3 := by simpa using Nat.pow_le_pow_right hb (show 1 ≤ 3 by decide)
    have h₂ := hsz t ht
    omega
  have hu' (t : γ) (ht : t ∈ P) : ((u t)^k)^20 ≤ C t * (v t)^k := by
    rw [he t ht]
    exact (hu t ht).2.trans (Nat.le_add_right _ _)
  have local_bound (t : γ) (ht : t ∈ P) (w : γ) (hw : w ∈ P) (h : C t = C w) :
      C t * (v t)^k ≤ (2*A w)^4 := by
    rw [h]
    exact local_cap (hsz' w hw) (he w hw) (pow_pos (hu w hw).1 _) (hu' w hw)
      (pow_pos (hv t ht).1 _) (by rw [← h]; exact (hv t ht).2)
  apply pairs P A C u v s k M Q B cap hs hk hb hx hy
    (fun t ht ↦ cap_bound hb (hsz t ht)) he _ _ distinct points
  · intro t ht w hw h
    exact ⟨(hu t ht).1, le_cap (pow_pos (hu t ht).1 _) (hu' t ht) (local_bound t ht w hw h)⟩
  · intro t ht w hw h
    exact ⟨(hv t ht).1, le_cap (pow_pos (hv t ht).1 _) (hv t ht).2 (local_bound t ht w hw h)⟩

#print axioms small_pairs

end OrbitGrid
