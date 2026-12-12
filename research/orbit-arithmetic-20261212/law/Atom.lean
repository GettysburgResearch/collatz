import Peaks

/-!
Finite trit certificates for individual peaks. One more trit than the
number of odd departures is sufficient. The final theorem combines a
choice of time, a uniform lower bound on height times likelihood, an
exact trit depth and strict domination of all competing labels.
-/

namespace Peak
noncomputable section

theorem height_pos {x : ℕ} (hx : 0 < x) (n : ℕ) : 0 < height x n := by
  have := iterate_pos hx n
  unfold height
  positivity

theorem mult_bounds {y : ℕ} (hy : 0 < y) : 3/2 ≤ mult y ∧ mult y ≤ 2 := by
  have hp : (1:ℝ) ≤ y := by exact_mod_cast hy
  unfold mult
  split
  · norm_num
  · constructor
    · exact (le_div_iff₀ (by positivity)).mpr (by linarith)
    · exact (div_le_iff₀ (by positivity)).mpr (by linarith)

theorem height_step {x : ℕ} (hx : 0 < x) (n : ℕ) :
    height x n * (3/2) ≤ height x (n+1) ∧ height x (n+1) ≤ height x n * 2 := by
  rw [height_next hx]
  obtain ⟨hl,hu⟩ := mult_bounds (iterate_pos hx n)
  have := height_pos hx n
  constructor <;> gcongr

theorem height_strictMono {x : ℕ} (hx : 0 < x) : StrictMono (height x) := by
  apply strictMono_nat_of_lt_succ
  intro n
  linarith [(height_step hx n).1, height_pos hx n]

