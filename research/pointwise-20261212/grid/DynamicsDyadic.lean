import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
Integer packing in DYNAMICS_DYADIC.md. The variable u is the absolute
value of the negative label, so a contact requires 3^(ℓ-1) ∣ y + u.
-/

namespace DynamicsDyadic

def T (y : ℕ) : ℕ := if y % 2 = 0 then y / 2 else (3*y+1)/2

/-- Pull a negative integer back along the actual positive path. -/
theorem pull (y u d D : ℕ) (hp : 0 < u) (ha : 3 ^ (D + d) ∣ T^[d] y + u) :
    ∃ v : ℕ, 0 < v ∧ v ≤ 2^d*u ∧ 3^D ∣ y+v ∧ (0 < d → 2 ∣ y+v) := by
  induction d generalizing y D with
  | zero =>
    exact ⟨u, hp, by simp, by simpa using ha, by simp⟩
  | succ d ih =>
    rw [Function.iterate_succ_apply, show D + d.succ = D+1+d by omega] at ha
    obtain ⟨w, hw, hwle, hdiv, _⟩ := ih (T y) (D+1) ha
    rw [pow_succ'] at hdiv
    rw [pow_succ', mul_assoc]
    by_cases he : y % 2 = 0
    · have hh : 2*T y = y := by
        simp only [T, he, ite_true]
        omega
      refine ⟨2*w, by omega, by omega, ?_, by omega⟩
      have hh' : y + 2*w = 2*(T y+w) := by omega
      rw [hh']
      exact dvd_mul_of_dvd_right ((dvd_mul_left _ _).trans hdiv) _
    · have hh : 2*T y = 3*y+1 := by
        simp only [T, he, ite_false]
        omega
      obtain ⟨b, hb⟩ := hdiv
      rw [mul_assoc] at hb
      let v := (2*w+1)/3
      have hv : 3*v = 2*w+1 := by
        dsimp [v]
        omega
      have hv' : y+v = 2*(3^D*b) := by omega
      refine ⟨v, by omega, by omega, ?_, by omega⟩
      rw [hv']
      exact dvd_mul_of_dvd_right (dvd_mul_right _ _) _

/-- Distinct positive dates are impossible at depth D if the two
absolute labels, including the cost of inversion, lie below 3^D. -/
theorem coincide {y u v d D : ℕ} (hv : 0 < v)
    (h1 : 3^D ∣ y+u) (h2 : 3^(D+d) ∣ T^[d] y + v)
    (ho : ¬ 2 ∣ y+u) (hu : u < 3^D) (hw : 2^d*v < 3^D) :
    d = 0 ∧ u = v := by
  obtain ⟨w, _, hb, he, hpar⟩ := pull y v d D hv h2
  have hm := Nat.ModEq.add_left_cancel' y ((Nat.modEq_zero_iff_dvd.mpr h1).trans
    (Nat.modEq_zero_iff_dvd.mpr he).symm)
  have heq := hm.eq_of_lt_of_lt hu (hb.trans_lt hw)
  have hd : d = 0 := by
    by_contra! hx
    exact ho (heq.symm ▸ hpar (by omega))
  subst d
  have hm' := Nat.ModEq.add_left_cancel' y ((Nat.modEq_zero_iff_dvd.mpr h1).trans
    (Nat.modEq_zero_iff_dvd.mpr h2).symm)
  exact ⟨rfl, hm'.eq_of_lt_of_lt hu (by simpa using hw)⟩

/-- The range [10A,11A] admits at most one contact in a date window
of width A. Only the displayed divisibilities and size bounds are needed. -/
theorem separated {y u v d A l k : ℕ} (hA : 0 < A) (hd : d ≤ A)
    (hl : 10*A ≤ l) (hl' : l ≤ 11*A) (hk : 10*A ≤ k) (hk' : k ≤ 11*A)
    (hu : u ≤ 2^l) (hv : v ≤ 2^k) (hp : 0 < v)
    (h1 : 3^(l-1) ∣ y+u) (h2 : 3^(k-1) ∣ T^[d] y + v)
    (ho : ¬ 2 ∣ y+u) : d = 0 ∧ u = v := by
  have hpow : (2:ℕ)^(12*A) < 3^(8*A) := by
    rw [pow_mul, pow_mul]
    exact pow_lt_pow_left₀ (by norm_num) (by norm_num) hA.ne'
  refine coincide (D := 8*A) hp ((Nat.pow_dvd_pow 3 (by omega)).trans h1)
    ((Nat.pow_dvd_pow 3 (by omega)).trans h2) ho ?_ ?_
  · exact (hu.trans (Nat.pow_le_pow_right (by decide) (by omega))).trans_lt hpow
  · apply lt_of_le_of_lt (Nat.mul_le_mul_left _ hv)
    rw [← pow_add]
    exact (Nat.pow_le_pow_right (by decide) (by omega)).trans_lt hpow

#print axioms pull
#print axioms coincide
#print axioms separated

end DynamicsDyadic
