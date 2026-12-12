import Samples

/-!
Moving rational phases, after clearing their common denominator.
The parity count q may vary from block to block.
See EDITS.md for the construction of the grid and the estimates.
Samples.lean is the pinned source of Horizon.Samples.obstruction.
-/

namespace VariableClock

private theorem cop23 (g q : ℕ) : IsCoprime ((2 : ℤ)^g) (3^q) := by
  have h : IsCoprime (2 : ℤ) 3 := ⟨-1, 1, by decide⟩
  exact h.pow_left.pow_right

/-- The initial, switch-free part of a block supplies exact divisibility. -/
theorem clean {z : ℕ → ℤ} {e : ℕ → ℕ} {g : ℕ}
    (h : ∀ i < g, 2 * z (i+1) = 3^(e i) * z i) :
    ∃ q : ℕ, 2^g * z g = 3^q * z 0 ∧ (2 : ℤ)^g ∣ z 0 := by
  induction g with
  | zero => exact ⟨0, by simp, by simp⟩
  | succ g ih =>
    obtain ⟨q,hq,_⟩ := ih (fun i hi => h i (by omega))
    have he : 2^(g+1) * z (g+1) = 3^(e g + q) * z 0 := by
      rw [pow_succ, mul_assoc, h g (by omega), mul_left_comm, hq, pow_add, mul_assoc]
    exact ⟨e g + q, he, (cop23 _ _).dvd_of_dvd_mul_left (he ▸ dvd_mul_right _ _)⟩

/-- A bound for the integer error confined to the last w dates. -/
theorem jumps {z : ℕ → ℤ} {e : ℕ → ℕ} {w J : ℕ}
    (h : ∀ i < w, |2 * z (i+1) - 3^(e i) * z i| ≤ (J : ℤ))
    (he : ∀ i < w, e i ≤ 1) :
    ∃ q : ℕ, q ≤ w ∧ |2^w * z w - 3^q * z 0| ≤ (6 : ℤ)^w * J := by
  induction w with
  | zero => exact ⟨0, le_rfl, by simp⟩
  | succ w ih =>
    obtain ⟨q,hq,prev⟩ := ih (fun i hi => h i (by omega)) (fun i hi => he i (by omega))
    refine ⟨e w + q, by have := he w (by omega); omega, ?_⟩
    rw [show 2^(w+1) * z (w+1) - 3^(e w+q) * z 0 =
        2^w * (2*z (w+1) - 3^(e w)*z w) +
        3^(e w) * (2^w*z w - 3^q*z 0) by rw [pow_succ, pow_add]; ring]
    apply le_trans (abs_add_le _ _)
    rw [abs_mul, abs_mul (3^_), abs_of_nonneg (show (0:ℤ) ≤ 2^w by positivity),
      abs_of_nonneg (show (0:ℤ) ≤ 3^(e w) by positivity)]
    have h2 : (2:ℤ)^w ≤ 6^w := by exact_mod_cast Nat.pow_le_pow_left (show 2 ≤ 6 by decide) w
    have h3 : (3:ℤ)^(e w) ≤ 3 := by
      have := he w (by omega)
      rcases (show e w = 0 ∨ e w = 1 by omega) with a | a <;> simp [a]
    apply le_trans (add_le_add (mul_le_mul h2 (h w (by omega)) (abs_nonneg _) (by positivity))
                     (mul_le_mul h3 prev (abs_nonneg _) (by decide)))
    rw [pow_succ]
    have hpos : 0 ≤ (6:ℤ)^w * J := by positivity
    linarith

def sample (g : ℕ) (z : ℤ) (a : ℕ) : ℤ := 3^a * (z / (2^g))

/-- The varying count q is absorbed in an exponent at each endpoint. -/
theorem normalize {u v E : ℤ} {g L b q a a' : ℕ}
    (cu : (2:ℤ)^g ∣ u) (cv : (2:ℤ)^g ∣ v)
    (block : 2^L * v = 3^q * u + 2^g * E)
    (bal : q + a' = b + a) :
    2^L * sample g v a' - 3^b * sample g u a = 3^a' * E := by
  obtain ⟨u',rfl⟩ := cu
  obtain ⟨v',rfl⟩ := cv
  have z : (2:ℤ)^g ≠ 0 := by positivity
  have h : 2^L * v' = 3^q * u' + E := by
    apply mul_left_cancel₀ z
    rw [mul_left_comm, mul_add, mul_left_comm ((2:ℤ)^g) ((3:ℤ)^q), block]
  unfold sample
  rw [Int.mul_ediv_cancel_left _ z, Int.mul_ediv_cancel_left _ z, mul_left_comm, h,
      mul_add, ← mul_assoc, ← pow_add, Nat.add_comm a' q, bal, pow_add]
  ring

/-- Finite obstruction for a variable sequence of phase changes. -/
theorem obstruction {g L b d R M m Y : ℕ} {z E : ℕ → ℤ} {a q : ℕ → ℕ}
    (divs : ∀ j < m+d, (2:ℤ)^g ∣ z j)
    (block : ∀ j, j+1 < m+d → 2^L * z (j+1) = 3^(q j)*z j + 2^g * E j)
    (bal : ∀ j, j+1 < m+d → q j + a (j+1) = b + a j)
    (err : ∀ j, j+1 < m+d → |3^(a (j+1)) * E j| ≤ (M:ℤ))
    (ba : 2^L ≤ 3^b)
    (small : d * R * M < 2^L) (rb : R ≤ 2^L)
    (size : 2*d*R*Y+1 < R^d)
    (bound : ∀ i < d, |sample g (z i) (a i)| ≤ (Y:ℤ)) :
    |sample g (z m) (a m)| ≤ ((d^2 * R * M * (3^b)^d : ℕ) : ℤ) := by
  apply Horizon.Samples.obstruction (y := fun i => sample g (z i) (a i))
      _ ba _ small rb size bound
  · push_cast
    exact cop23 _ _
  · intro j hj
    push_cast
    rw [normalize (divs j (by omega)) (divs _ hj) (block _ hj) (bal _ hj)]
    exact err _ hj

#print axioms clean
#print axioms jumps
#print axioms normalize
#print axioms obstruction

end VariableClock