theorem offset_bound {x : ℕ} {d : ℝ} (hx : 0 < x) (hd : 0 ≤ d) (n : ℕ) :
    offset x d n ≤ (T^[n] x:ℝ) * d := by
  induction n with
  | zero =>
    simpa [offset, grade] using
      (le_mul_of_one_le_left hd (show (1:ℝ) ≤ x by exact_mod_cast hx))
  | succ n ih =>
    rw [offset_next, Function.iterate_succ_apply', cast_T]
    apply (mul_le_mul_of_nonneg_left ih (by positivity)).trans
    rw [← mul_assoc]
    apply mul_le_mul_of_nonneg_right _ hd
    rcases Nat.mod_two_eq_zero_or_one (T^[n] x) with e | e <;> rw [e] <;> norm_num <;> linarith

theorem expansion_step {y : ℕ} (hy : 0 < y) :
    4/3 * ((T y:ℝ)+1)^2 ≤ 3^(y%2) * ((y:ℝ)+1)^2 := by
  have hp : (1:ℝ) ≤ y := by exact_mod_cast hy
  rw [cast_T]
  rcases Nat.mod_two_eq_zero_or_one y with e | e <;> rw [e] <;> norm_num <;> nlinarith

theorem expansion {x : ℕ} (hx : 0 < x) (n : ℕ) :
    (4/3:ℝ)^n * ((T^[n] x:ℝ)+1)^2 ≤ 3^grade n x * ((x:ℝ)+1)^2 := by
  induction n with
  | zero => simp [grade]
  | succ n ih =>
    rw [Function.iterate_succ_apply', pow_succ, mul_assoc, grade_last, pow_add]
    apply (mul_le_mul_of_nonneg_left (expansion_step (iterate_pos hx n)) (by positivity)).trans
    apply le_trans _ (le_of_eq (show 3^((T^[n] x)%2) * ((3:ℝ)^grade n x * (x+1)^2) =
                                 (3:ℝ)^grade n x * 3^((T^[n] x)%2) * (x+1)^2 by ring))
    rw [mul_left_comm]
    exact mul_le_mul_of_nonneg_left ih (by positivity)

theorem eventually_large {x : ℕ} (hx : 0 < x) (B : ℝ) :
    ∃ N : ℕ, ∀ n ≥ N, B * (T^[n] x:ℝ) < height x n := by
  obtain ⟨N, hN⟩ := pow_unbounded_of_one_lt (B * ((x:ℝ)+1)^2)
    (show (1:ℝ) < 4/3 by norm_num)
  refine ⟨N, fun n hn => ?_⟩
  have hp : (0:ℝ) < T^[n] x := Nat.cast_pos.mpr (iterate_pos hx n)
  unfold height
  rw [lt_div_iff₀ hp, ← mul_lt_mul_iff_left₀ (show (0:ℝ) < (x+1)^2 by positivity)]
  apply lt_of_lt_of_le _ (expansion hx n)
  calc
    _ = B * ((x:ℝ)+1)^2 * (T^[n] x:ℝ)^2 := by ring
    _ < (4/3:ℝ)^n * (T^[n] x:ℝ)^2 :=
      mul_lt_mul_of_pos_right (hN.trans_le (pow_le_pow_right₀ (by norm_num) hn))
        (by positivity)
    _ ≤ _ := by gcongr; linarith

theorem first_crossing {x : ℕ} (hx : 0 < x) {N : ℕ} {L : ℝ} (hL : height x N ≤ L) :
    ∃ n > N, L < height x n ∧ height x n ≤ 2 * L := by
  have hL0 := (height_pos hx N).le.trans hL
  have h : ∃ n, L < height x n := by
    obtain ⟨m,hm⟩ := eventually_large hx L
    refine ⟨m, lt_of_le_of_lt ?_ (hm m le_rfl)⟩
    exact le_mul_of_one_le_right hL0 (by exact_mod_cast iterate_pos hx m)
  let n := Nat.find h
  have hn : L < height x n := Nat.find_spec h
  have hnN : N < n := (height_strictMono hx).lt_iff_lt.mp (hL.trans_lt hn)
  refine ⟨n, hnN, hn, ?_⟩
  obtain ⟨m, hm⟩ : ∃ m, n = m + 1 := Nat.exists_eq_succ_of_ne_zero (by omega)
  have hlo : height x m ≤ L := le_of_not_gt (Nat.find_min h (show m < n by omega))
  rw [hm]
  linarith [(height_step hx m).2]

/-- The affine congruence tested with a single extra trit. -/
def tritLift (x n z w : ℕ) : Prop :=
  2^n * w + 3^grade n x * x ≡ 2^n * T^[n] x + 3^grade n x * z [MOD 3^(grade n x+1)]

theorem exact_depth {x n z w : ℕ} (hz : ¬z ≡ x [MOD 3]) (hw : tritLift x n z w) :
    w ≡ T^[n] x [MOD 3^grade n x] ∧ ¬w ≡ T^[n] x [MOD 3^(grade n x+1)] := by
  unfold tritLift at hw
  constructor
  · have he : 3^grade n x * x ≡ 3^grade n x * z [MOD 3^grade n x] := by
      exact (Nat.modEq_zero_iff_dvd.mpr (dvd_mul_right _ _)).trans
        (Nat.modEq_zero_iff_dvd.mpr (dvd_mul_right _ _)).symm
    exact Nat.ModEq.cancel_left_of_coprime
      (Nat.Coprime.pow (grade n x) n (by decide : Nat.Coprime 3 2))
      (he.add_right_cancel (hw.of_dvd (Nat.pow_dvd_pow 3 (by omega))))
  · intro h
    have he := (h.mul_left (2^n)).add_left_cancel hw
    rw [pow_succ] at he
    exact hz (Nat.ModEq.mul_left_cancel' (by positivity) he).symm

theorem lift_exists (x n z : ℕ) : ∃ w, tritLift x n z w := by
  let k := 2^n * (z+2*x)
  have he : 2^n * k + x ≡ z [MOD 3] := by
    unfold k
    rw [← mul_assoc, ← mul_pow]
    have h : (2*2)^n ≡ 1 [MOD 3] := by
      simpa using (show 2*2 ≡ 1 [MOD 3] by decide).pow n
    apply ((h.mul_right (z+2*x)).add (Nat.ModEq.refl x)).trans
    rw [show 1 * (z+2*x) + x = 3*x + z by ring]
    exact Nat.mul_add_mod 3 x z
  refine ⟨T^[n] x + 3^grade n x * k, ?_⟩
  unfold tritLift
  rw [pow_succ, mul_add, add_assoc, mul_left_comm (2^n) (3^grade n x), ← mul_add]
  exact (Nat.ModEq.refl _).add (he.mul_left' _)

/-- The winning pole has strictly larger height than any pole with
a different label. Competing depths may be chosen arbitrarily. -/
theorem separated {y j w : ℕ} {b : ℝ}
    (hy : 0 < y) (hb : (y:ℝ) ≤ b) (hm : b < 3^j / (y:ℝ))
    (hw : w ≡ y [MOD 3^j]) {v k : ℕ} (hv : 0 < v) (hv' : (v:ℝ) ≤ b)
    (hne : v ≠ y) (hc : w ≡ v [MOD 3^k]) :
    3^k/(v:ℝ) < 3^j/(y:ℝ) := by
  have below (u r : ℕ) (p : 0 < u) (m : b < 3^r / (u:ℝ)) :
      y < 3^r ∧ v < 3^r := by
    have hm' := (lt_div_iff₀ (Nat.cast_pos.mpr p)).mp m
    have h : b < (3:ℝ)^r := lt_of_le_of_lt
      (le_mul_of_one_le_right ((Nat.cast_nonneg y).trans hb) (by exact_mod_cast p)) hm'
    exact ⟨by exact_mod_cast hb.trans_lt h, by exact_mod_cast hv'.trans_lt h⟩
  by_contra! h
  apply hne
  rcases le_total j k with hl | hl
  · have hlt := below y j hy hm
    exact ((hc.of_dvd (Nat.pow_dvd_pow _ hl)).symm.trans hw).eq_of_lt_of_lt hlt.2 hlt.1
  · have hlt := below v k hv (hm.trans_le h)
    exact (hc.symm.trans (hw.of_dvd (Nat.pow_dvd_pow _ hl))).eq_of_lt_of_lt hlt.2 hlt.1

def at_time (x n : ℕ) (d : ℝ) : ℝ := (T^[n] x:ℝ) + offset x d n

theorem atom_certificate {x : ℕ} (hx : 0 < x) (hmiss : ∀ i, T^[i] x ≠ 1)
    {B : ℝ} (hB : 0 ≤ B) :
    ∃ c L₀ : ℝ, 0 < c ∧ 0 < L₀ ∧ ∀ L ≥ L₀, ∃ n : ℕ,
      L < height x n ∧ height x n ≤ 2 * L ∧
      ∀ d : ℝ, 0 ≤ d → d ≤ B →
      c ≤ weighted x d n ∧ (T^[n] x:ℝ) ≤ at_time x n d ∧
      ∀ z w : ℕ, ¬z ≡ x [MOD 3] → tritLift x n z w →
      w ≡ T^[n] x [MOD 3^grade n x] ∧ ¬w ≡ T^[n] x [MOD 3^(grade n x+1)] ∧
      ∀ v k : ℕ, 0 < v → (v:ℝ) ≤ at_time x n d → v ≠ T^[n] x →
        w ≡ v [MOD 3^k] → 3^k/(v:ℝ) < height x n := by
  obtain ⟨N,hN⟩ := eventually_large hx (1+B)
  obtain ⟨c,hc,hpersist⟩ := persistent hx hmiss B hB
  refine ⟨c, height x N, hc, height_pos hx N, ?_⟩
  intro L hL
  obtain ⟨n,hn,hl,hu⟩ := first_crossing hx hL
  refine ⟨n, hl, hu, fun d hd hB' => ?_⟩
  have hb : (T^[n] x:ℝ) ≤ at_time x n d := le_add_of_nonneg_right (offset_pos x hd _)
  have hm : at_time x n d < height x n := by
    unfold at_time
    apply lt_of_le_of_lt _ (hN n hn.le)
    nlinarith [offset_bound hx hd n, Nat.cast_nonneg (α:=ℝ) (T^[n] x)]
  refine ⟨hpersist d hd hB' n, hb, fun z w hz hw => ?_⟩
  obtain ⟨hlo,hhi⟩ := exact_depth hz hw
  exact ⟨hlo,hhi,fun _ _ hv hv' hne hc' => separated
    (iterate_pos hx n) hb hm hlo hv hv' hne hc'⟩

#print axioms expansion
#print axioms first_crossing
#print axioms lift_exists
#print axioms atom_certificate

end
end Peak
