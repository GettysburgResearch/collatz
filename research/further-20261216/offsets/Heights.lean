import Launch

/-! The normalized limit exists and exceeds one on every injective odd launch.
Its fibres on odd launches are finite. -/
namespace LaunchCount
open Filter Finset
open scoped Topology
noncomputable section

theorem ratio_mono {x : ℕ} (hx : 0 < x) : Monotone (ratio x) := by
  apply monotone_nat_of_le_succ
  intro n
  let y := T^[n] x
  have h0 : 3^(y%2) * y ≤ 2 * T y := by rw [step]; omega
  have h : (3:ℝ)^(y%2) * y ≤ 2 * T y := by exact_mod_cast h0
  calc
    ratio x n = 2^n * (3^(y%2) * (y:ℝ)) / (3^q x n * 3^(y%2) * x) := by
      unfold ratio; dsimp [y]; field_simp
    _ ≤ 2^n * (2 * T y : ℝ) / (3^q x n * 3^(y%2) * x) :=
      div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left h (by positivity)) (by positivity)
    _ = _ := by
      rw [ratio, q, pow_add (3:ℝ), pow_succ (2:ℝ), Function.iterate_succ_apply', mul_assoc ((2:ℝ)^n) 2]

def height (x : ℕ) := ⨆ n : ℕ, ratio x n

theorem height_spec {x : ℕ} (hx : Odd x) (hs : Simple x) :
    1 < height x ∧ eligible (height x) x := by
  have hp : 0 < x := by obtain ⟨_,_⟩ := hx; omega
  have hb : BddAbove (Set.range (ratio x)) := by
    refine ⟨Real.exp 2976, ?_⟩
    rintro _ ⟨n,rfl⟩
    have h := harmonic x hs 0 (range n) (by
      intro i _
      simpa using (iter_pos hp i))
    exact (ratio_bound x hp n).trans (Real.exp_le_exp.mpr (by simpa using h))
  refine ⟨?_,hx,hs,tendsto_atTop_ciSup (ratio_mono hp) hb⟩
  have h1 : 1 < ratio x 1 := by
    have hi : 3*x < 2*T x := by rw [step, Nat.odd_iff.mp hx]; omega
    simp only [ratio, q, Function.iterate_zero_apply, Function.iterate_one,
      Nat.odd_iff.mp hx, zero_add, pow_one]
    rw [lt_div_iff₀ (by positivity), one_mul]
    exact_mod_cast hi
  exact h1.trans_le (le_ciSup hb 1)

theorem finite_preimage (S : Set ℝ) (fin : S.Finite) :
    Set.Finite {x : ℕ | Odd x ∧ Simple x ∧ height x ∈ S} := by
  refine (finite_launches S fin).subset ?_
  rintro x ⟨hx,hs,hm⟩
  exact ⟨height x,hm,height_spec hx hs⟩

#print axioms height_spec
#print axioms finite_preimage
end
end LaunchCount
