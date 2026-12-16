import Mathlib.Tactic.Linarith
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Data.Rat.Cast.Order

/-!
The finite arithmetic of the common-neighbor argument in INCIDENCES.
This file assumes the multiplier bounds. It uses neither abc nor point counts.
-/

namespace OrbitGrid
open Function

/-- Eliminate the right-hand label from two edges. Capital letters U and V
    stand for the full powers of the multipliers. -/
theorem eliminate (A B G C U V U₀ V₀ : ℕ)
    (h : C * V = G * U + B) (h₀ : C * V₀ = A * U₀ + B) :
    G * (U*V₀) + B * V₀ = A * (U₀*V) + B * V := by
  calc
    _ = (G*U+B)*V₀ := by ring
    _ = (A*U₀+B)*V := by rw [← h, ← h₀]; ring
    _ = _ := by ring

/-- One orientation of the integer separation estimate. -/
theorem cross_le {A B G H M N P Q V W X Y : ℕ}
    (h : G*M + B*V = A*N + B*W) (g : G*P + B*X = A*Q + B*Y)
    (hm : M ≤ H^2) (hp : P ≤ H^2) (hv : V ≤ H) (hy : Y ≤ H)
    (hs : 2*B*H^3 < A) :
    N*P ≤ Q*M := by
  by_contra! hlt
  have h₁ := Nat.mul_le_mul_left A (Nat.succ_le_of_lt hlt)
  have h₂ : B*V*P ≤ B*H^3 := calc
    _ ≤ B*H*H^2 := by gcongr
    _ = _ := by ring
  have h₃ : B*Y*M ≤ B*H^3 := calc
    _ ≤ B*H*H^2 := by gcongr
    _ = _ := by ring
  have h₄ := congrArg (· * P) h
  have h₅ := congrArg (· * M) g
  simp only [Nat.succ_eq_add_one] at h₁
  linarith only [h₁, h₂, h₃, h₄, h₅, hs, Nat.zero_le (B*W*P), Nat.zero_le (B*X*M)]

/-- Equality of slopes for two common neighbors implies an equality
    of the corresponding translated parameters. -/
theorem cross_shift {A B G H M N P Q V W X Y : ℕ}
    (h : G*M + B*V = A*N + B*W) (g : G*P + B*X = A*Q + B*Y)
    (hm : M ≤ H^2) (hp : P ≤ H^2) (hv : V ≤ H) (hw : W ≤ H)
    (hx : X ≤ H) (hy : Y ≤ H) (hb : 0 < B)
    (hs : 2*B*H^3 < A) :
    V*Q + Y*N = W*Q + X*N := by
  have he := le_antisymm (cross_le h g hm hp hv hy hs)
    (cross_le g h hp hm hx hw hs)
  apply Nat.eq_of_mul_eq_mul_left hb
  have h₁ := congrArg (· * Q) h
  have h₂ := congrArg (· * N) g
  have h₃ := congrArg (G * ·) he
  linarith only [h₁, h₂, h₃]

noncomputable def shift (W V U : ℕ) : ℚ :=
  ((W:ℚ) - V) / ((U:ℚ) * W)

theorem shift_eq {W V U Y X Z : ℕ}
    (hw : 0 < W) (hu : 0 < U) (hy : 0 < Y) (hz : 0 < Z)
    (h : V * (Z*Y) + Y * (U*W) = W * (Z*Y) + X * (U*W)) :
    shift W V U = shift Y X Z := by
  have hr : (V:ℚ) * (Z*Y) + Y * (U*W) = W * (Z*Y) + X * (U*W) := by
    exact_mod_cast h
  unfold shift
  apply (div_eq_div_iff (by positivity) (by positivity)).mpr
  linarith only [hr]

theorem shift_inj {W V U Y : ℕ}
    (hw : 0 < W) (hv : 0 < V) (hu : 0 < U) (hy : 0 < Y)
    (h : shift W V U = shift Y V U) :
    W = Y := by
  unfold shift at h
  have he := (div_eq_div_iff (by positivity) (by positivity)).mp h
  have hg : (U:ℚ)*V ≠ 0 := by positivity
  have hr : (W:ℚ) = Y := by
    apply mul_left_cancel₀ hg
    linarith only [he]
  exact_mod_cast hr

theorem scalar_power {u v w k : ℕ} (hu : 0 < u) (hw : 0 < w) :
    ((u:ℚ)⁻¹)^k - shift (w^k) (v^k) (u^k) = ((v:ℚ) / ((u:ℚ)*w))^k := by
  simp only [shift, Nat.cast_pow, div_pow, mul_pow, inv_pow]
  field_simp
  ring

