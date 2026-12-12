import OrbitProducts

/-!
A weighted collision bound for repeated prime-power levels, and the
two-ratio rigidity used after sampling. No sampling theorem is assumed
in this file. The hypotheses of `sieve` are the finite incidence budgets.
-/

namespace OrbitProducts
open Finset

/-- The same prime power at two slots of one word divides its carry. -/
theorem divides_carry {P A B x y C : ℕ} (h : B * y = A * x + C)
    (hx : P ∣ x) (hy : P ∣ y) : P ∣ C :=
  (Nat.dvd_add_iff_right (dvd_mul_of_dvd_right hx A)).mpr
    (h ▸ dvd_mul_of_dvd_right hy B : P ∣ A * x + C)

/-- If the same slot vanishes in two windows, their initial states agree
modulo that prime power. -/
theorem same_residue {P A B x y u v C : ℕ} (cop : Nat.Coprime P A)
    (hx : B * u = A * x + C) (hy : B * v = A * y + C)
    (hu : P ∣ u) (hv : P ∣ v) : x ≡ y [MOD P] := by
  have h : B * u ≡ B * v [MOD P] :=
    (Nat.modEq_zero_iff_dvd.mpr (dvd_mul_of_dvd_right hu B)).trans
      (Nat.modEq_zero_iff_dvd.mpr (dvd_mul_of_dvd_right hv B)).symm
  rw [hx, hy] at h
  exact Nat.ModEq.cancel_left_of_coprime cop (Nat.ModEq.add_right_cancel (Nat.ModEq.refl _) h)

/-- For each class b, k is its number of slots, w is its prime weight
and h indicates which windows realize the class. Here M is the number
of windows and T can be taken to be 8D³. -/
theorem sieve {ι α : Type*} [DecidableEq ι]
    (I : Finset ι) (B : Finset α) (w k : α → ℝ) (h : α → ι → ℝ)
    {T H : ℝ} (hH : 0 ≤ H) (hw : ∀ b ∈ B, 0 ≤ w b)
    (hk : ∑ b ∈ B, k b ^ 2 * w b ≤ T)
    (hd : ∀ i ∈ I, ∑ b ∈ B, h b i * h b i * w b ≤ T)
    (hp : ∀ i ∈ I, ∀ j ∈ I, i ≠ j → ∑ b ∈ B, h b i * h b j * w b ≤ H) :
    (∑ b ∈ B, k b * (∑ i ∈ I, h b i) * w b) ^ 2 ≤
      T * (I.card * (T + I.card * H)) := by
  have hT : 0 ≤ T := le_trans (sum_nonneg fun b hb =>
    mul_nonneg (sq_nonneg _) (hw b hb)) hk
  have hsum : (∑ b ∈ B, (∑ i ∈ I, h b i)^2 * w b) ≤
      I.card * (T + I.card * H) := by
    calc
      _ = ∑ i ∈ I, ∑ j ∈ I, ∑ b ∈ B, h b i * h b j * w b := by
        symm
        rw [sum_comm]
        simp_rw [show ∀ j, (∑ i ∈ I, ∑ b ∈ B, h b i * h b j * w b) =
          ∑ b ∈ B, ∑ i ∈ I, h b i * h b j * w b from fun j => sum_comm]
        rw [sum_comm]
        apply sum_congr rfl
        intro b _
        simp only [← sum_mul, ← mul_sum, sq]
      _ ≤ ∑ i ∈ I, ∑ j ∈ I, ((if i = j then T else 0) + H) := by
        refine sum_le_sum fun i hi => sum_le_sum fun j hj => ?_
        by_cases h' : i = j
        · subst j
          simpa using (hd i hi).trans (le_add_of_nonneg_right hH)
        · simpa [h'] using hp i hi j hj h'
      _ = _ := by simp [sum_add_distrib, mul_add]
  have cs := sum_mul_sq_le_sq_mul_sq B
    (fun b => k b * Real.sqrt (w b)) (fun b => (∑ i ∈ I, h b i) * Real.sqrt (w b))
  have mul (f g : α → ℝ) :
      (∑ b ∈ B, f b * Real.sqrt (w b) * (g b * Real.sqrt (w b))) =
      ∑ b ∈ B, f b * g b * w b := by
    refine sum_congr rfl fun b hb => ?_
    rw [mul_mul_mul_comm, ← sq, Real.sq_sqrt (hw b hb)]
  have sqr (f : α → ℝ) :
      (∑ b ∈ B, (f b * Real.sqrt (w b))^2) = ∑ b ∈ B, f b ^ 2 * w b := by
    exact sum_congr rfl fun b hb => by rw [mul_pow, Real.sq_sqrt (hw b hb)]
  rw [mul, sqr, sqr] at cs
  exact cs.trans (mul_le_mul hk hsum
    (sum_nonneg fun b hb => mul_nonneg (sq_nonneg _) (hw b hb)) hT)

/-- Large inputs following a common positive affine branch cannot
have small rational ratios at both ends unless they are equal. -/
theorem ratio_rigid {A B C u u' v v' a b f g R : ℕ}
    (hA : 0 < A) (hC : 0 < C) (hb : 0 < b) (hg : 0 < g)
    (h : B*v = A*u+C) (h' : B*v' = A*u'+C)
    (hu : b*u = a*u') (hv : g*v = f*v')
    (hb' : b ≤ R) (hf : f ≤ R) (hg' : g ≤ R)
    (big : C*R*R < u') : u = u' := by
  have he : A*u'*(a*g)+C*b*g = A*u'*(b*f)+C*b*f := by
    calc
      _ = b*g*(A*u+C) := by
        rw [mul_add, show b*g*(A*u) = A*g*(b*u) by ring, hu]
        ring
      _ = b*B*(g*v) := by rw [← h]; ring
      _ = b*f*(A*u'+C) := by rw [hv, ← h']; ring
      _ = _ := by ring
  have hbg : C*b*g < u' :=
    lt_of_le_of_lt (Nat.mul_le_mul (Nat.mul_le_mul_left C hb') hg') big
  have hbf : C*b*f < u' :=
    lt_of_le_of_lt (Nat.mul_le_mul (Nat.mul_le_mul_left C hb') hf) big
  have heq : C*b*g ≡ C*b*f [MOD u'] := by
    have hx (q : ℕ) : A*u'*q ≡ 0 [MOD u'] :=
      Nat.modEq_zero_iff_dvd.mpr (dvd_mul_of_dvd_left (dvd_mul_of_dvd_right (dvd_refl u') A) q)
    have hy := ((hx (a*g)).add_right (C*b*g)).symm
    rw [he] at hy
    simpa using hy.trans ((hx (b*f)).add_right (C*b*f))
  have hf' : g = f :=
    Nat.eq_of_mul_eq_mul_left (Nat.mul_pos hC hb) (heq.eq_of_lt_of_lt hbg hbf)
  subst f
  have hvt : v = v' := Nat.eq_of_mul_eq_mul_left hg hv
  rw [hvt, h'] at h
  exact (Nat.eq_of_mul_eq_mul_left hA (Nat.add_right_cancel h)).symm

#print axioms divides_carry
#print axioms same_residue
#print axioms sieve
#print axioms ratio_rigid

end OrbitProducts
