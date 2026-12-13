import Std

/-! Arithmetic and moment kernels for LAG_MOMENTS.md. The estimates on
the circle, calendar selection and passage to exponents are written proofs. -/
namespace LagMoments

/-- A common future with zero signed tags makes 2^B divide the difference. -/
theorem future_dvd (B k : Nat) (H D : Int)
    (h : (2 : Int)^B * D = 3^k * H) : (2 : Int)^B ∣ H := by
  have hd : (2 : Int)^B ∣ 3^k * H := ⟨D, h.symm⟩
  rw [← Int.natAbs_dvd_natAbs, Int.natAbs_mul, Int.natAbs_pow,
      Int.natAbs_pow] at hd
  rw [← Int.natAbs_dvd_natAbs, Int.natAbs_pow]
  exact (Nat.Coprime.pow B k (by decide : Nat.Coprime 2 3)).dvd_of_dvd_mul_left hd

/-- Two possible lift differences with common signed past and zero future
agree when the whole interval is shorter than the product modulus. -/
theorem recover (B m b : Nat) (H H' U U' C : Int)
    (h : (2 : Int)^B ∣ H) (h' : (2 : Int)^B ∣ H')
    (past : (2 : Int)^b * H = 3^m * U + C)
    (past' : (2 : Int)^b * H' = 3^m * U' + C)
    (small : (H - H').natAbs < 2^B * 3^m) : H = H' := by
  have hd2 := Int.dvd_sub h h'
  have hd3 : (3 : Int)^m ∣ 2^b * (H - H') := by
    refine ⟨U - U', ?_⟩
    rw [Int.mul_sub, Int.mul_sub, past, past']
    omega
  rw [← Int.natAbs_dvd_natAbs, Int.natAbs_pow] at hd2
  rw [← Int.natAbs_dvd_natAbs, Int.natAbs_mul, Int.natAbs_pow,
      Int.natAbs_pow] at hd3
  have h3 := (Nat.Coprime.pow m b (by decide : Nat.Coprime 3 2)).dvd_of_dvd_mul_left hd3
  have hd := (Nat.Coprime.pow B m (by decide : Nat.Coprime 2 3)).mul_dvd_of_dvd_of_dvd hd2 h3
  by_cases e : H = H'
  · exact e
  · have hn : 0 < (H - H').natAbs := by omega
    exact False.elim (Nat.not_le_of_lt small (Nat.le_of_dvd hn hd))

private theorem twice (a b : Nat) : 2 * (a * b) ≤ a*a + b*b := by
  have aux (x y : Nat) (h : x ≤ y) : 2 * (x*y) ≤ x*x + y*y := by
    obtain ⟨d, hd⟩ := Nat.exists_eq_add_of_le h
    rw [hd]
    simp only [Nat.mul_add, Nat.add_mul, Nat.mul_comm d x]
    omega
  rcases Nat.le_total a b with h | h
  · exact aux a b h
  · rw [Nat.mul_comm a b, Nat.add_comm]
    exact aux b a h

/-- Cell-wise version of the high occupancy estimate. F and H denote the
two occupancies. D and E bound their deviations. The free parameter L
allows a Cauchy inequality after summing over the high cells. -/
theorem high_cell (F H D E T L ν : Nat)
    (large : T ≤ F) (gap : F ≤ 2 * D) (deviation : H ≤ ν + E) :
    2 * L * T^3 * F * H ≤
      (32 * L * ν + 16 * L^2) * D^4 + T^4 * E^2 := by
  have h4 : F^4 ≤ 16 * D^4 := by
    have := Nat.pow_le_pow_left gap 4
    rw [Nat.mul_pow] at this
    exact this
  have h31 : T^3 * F ≤ 16 * D^4 := by
    have hg := Nat.mul_le_mul_right F (Nat.pow_le_pow_left large 3)
    rw [← Nat.pow_succ] at hg
    exact Nat.le_trans hg h4
  have h22 : T^2 * F^2 ≤ 16 * D^4 := by
    have hg := Nat.mul_le_mul_right (F^2) (Nat.pow_le_pow_left large 2)
    rw [← Nat.pow_add] at hg
    exact Nat.le_trans hg h4
  have hmain : 2 * L * T^3 * F * ν ≤ 32 * L * ν * D^4 := by
    calc
      _ = (2 * L * ν) * (T^3 * F) := by ac_rfl
      _ ≤ (2 * L * ν) * (16 * D^4) := Nat.mul_le_mul_left _ h31
      _ = _ := by rw [show 32 = (2 : Nat) * 16 from rfl]; ac_rfl
  have herr : 2 * L * T^3 * F * E ≤ 16 * L^2 * D^4 + T^4 * E^2 := by
    calc
      _ = 2 * ((L*T*F) * (T^2*E)) := by rw [Nat.pow_succ]; ac_rfl
      _ ≤ (L*T*F)*(L*T*F) + (T^2*E)*(T^2*E) := twice _ _
      _ = L^2 * (T^2 * F^2) + T^4 * E^2 := by
        simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul]; congr 1 <;> ac_rfl
      _ ≤ L^2 * (16 * D^4) + T^4 * E^2 :=
        Nat.add_le_add_right (Nat.mul_le_mul_left _ h22) _
      _ = _ := by ac_rfl
  have htotal := Nat.mul_le_mul_left (2 * L * T^3 * F) deviation
  rw [Nat.mul_add] at htotal
  rw [Nat.add_mul]
  omega

/-- Exponents in ten-thousandths for λ = 1.9147 and w ≤ 0.47.
Take the linear lower threshold d = 0.0745 + 0.852 w.
Since w = W/scale, d is D/(10000*scale) in this statement. -/
theorem exponents (W scale : Nat) (hs : 0 < scale) (hw : 100*W ≤ 47*scale)
    (D : Nat) (hd : D = 745*scale + 8520*W) :
    49*scale + 10000*W < D ∧
    630*scale + 853*scale + 10000*W < 3*D ∧
    630*scale + 853*scale < 2*D ∧
    36*scale + 853*scale + 18*10000*W < 18*D := by
  omega

#print axioms future_dvd
#print axioms recover
#print axioms high_cell
#print axioms exponents
end LagMoments