/-- Two parallel edges already coincide under the weaker size condition A > B H. -/
theorem parallel {A B C U V X Y H : ℕ}
    (h : C * V = A * U + B) (g : C * Y = A * X + B)
    (hv : V ≤ H) (hy : Y ≤ H) (hb : 0 < B) (hs : B * H < A) :
    U = X ∧ V = Y := by
  have he := eliminate A B A C U V X Y h g
  have hv' := Nat.mul_le_mul_left B hv
  have hy' := Nat.mul_le_mul_left B hy
  have hc : U*Y = X*V := by
    rcases lt_trichotomy (U*Y) (X*V) with h₁ | h₁ | h₁
    · have h₂ := Nat.mul_le_mul_left A (Nat.succ_le_of_lt h₁)
      simp only [Nat.succ_eq_add_one] at h₂
      linarith only [he, hs, h₂, hy', Nat.zero_le (B*V)]
    · exact h₁
    · have h₂ := Nat.mul_le_mul_left A (Nat.succ_le_of_lt h₁)
      simp only [Nat.succ_eq_add_one] at h₂
      linarith only [he, hs, h₂, hv', Nat.zero_le (B*Y)]
  rw [hc] at he
  have hvy := (Nat.eq_of_mul_eq_mul_left hb (Nat.add_left_cancel he)).symm
  rw [hvy] at h
  exact ⟨Nat.eq_of_mul_eq_mul_left (by omega : 0 < A)
    (Nat.add_right_cancel (h.symm.trans g)), hvy⟩

/-- A complete incidence grid forces rational points on one system of
    translated power equations. It is enough to know distinct multipliers
    on one row and one column. The anchor size is independent of k. -/
theorem grid {I J : Type*} (i₀ : I) (j₀ : J)
    (A : I → ℕ) (C : J → ℕ) (u v : I → J → ℕ)
    (B H k : ℕ) (hk : k ≠ 0) (hb : 0 < B)
    (he : ∀ i j, C j * (v i j)^k = A i * (u i j)^k + B)
    (hu : ∀ i j, 0 < u i j ∧ (u i j)^k ≤ H)
    (hv : ∀ i j, 0 < v i j ∧ (v i j)^k ≤ H)
    (hs : 2*B*H^3 < A i₀)
    (row : Injective (u i₀)) (col : Injective (fun i ↦ v i j₀)) :
    ∃ (d : I → ℚ) (t : J → ℚ), d i₀ = 0 ∧ Injective d ∧ Injective t ∧
      (∀ j, 0 < t j) ∧ ∀ i j, ∃ y : ℚ, 0 < y ∧ (t j)^k - d i = y^k := by
  let U (i : I) (j : J) := (u i j)^k
  let V (i : I) (j : J) := (v i j)^k
  have up (i : I) (j : J) : 0 < U i j := pow_pos (hu i j).1 _
  have vp (i : I) (j : J) : 0 < V i j := pow_pos (hv i j).1 _
  let d (i : I) := shift (V i j₀) (V i₀ j₀) (U i₀ j₀)
  let t (j : J) : ℚ := (u i₀ j : ℚ)⁻¹
  refine ⟨d, t, ?_, ?_, ?_, ?_, ?_⟩
  · simp [d, shift]
  · intro i i' h
    have hz := shift_inj (vp i j₀) (vp i₀ j₀) (up i₀ j₀) (vp i' j₀) h
    exact col ((Nat.pow_left_inj hk).mp hz)
  · intro j j' h
    have hz : (u i₀ j : ℚ) = (u i₀ j' : ℚ) := inv_injective h
    exact row (by exact_mod_cast hz)
  · intro j
    exact inv_pos.mpr (by exact_mod_cast (hu i₀ j).1)
  · intro i j
    have bound (w : J) : U i w * V i₀ w ≤ H^2 := by
      rw [pow_two]
      exact Nat.mul_le_mul (hu i w).2 (hv i₀ w).2
    have hx := cross_shift
      (eliminate _ _ _ _ _ _ _ _ (he i j) (he i₀ j))
      (eliminate _ _ _ _ _ _ _ _ (he i j₀) (he i₀ j₀))
      (bound j) (bound j₀)
      (hv i₀ j).2 (hv i j).2 (hv i₀ j₀).2 (hv i j₀).2 hb hs
    have hd : shift (V i j) (V i₀ j) (U i₀ j) = d i :=
      shift_eq (vp i j) (up i₀ j) (vp i j₀) (up i₀ j₀) hx
    refine ⟨(v i₀ j : ℚ) / ((u i₀ j:ℚ)*v i j), ?_, ?_⟩
    · have h₁ := (hv i₀ j).1
      have h₂ := (hu i₀ j).1
      have h₃ := (hv i j).1
      exact div_pos (by exact_mod_cast h₁) (mul_pos (by exact_mod_cast h₂) (by exact_mod_cast h₃))
    · rw [← hd]
      exact scalar_power (hu i₀ j).1 (hv i j).1

#print axioms parallel
#print axioms grid

end OrbitGrid
